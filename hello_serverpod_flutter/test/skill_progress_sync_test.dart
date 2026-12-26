import 'package:flutter_test/flutter_test.dart';
import 'package:hello_serverpod/core/learning_catalog.dart';
import 'package:hello_serverpod/core/skill_progress_sync.dart';
import 'package:hello_serverpod_client/hello_serverpod_client.dart';

void main() {
  final now = DateTime.utc(2026, 12, 26);

  UserSkill makeSkill({
    required int id,
    required String name,
    String desc = 'Beginner familiarity',
    SkillVerificationStatus status = SkillVerificationStatus.selfReported,
    SkillEvidenceType evType = SkillEvidenceType.none,
    String? evDesc,
    String? evRef,
  }) => UserSkill(
    id: id,
    profileId: 1,
    authUserId: 'u1',
    skillName: name,
    technologyCategory: 'Programming',
    proficiencyDescription: desc,
    verificationStatus: status,
    evidenceType: evType,
    evidenceDescription: evDesc,
    evidenceReference: evRef,
    createdAt: now,
    updatedAt: now,
  );

  group('SkillProgressSync', () {
    test('findExistingRoadmap matches by goalId or case-insensitive title', () {
      final path = SkillBridgeCatalog.learningPaths.first;
      final byGoal = LearningRoadmap(
        id: 10,
        authUserId: 'u1',
        title: 'Custom Renamed Title',
        description: 'desc',
        relatedLearningGoalId: 42,
        status: RoadmapStatus.active,
        createdAt: now,
        updatedAt: now,
      );
      final byTitle = LearningRoadmap(
        id: 11,
        authUserId: 'u1',
        title: path.title.toUpperCase(),
        description: 'desc',
        status: RoadmapStatus.draft,
        createdAt: now,
        updatedAt: now,
      );

      expect(
        SkillProgressSync.findExistingRoadmap([byGoal], path, goalId: 42)?.id,
        equals(10),
      );
      expect(
        SkillProgressSync.findExistingRoadmap([byTitle], path)?.id,
        equals(11),
      );
      expect(
        SkillProgressSync.findExistingRoadmap([byGoal], path, goalId: 99),
        isNull,
      );
    });

    test('creates new selfReported skill when none exists', () async {
      final store = <UserSkill>[];
      var createCalls = 0;

      final res = await SkillProgressSync.upsertSelfReportedSkill(
        skillName: 'Python',
        fallbackCategory: 'Other',
        progressNote: 'Completed practice "Clean JSON"',
        evidenceType: SkillEvidenceType.completedExercise,
        evidenceReference: 'https://github.com/example/repo',
        listSkills: () async => List.of(store),
        createSkill:
            ({
              required skillName,
              required technologyCategory,
              required proficiencyDescription,
              required verificationStatus,
              required evidenceType,
              evidenceReference,
              evidenceDescription,
            }) async {
              createCalls++;
              final created = makeSkill(
                id: 1,
                name: skillName,
                desc: proficiencyDescription,
                status: verificationStatus,
                evType: evidenceType,
                evDesc: evidenceDescription,
                evRef: evidenceReference,
              );
              store.add(created);
              return created;
            },
        updateSkill:
            ({
              required id,
              proficiencyDescription,
              verificationStatus,
              evidenceType,
              evidenceReference,
              evidenceDescription,
            }) async => throw StateError('Should not update'),
      );

      expect(res.created, isTrue);
      expect(createCalls, equals(1));
      expect(store.length, equals(1));
      expect(
        store.first.verificationStatus,
        equals(SkillVerificationStatus.selfReported),
      );
      expect(
        store.first.evidenceType,
        equals(SkillEvidenceType.completedExercise),
      );
    });

    test(
      'updates existing skill case-insensitively without duplicates',
      () async {
        final store = <UserSkill>[
          makeSkill(
            id: 7,
            name: 'flutter',
            desc: 'Beginner familiarity',
            evDesc: 'Started docs',
          ),
        ];
        var createCalls = 0;
        var updateCalls = 0;

        final res = await SkillProgressSync.upsertSelfReportedSkill(
          skillName: 'Flutter',
          fallbackCategory: 'Frontend',
          progressNote: 'Completed responsive 320px card task',
          evidenceType: SkillEvidenceType.completedExercise,
          listSkills: () async => List.of(store),
          createSkill:
              ({
                required skillName,
                required technologyCategory,
                required proficiencyDescription,
                required verificationStatus,
                required evidenceType,
                evidenceReference,
                evidenceDescription,
              }) async {
                createCalls++;
                throw StateError('Must not create duplicate');
              },
          updateSkill:
              ({
                required id,
                proficiencyDescription,
                verificationStatus,
                evidenceType,
                evidenceReference,
                evidenceDescription,
              }) async {
                updateCalls++;
                final idx = store.indexWhere((s) => s.id == id);
                final updated = makeSkill(
                  id: id,
                  name: store[idx].skillName,
                  desc:
                      proficiencyDescription ??
                      store[idx].proficiencyDescription,
                  status: verificationStatus ?? store[idx].verificationStatus,
                  evType: evidenceType ?? store[idx].evidenceType,
                  evDesc: evidenceDescription ?? store[idx].evidenceDescription,
                );
                store[idx] = updated;
                return updated;
              },
        );

        expect(res.updated, isTrue);
        expect(createCalls, equals(0));
        expect(updateCalls, equals(1));
        expect(store.length, equals(1));
        expect(
          store.first.proficiencyDescription,
          contains('responsive 320px card task'),
        );
        expect(store.first.evidenceDescription, contains('Started docs'));
        expect(
          store.first.verificationStatus,
          equals(SkillVerificationStatus.selfReported),
        );
      },
    );

    test(
      'never alters or downgrades an independentlyEvidenced skill',
      () async {
        final verified = makeSkill(
          id: 9,
          name: 'PostgreSQL',
          status: SkillVerificationStatus.independentlyEvidenced,
          evType: SkillEvidenceType.certification,
          evDesc: 'Server-verified assessment',
        );

        final res = await SkillProgressSync.upsertSelfReportedSkill(
          skillName: 'PostgreSQL',
          fallbackCategory: 'Database',
          progressNote: 'Completed SQL practice',
          evidenceType: SkillEvidenceType.completedExercise,
          listSkills: () async => [verified],
          createSkill:
              ({
                required skillName,
                required technologyCategory,
                required proficiencyDescription,
                required verificationStatus,
                required evidenceType,
                evidenceReference,
                evidenceDescription,
              }) async => throw StateError('Must not create'),
          updateSkill:
              ({
                required id,
                proficiencyDescription,
                verificationStatus,
                evidenceType,
                evidenceReference,
                evidenceDescription,
              }) async => throw StateError('Must not modify verified skill'),
        );

        expect(res.skippedAlreadyVerified, isTrue);
        expect(res.created, isFalse);
        expect(res.updated, isFalse);
        expect(
          res.skill?.verificationStatus,
          equals(SkillVerificationStatus.independentlyEvidenced),
        );
      },
    );
  });
}

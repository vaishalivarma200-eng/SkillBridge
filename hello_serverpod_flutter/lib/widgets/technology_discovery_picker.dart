import 'package:flutter/material.dart';

import '../core/learning_catalog.dart';
import 'skillbridge_ui.dart';

/// Shared, searchable, categorized multi-select widget that clearly separates
/// **Broad Technology Domains** from **Specific Technologies** (with per-tech
/// Beginner / Intermediate / Advanced familiarity and custom entries).
///
/// Reused by both Onboarding and Edit Profile without duplicating UI code.
class TechnologyDiscoveryPicker extends StatefulWidget {
  final Set<String> selectedDomains;
  final Map<String, String> selectedTechFamiliarity;
  final ValueChanged<String> onToggleDomain;
  final void Function(String tech, String familiarity) onSetTech;
  final ValueChanged<String> onRemoveTech;

  const TechnologyDiscoveryPicker({
    super.key,
    required this.selectedDomains,
    required this.selectedTechFamiliarity,
    required this.onToggleDomain,
    required this.onSetTech,
    required this.onRemoveTech,
  });

  @override
  State<TechnologyDiscoveryPicker> createState() =>
      _TechnologyDiscoveryPickerState();
}

class _TechnologyDiscoveryPickerState extends State<TechnologyDiscoveryPicker> {
  final _searchController = TextEditingController();
  final _customTechController = TextEditingController();
  String _query = '';
  String _activeCategoryId = 'all';

  static const _familiarityLevels = <String>[
    'Beginner',
    'Intermediate',
    'Advanced',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    _customTechController.dispose();
    super.dispose();
  }

  void _addCustomTech() {
    final raw = _customTechController.text.trim();
    if (raw.isEmpty) return;
    widget.onSetTech(
      raw,
      widget.selectedTechFamiliarity[raw] ?? 'Beginner',
    );
    _customTechController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final filteredCategories = SkillBridgeCatalog.categories
        .where(
          (cat) => _activeCategoryId == 'all' || cat.id == _activeCategoryId,
        )
        .map((cat) {
          final techs = q.isEmpty
              ? cat.technologies
              : cat.technologies
                    .where(
                      (t) =>
                          t.toLowerCase().contains(q) ||
                          cat.label.toLowerCase().contains(q),
                    )
                    .toList();
          return (category: cat, technologies: techs);
        })
        .where((entry) => entry.technologies.isNotEmpty)
        .toList();

    final customTechs = widget.selectedTechFamiliarity.keys
        .where(
          (name) => SkillBridgeCatalog.categoryForTechnology(name) == 'Custom',
        )
        .toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Text(
          '1. Broad technology domains',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: SkillBridgePalette.forest,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(height: 3),
        const Text(
          'Choose the big areas you want updates and learning suggestions from.',
          style: TextStyle(fontSize: 12, color: SkillBridgePalette.muted),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: SkillBridgeCatalog.broadDomains.map((option) {
            final selected = widget.selectedDomains.contains(option.label);
            return Tooltip(
              message: option.description,
              child: FilterChip(
                label: Text(option.label),
                selected: selected,
                selectedColor: SkillBridgePalette.softSage,
                checkmarkColor: SkillBridgePalette.forest,
                backgroundColor: SkillBridgePalette.warmPaper,
                side: const BorderSide(color: SkillBridgePalette.border),
                onSelected: (_) => widget.onToggleDomain(option.label),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        const Divider(color: SkillBridgePalette.border, height: 1),
        const SizedBox(height: 16),
        const Text(
          '2. Specific technologies & familiarity',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: SkillBridgePalette.forest,
            fontSize: 13.5,
          ),
        ),
        const SizedBox(height: 3),
        const Text(
          'Search by name or category. Pick multiple technologies and mark your comfort level.',
          style: TextStyle(fontSize: 12, color: SkillBridgePalette.muted),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: _searchController,
          onChanged: (value) => setState(() => _query = value),
          decoration: InputDecoration(
            hintText: 'Search Python, Flutter, Docker, SQL, LLMs…',
            prefixIcon: const Icon(
              Icons.search,
              size: 19,
              color: SkillBridgePalette.sage,
            ),
            suffixIcon: _query.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.clear, size: 18),
                    onPressed: () {
                      _searchController.clear();
                      setState(() => _query = '');
                    },
                  ),
            filled: true,
            fillColor: SkillBridgePalette.warmPaper,
            contentPadding: const EdgeInsets.symmetric(vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: SkillBridgePalette.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: SkillBridgePalette.border),
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  label: const Text('All'),
                  selected: _activeCategoryId == 'all',
                  selectedColor: SkillBridgePalette.softSage,
                  onSelected: (_) => setState(() => _activeCategoryId = 'all'),
                ),
              ),
              for (final cat in SkillBridgeCatalog.categories)
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(cat.label),
                    selected: _activeCategoryId == cat.id,
                    selectedColor: SkillBridgePalette.softSage,
                    onSelected: (_) =>
                        setState(() => _activeCategoryId = cat.id),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        if (filteredCategories.isEmpty)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: SkillBridgePalette.warmPaper,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: SkillBridgePalette.border),
            ),
            child: Text(
              'No preset match for "$_query". Add it below as a custom technology.',
              style: const TextStyle(
                fontSize: 12.2,
                color: SkillBridgePalette.muted,
              ),
            ),
          )
        else
          for (final entry in filteredCategories) ...[
            Text(
              entry.category.label.toUpperCase(),
              style: const TextStyle(
                fontSize: 10.5,
                letterSpacing: 1.0,
                fontWeight: FontWeight.w800,
                color: SkillBridgePalette.sage,
              ),
            ),
            const SizedBox(height: 6),
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: entry.technologies.map((tech) {
                final selected = widget.selectedTechFamiliarity.containsKey(
                  tech,
                );
                return FilterChip(
                  label: Text(tech),
                  selected: selected,
                  selectedColor: SkillBridgePalette.softSage,
                  checkmarkColor: SkillBridgePalette.forest,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: SkillBridgePalette.border),
                  onSelected: (isSelected) {
                    if (isSelected) {
                      widget.onSetTech(
                        tech,
                        widget.selectedTechFamiliarity[tech] ?? 'Beginner',
                      );
                    } else {
                      widget.onRemoveTech(tech);
                    }
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
          ],
        if (customTechs.isNotEmpty) ...[
          const Text(
            'CUSTOM TECHNOLOGIES',
            style: TextStyle(
              fontSize: 10.5,
              letterSpacing: 1.0,
              fontWeight: FontWeight.w800,
              color: SkillBridgePalette.sage,
            ),
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: customTechs.map((tech) {
              return InputChip(
                label: Text(tech),
                selected: true,
                selectedColor: SkillBridgePalette.softSage,
                onDeleted: () => widget.onRemoveTech(tech),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _customTechController,
                onSubmitted: (_) => _addCustomTech(),
                decoration: InputDecoration(
                  labelText: 'Add a custom technology',
                  hintText: 'e.g. Serverpod, LangChain, Unity',
                  filled: true,
                  fillColor: SkillBridgePalette.warmPaper,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: SkillBridgePalette.border,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: SkillBridgePalette.border,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              onPressed: _addCustomTech,
              style: ElevatedButton.styleFrom(
                backgroundColor: SkillBridgePalette.softSage,
                foregroundColor: SkillBridgePalette.forest,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Add',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        if (widget.selectedTechFamiliarity.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(
            'Your familiarity (${widget.selectedTechFamiliarity.length} selected)',
            style: const TextStyle(
              fontWeight: FontWeight.w800,
              color: SkillBridgePalette.forest,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 8),
          for (final entry in widget.selectedTechFamiliarity.entries)
            Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: SkillBridgePalette.warmPaper,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: SkillBridgePalette.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${entry.key} · ${SkillBridgeCatalog.categoryForTechnology(entry.key)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12.8,
                            fontWeight: FontWeight.w700,
                            color: SkillBridgePalette.ink,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Remove ${entry.key}',
                        visualDensity: VisualDensity.compact,
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(
                          minWidth: 28,
                          minHeight: 28,
                        ),
                        onPressed: () => widget.onRemoveTech(entry.key),
                        icon: const Icon(
                          Icons.close,
                          size: 16,
                          color: SkillBridgePalette.muted,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: _familiarityLevels.map((lvl) {
                      final active = entry.value == lvl;
                      return ChoiceChip(
                        label: Text(
                          lvl,
                          style: const TextStyle(fontSize: 11.5),
                        ),
                        selected: active,
                        visualDensity: VisualDensity.compact,
                        selectedColor: SkillBridgePalette.softSage,
                        onSelected: (_) => widget.onSetTech(entry.key, lvl),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
        ],
      ],
    );
  }
}

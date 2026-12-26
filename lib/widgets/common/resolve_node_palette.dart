import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Live state for Youssef's 4-node DaVinci Resolve grading tree:
/// 01 EXPOSURE -> 02 Contrast -> 03 Cinematic -> 04 Skin
class ResolveGradeState {
  final bool exposureEnabled;
  final double exposure; // -0.6 .. +0.6

  final bool contrastEnabled;
  final double contrast; // 0.65 .. 1.65

  final bool cinematicEnabled;
  final double cinematic; // 0.0 .. 1.0 (cool shadows + warm highlights + sat)

  final bool skinEnabled;
  final double skin; // -0.6 .. +0.6 (warm natural skin tone balance)

  final int selectedNode; // 0..3

  const ResolveGradeState({
    this.exposureEnabled = true,
    this.exposure = 0.0,
    this.contrastEnabled = true,
    this.contrast = 1.0,
    this.cinematicEnabled = true,
    this.cinematic = 0.0,
    this.skinEnabled = true,
    this.skin = 0.0,
    this.selectedNode = 0,
  });

  static const ResolveGradeState neutral = ResolveGradeState();

  /// Youssef's signature starting grade layered lightly on top of the graded frame.
  static const ResolveGradeState signature = ResolveGradeState(
    exposureEnabled: true,
    exposure: 0.04,
    contrastEnabled: true,
    contrast: 1.08,
    cinematicEnabled: true,
    cinematic: 0.35,
    skinEnabled: true,
    skin: 0.14,
    selectedNode: 0,
  );

  bool get isNeutral =>
      (!exposureEnabled || exposure.abs() < 0.005) &&
      (!contrastEnabled || (contrast - 1.0).abs() < 0.005) &&
      (!cinematicEnabled || cinematic < 0.005) &&
      (!skinEnabled || skin.abs() < 0.005);

  ResolveGradeState copyWith({
    bool? exposureEnabled,
    double? exposure,
    bool? contrastEnabled,
    double? contrast,
    bool? cinematicEnabled,
    double? cinematic,
    bool? skinEnabled,
    double? skin,
    int? selectedNode,
  }) {
    return ResolveGradeState(
      exposureEnabled: exposureEnabled ?? this.exposureEnabled,
      exposure: exposure ?? this.exposure,
      contrastEnabled: contrastEnabled ?? this.contrastEnabled,
      contrast: contrast ?? this.contrast,
      cinematicEnabled: cinematicEnabled ?? this.cinematicEnabled,
      cinematic: cinematic ?? this.cinematic,
      skinEnabled: skinEnabled ?? this.skinEnabled,
      skin: skin ?? this.skin,
      selectedNode: selectedNode ?? this.selectedNode,
    );
  }

  /// Combines all 4 enabled nodes into a single GPU-accelerated 4x5 color matrix.
  ColorFilter? toColorFilter() {
    if (isNeutral) return null;

    final exp = exposureEnabled ? exposure : 0.0;
    final con = contrastEnabled ? contrast : 1.0;
    final cin = cinematicEnabled ? cinematic : 0.0;
    final skn = skinEnabled ? skin : 0.0;

    // 1. Contrast + Exposure scale/offset
    final expScale = 1.0 + exp * 0.75;
    final c = con * expScale;
    final t = 128.0 * (1.0 - con) + exp * 42.0;

    // 2. Cinematic saturation & subtle teal-vs-warm split
    final sat = 1.0 + cin * 0.32;
    final sr = 0.2126 * (1.0 - sat);
    final sg = 0.7152 * (1.0 - sat);
    final sb = 0.0722 * (1.0 - sat);

    final rGain = c + cin * 0.08 + skn * 0.14;
    final gGain = c + skn * 0.04;
    final bGain = c + cin * 0.12 - skn * 0.12;

    final rOff = t + cin * 6.0 + skn * 10.0;
    final gOff = t - cin * 2.0 + skn * 3.0;
    final bOff = t + cin * 12.0 - skn * 8.0;

    return ColorFilter.matrix(<double>[
      (sat + sr) * rGain, sg * rGain, sb * rGain, 0, rOff,
      sr * gGain, (sat + sg) * gGain, sb * gGain, 0, gOff,
      sr * bGain, sg * bGain, (sat + sb) * bGain, 0, bOff,
      0, 0, 0, 1, 0,
    ]);
  }
}

/// Interactive DaVinci Resolve 4-Node Tree & Live Color Grading Palette.
/// Users can select any node, bypass/enable it (click badge), and drag sliders
/// to grade the Color Lab image live in real time.
class ResolveNodePalette extends StatelessWidget {
  final ResolveGradeState state;
  final ValueChanged<ResolveGradeState> onChanged;

  const ResolveNodePalette({
    super.key,
    required this.state,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final nodes = [
      _NodeSpec(
        index: 0,
        code: '01',
        label: 'EXPOSURE',
        icon: Icons.wb_sunny_outlined,
        enabled: state.exposureEnabled,
        onToggle: () => onChanged(
            state.copyWith(exposureEnabled: !state.exposureEnabled)),
      ),
      _NodeSpec(
        index: 1,
        code: '02',
        label: 'Contrast',
        icon: Icons.contrast,
        enabled: state.contrastEnabled,
        onToggle: () => onChanged(
            state.copyWith(contrastEnabled: !state.contrastEnabled)),
      ),
      _NodeSpec(
        index: 2,
        code: '03',
        label: 'Cinematic',
        icon: Icons.equalizer,
        enabled: state.cinematicEnabled,
        onToggle: () => onChanged(
            state.copyWith(cinematicEnabled: !state.cinematicEnabled)),
      ),
      _NodeSpec(
        index: 3,
        code: '04',
        label: 'Skin',
        icon: Icons.colorize,
        enabled: state.skinEnabled,
        onToggle: () =>
            onChanged(state.copyWith(skinEnabled: !state.skinEnabled)),
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.bg,
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header bar with quick actions
          Row(
            children: [
              const Icon(Icons.hub_outlined,
                  size: 14, color: AppColors.accent),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'LIVE NODE GRAPH  •  TRY MY GRADE',
                  style: TextStyle(
                    fontFamily: AppTheme.monoFont,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.6,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              _MiniAction(
                label: 'PRESET',
                onTap: () => onChanged(ResolveGradeState.signature),
              ),
              const SizedBox(width: 8),
              _MiniAction(
                label: 'RESET',
                onTap: () => onChanged(
                  ResolveGradeState.neutral
                      .copyWith(selectedNode: state.selectedNode),
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Scrollable 4-Node Chain (matches Youssef's real DaVinci Resolve screenshot!)
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // Input pin
                const _GreenPin(isArrow: true),
                const _Wire(),
                for (int i = 0; i < nodes.length; i++) ...[
                  _NodeCard(
                    spec: nodes[i],
                    selected: state.selectedNode == i,
                    onSelect: () =>
                        onChanged(state.copyWith(selectedNode: i)),
                  ),
                  if (i < nodes.length - 1) ...[
                    const _GreenPin(isArrow: false),
                    const _Wire(),
                    const _GreenPin(isArrow: true),
                  ],
                ],
                const _GreenPin(isArrow: false),
              ],
            ),
          ),

          const SizedBox(height: 18),
          const Divider(color: AppColors.border, height: 1),
          const SizedBox(height: 16),

          // Active Node Live Slider Controls
          _buildActiveControls(),

          const SizedBox(height: 8),

          // Tip text
          const Text(
            'TIP: Click any node to tune it • Tap the badge number to bypass (on/off) • Drag the wipe on the right.',
            style: TextStyle(
              fontFamily: AppTheme.monoFont,
              fontSize: 9.5,
              letterSpacing: 0.6,
              color: AppColors.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActiveControls() {
    switch (state.selectedNode) {
      case 0:
        return _NodeSlider(
          label: '01  EXPOSURE',
          valueLabel:
              '${state.exposure >= 0 ? '+' : ''}${(state.exposure * 2).toStringAsFixed(2)} EV',
          value: state.exposure,
          min: -0.6,
          max: 0.6,
          enabled: state.exposureEnabled,
          onChanged: (v) =>
              onChanged(state.copyWith(exposure: v, exposureEnabled: true)),
        );
      case 1:
        return _NodeSlider(
          label: '02  CONTRAST',
          valueLabel: state.contrast.toStringAsFixed(2),
          value: state.contrast,
          min: 0.65,
          max: 1.65,
          enabled: state.contrastEnabled,
          onChanged: (v) =>
              onChanged(state.copyWith(contrast: v, contrastEnabled: true)),
        );
      case 2:
        return _NodeSlider(
          label: '03  CINEMATIC LOOK',
          valueLabel: '${(state.cinematic * 100).round()}%',
          value: state.cinematic,
          min: 0.0,
          max: 1.0,
          enabled: state.cinematicEnabled,
          onChanged: (v) =>
              onChanged(state.copyWith(cinematic: v, cinematicEnabled: true)),
        );
      default:
        return _NodeSlider(
          label: '04  SKIN TONE BALANCE',
          valueLabel:
              '${state.skin >= 0 ? '+' : ''}${(state.skin * 100).round()}',
          value: state.skin,
          min: -0.6,
          max: 0.6,
          enabled: state.skinEnabled,
          onChanged: (v) =>
              onChanged(state.copyWith(skin: v, skinEnabled: true)),
        );
    }
  }
}

class _NodeSpec {
  final int index;
  final String code;
  final String label;
  final IconData icon;
  final bool enabled;
  final VoidCallback onToggle;

  _NodeSpec({
    required this.index,
    required this.code,
    required this.label,
    required this.icon,
    required this.enabled,
    required this.onToggle,
  });
}

class _NodeCard extends StatelessWidget {
  final _NodeSpec spec;
  final bool selected;
  final VoidCallback onSelect;

  const _NodeCard({
    required this.spec,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor = selected
        ? AppColors.accent
        : (spec.enabled ? AppColors.border : AppColors.surface);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 2, bottom: 5),
          child: Text(
            spec.label,
            style: TextStyle(
              fontFamily: AppTheme.bodyFont,
              fontSize: 11,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              color: selected
                  ? AppColors.textPrimary
                  : (spec.enabled
                      ? AppColors.textSecondary
                      : AppColors.textMuted),
            ),
          ),
        ),
        MouseRegion(
          cursor: SystemMouseCursors.click,
          child: GestureDetector(
            onTap: onSelect,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 82,
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: Border.all(
                  color: borderColor,
                  width: selected ? 1.5 : 1,
                ),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Opacity(
                opacity: spec.enabled ? 1.0 : 0.42,
                child: Column(
                  children: [
                    // Node preview window
                    Container(
                      height: 36,
                      width: double.infinity,
                      margin: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B2B33),
                        borderRadius: BorderRadius.circular(2),
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: spec.enabled
                              ? [
                                  const Color(0xFF3A3A46),
                                  const Color(0xFF1F1F26),
                                ]
                              : [
                                  const Color(0xFF1A1A20),
                                  const Color(0xFF141418),
                                ],
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          spec.icon,
                          size: 16,
                          color: selected
                              ? AppColors.accent
                              : AppColors.textSecondary,
                        ),
                      ),
                    ),
                    // Node number footer (tap to toggle bypass on/off!)
                    GestureDetector(
                      onTap: spec.onToggle,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 4),
                        decoration: BoxDecoration(
                          border: Border(
                            top: BorderSide(
                              color: spec.enabled
                                  ? const Color(0xFF5D7694)
                                  : AppColors.border,
                              width: 1.5,
                            ),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              spec.code,
                              style: TextStyle(
                                fontFamily: AppTheme.monoFont,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: spec.enabled
                                    ? AppColors.textPrimary
                                    : AppColors.textMuted,
                              ),
                            ),
                            Container(
                              width: 7,
                              height: 7,
                              decoration: BoxDecoration(
                                color: spec.enabled
                                    ? const Color(0xFF8CC63F)
                                    : AppColors.textMuted,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _GreenPin extends StatelessWidget {
  final bool isArrow;
  const _GreenPin({required this.isArrow});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Icon(
        isArrow ? Icons.play_arrow : Icons.square,
        size: isArrow ? 11 : 7,
        color: const Color(0xFF8CC63F),
      ),
    );
  }
}

class _Wire extends StatelessWidget {
  const _Wire();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 18),
      width: 16,
      height: 1.5,
      color: const Color(0xFF6B6B76),
    );
  }
}

class _NodeSlider extends StatelessWidget {
  final String label;
  final String valueLabel;
  final double value;
  final double min;
  final double max;
  final bool enabled;
  final ValueChanged<double> onChanged;

  const _NodeSlider({
    required this.label,
    required this.valueLabel,
    required this.value,
    required this.min,
    required this.max,
    required this.enabled,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: const TextStyle(
                fontFamily: AppTheme.monoFont,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.6,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              enabled ? valueLabel : 'BYPASSED',
              style: TextStyle(
                fontFamily: AppTheme.monoFont,
                fontSize: 10.5,
                fontWeight: FontWeight.w600,
                color: enabled ? AppColors.accent : AppColors.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: AppColors.accent,
            inactiveTrackColor: AppColors.surfaceElevated,
            thumbColor: AppColors.textPrimary,
            overlayColor: AppColors.accent.withValues(alpha: 0.16),
            trackHeight: 2.5,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
          ),
          child: Slider(
            value: value.clamp(min, max),
            min: min,
            max: max,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class _MiniAction extends StatefulWidget {
  final String label;
  final VoidCallback onTap;

  const _MiniAction({required this.label, required this.onTap});

  @override
  State<_MiniAction> createState() => _MiniActionState();
}

class _MiniActionState extends State<_MiniAction> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: _hovered ? AppColors.accent : AppColors.surface,
            border: Border.all(
              color: _hovered ? AppColors.accent : AppColors.border,
            ),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontFamily: AppTheme.monoFont,
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
              color: _hovered ? AppColors.bg : AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

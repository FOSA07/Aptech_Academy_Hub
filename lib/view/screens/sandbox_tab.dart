import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/controllers/app_state.dart';
import 'package:flutter_application_1/core/theme.dart';
import 'package:flutter_application_1/view/widgets/glass_card.dart';

class SandboxTab extends StatefulWidget {
  final AppState state;

  const SandboxTab({
    super.key,
    required this.state,
  });

  @override
  State<SandboxTab> createState() => _SandboxTabState();
}

class _SandboxTabState extends State<SandboxTab> {
  final List<Color> pickerColors = const [
    Color(0xFF3B82F6), // Blue
    Color(0xFFF59E0B), // Amber
    Color(0xFF10B981), // Emerald
    Color(0xFF8B5CF6), // Purple
    Color(0xFFEF4444), // Red
    Color(0xFFF97316), // Orange
  ];

  final List<Map<String, dynamic>> curveOptions = const [
    {"name": "easeInOut", "curve": Curves.easeInOut},
    {"name": "bounceOut", "curve": Curves.bounceOut},
    {"name": "elasticOut", "curve": Curves.elasticOut},
    {"name": "linear", "curve": Curves.linear},
    {"name": "decelerate", "curve": Curves.decelerate},
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          // 1. Sleek glassmorphic Tab Bar indicator
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, top: 12.0),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppTheme.cardDark,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.borderColor),
              ),
              child: TabBar(
                indicator: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: AppTheme.accentGradient,
                ),
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: Colors.black,
                unselectedLabelColor: Colors.white60,
                labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, fontFamily: 'Poppins'),
                unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13, fontFamily: 'Poppins'),
                padding: const EdgeInsets.all(4),
                dividerColor: Colors.transparent,
                tabs: const [
                  Tab(text: "Container Labs"),
                  Tab(text: "Animation Labs"),
                ],
              ),
            ),
          ),

          // 2. Tab Contents
          Expanded(
            child: TabBarView(
              children: [
                _buildContainerSandbox(),
                _buildAnimationSandbox(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContainerSandbox() {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, child) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Visual Rendering Canvas Box
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF070B13),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.borderColor),
                  ),
                  child: Center(
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: widget.state.sandboxWidth,
                      height: widget.state.sandboxHeight,
                      padding: EdgeInsets.all(widget.state.sandboxPadding),
                      decoration: BoxDecoration(
                        color: widget.state.sandboxColor,
                        borderRadius: BorderRadius.circular(widget.state.sandboxBorderRadius),
                        border: Border.all(
                          color: Colors.white24,
                          width: widget.state.sandboxBorderWidth,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: widget.state.sandboxIsGlowing
                                ? widget.state.sandboxColor.withOpacity(0.5)
                                : Colors.black45,
                            blurRadius: widget.state.sandboxIsGlowing
                                ? widget.state.sandboxElevation * 4
                                : widget.state.sandboxElevation,
                            spreadRadius: widget.state.sandboxIsGlowing ? 2.0 : 0.0,
                            offset: Offset(0, widget.state.sandboxElevation),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text(
                          "Visual Sandbox",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Controls Block
                const Text(
                  "Configure Attributes",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                ),
                const SizedBox(height: 12),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Column(
                      children: [
                        // Width Slider
                        _buildControlSlider(
                          label: "Width",
                          value: widget.state.sandboxWidth,
                          min: 100.0,
                          max: 220.0,
                          onChanged: (val) => widget.state.updateContainerSandbox(width: val),
                        ),
                        // Height Slider
                        _buildControlSlider(
                          label: "Height",
                          value: widget.state.sandboxHeight,
                          min: 100.0,
                          max: 220.0,
                          onChanged: (val) => widget.state.updateContainerSandbox(height: val),
                        ),
                        // Border Radius
                        _buildControlSlider(
                          label: "Border Radius",
                          value: widget.state.sandboxBorderRadius,
                          min: 0.0,
                          max: 40.0,
                          onChanged: (val) => widget.state.updateContainerSandbox(borderRadius: val),
                        ),
                        // Padding
                        _buildControlSlider(
                          label: "Padding",
                          value: widget.state.sandboxPadding,
                          min: 0.0,
                          max: 30.0,
                          onChanged: (val) => widget.state.updateContainerSandbox(padding: val),
                        ),
                        // Elevation
                        _buildControlSlider(
                          label: "Elevation (Shadow)",
                          value: widget.state.sandboxElevation,
                          min: 0.0,
                          max: 10.0,
                          onChanged: (val) => widget.state.updateContainerSandbox(elevation: val),
                        ),
                        // Border Thickness
                        _buildControlSlider(
                          label: "Border Thickness",
                          value: widget.state.sandboxBorderWidth,
                          min: 0.0,
                          max: 4.0,
                          onChanged: (val) => widget.state.updateContainerSandbox(borderWidth: val),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Color Picker Row & Glowing Switch
                Row(
                  children: [
                    Expanded(
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text("Accent Color", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: pickerColors.map((color) {
                                  final isSelected = widget.state.sandboxColor == color;
                                  return GestureDetector(
                                    onTap: () => widget.state.updateContainerSandbox(color: color),
                                    child: AnimatedContainer(
                                      duration: const Duration(milliseconds: 200),
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: color,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: isSelected ? Colors.white : Colors.transparent,
                                          width: 2.0,
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Neon Glow", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                            Switch(
                              value: widget.state.sandboxIsGlowing,
                              onChanged: (val) => widget.state.updateContainerSandbox(isGlowing: val),
                              activeColor: AppTheme.accentAmber,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Copyable Live Code Snippet Block (Pedagogically phenomenal!)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Live Code Console",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                    ),
                    TextButton.icon(
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: widget.state.generatedContainerCode));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Dart code snippet copied to Clipboard!"),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      icon: const Icon(Icons.copy, size: 14, color: AppTheme.accentAmber),
                      label: const Text("Copy Code", style: TextStyle(color: AppTheme.accentAmber, fontSize: 12)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: SelectableText(
                      widget.state.generatedContainerCode,
                      style: const TextStyle(
                        fontFamily: 'monospace',
                        fontSize: 11,
                        color: Color(0xFF38BDF8), // Light Cyan
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildAnimationSandbox() {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, child) {
        return SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Visual Render Frame
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFF070B13),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppTheme.borderColor),
                  ),
                  child: Center(
                    child: AnimatedScale(
                      scale: widget.state.animationScale,
                      duration: Duration(milliseconds: widget.state.animationDurationMs),
                      curve: widget.state.animationCurve,
                      child: AnimatedRotation(
                        turns: widget.state.animationRotation,
                        duration: Duration(milliseconds: widget.state.animationDurationMs),
                        curve: widget.state.animationCurve,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            gradient: AppTheme.accentGradient,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.accentAmber.withOpacity(0.4),
                                blurRadius: 15,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.star,
                            color: Colors.black,
                            size: 32,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Controls Block
                const Text(
                  "Configure Physics",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppTheme.textPrimary),
                ),
                const SizedBox(height: 12),

                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Column(
                      children: [
                        // Scale Slider
                        _buildControlSlider(
                          label: "Scale Factor",
                          value: widget.state.animationScale,
                          min: 0.5,
                          max: 1.5,
                          onChanged: (val) => widget.state.updateAnimationSandbox(scale: val),
                        ),
                        // Rotation Slider
                        _buildControlSlider(
                          label: "Rotation Angle (Turns)",
                          value: widget.state.animationRotation,
                          min: 0.0,
                          max: 2.0,
                          onChanged: (val) => widget.state.updateAnimationSandbox(rotation: val),
                        ),
                        // Duration Slider
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "Duration: ${widget.state.animationDurationMs} ms",
                              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Slider(
                          value: widget.state.animationDurationMs.toDouble(),
                          min: 100.0,
                          max: 2000.0,
                          divisions: 19,
                          onChanged: (val) => widget.state.updateAnimationSandbox(durationMs: val.toInt()),
                          activeColor: AppTheme.accentAmber,
                        ),
                        const Divider(color: Colors.white10, height: 20),
                        
                        // Curves Dropdown
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Animation Curve",
                              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                            ),
                            DropdownButton<String>(
                              value: widget.state.curveName,
                              dropdownColor: AppTheme.cardDark,
                              underline: const SizedBox(),
                              items: curveOptions.map((opt) {
                                return DropdownMenuItem<String>(
                                  value: opt['name'],
                                  child: Text(
                                    opt['name'],
                                    style: const TextStyle(fontSize: 12, color: Colors.white, fontFamily: 'Poppins'),
                                  ),
                                );
                              }).toList(),
                              onChanged: (val) {
                                if (val != null) {
                                  final match = curveOptions.firstWhere((opt) => opt['name'] == val);
                                  widget.state.updateAnimationSandbox(
                                    curve: match['curve'],
                                    name: val,
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Rapid Demo trigger helper
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Toggle values programmatically to demonstrate animation curve in real-time
                      final double nextScale = widget.state.animationScale == 1.0 ? 1.4 : 1.0;
                      final double nextRotation = widget.state.animationRotation == 0.0 ? 0.5 : 0.0;
                      widget.state.updateAnimationSandbox(
                        scale: nextScale,
                        rotation: nextRotation,
                      );
                    },
                    icon: const Icon(Icons.bolt, color: Colors.black),
                    label: const Text("Trigger Physics Demo", style: TextStyle(color: Colors.black)),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildControlSlider({
    required String label,
    required double value,
    required double min,
    required double max,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 11, color: AppTheme.textSecondary)),
            Text(value.toStringAsFixed(1), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          onChanged: onChanged,
          activeColor: AppTheme.accentAmber,
        ),
      ],
    );
  }
}

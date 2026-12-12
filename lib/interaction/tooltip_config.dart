import 'package:lite_3d_core/lite_3d_core.dart';

/// Tooltip configuration and management.
class TooltipConfig {
  const TooltipConfig({
    this.enabled = true,
    this.delay = 0.3,
    this.showDuration = 2.0,
    this.offset = const Vec3(0.1, 0.1, 0.1),
    this.maxWidth = 200,
    this.style = TooltipStyle.defaultStyle,
  });

  /// Whether tooltips are enabled.
  final bool enabled;

  /// Delay in seconds before showing tooltip.
  final double delay;

  /// Duration to show tooltip after hover ends (0 = hide immediately).
  final double showDuration;

  /// Offset from the hit point.
  final Vec3 offset;

  /// Maximum width in pixels.
  final double maxWidth;

  /// Tooltip visual style.
  final TooltipStyle style;
}

/// Visual style for tooltips.
enum TooltipStyle {
  /// Default rounded rectangle with shadow.
  defaultStyle,

  /// Minimal flat style.
  flat,

  /// Glass/material design style.
  glass,

  /// Technical/CAD style with leader line.
  technical,
}

/// Tooltip data for display.
class TooltipData {
  const TooltipData({
    required this.title,
    this.subtitle,
    this.values,
    this.customContent,
  });

  /// Main title text.
  final String title;

  /// Optional subtitle text.
  final String? subtitle;

  /// Key-value pairs to display.
  final Map<String, dynamic>? values;

  /// Custom widget/content (backend-specific).
  final dynamic customContent;

  TooltipData copyWith({
    String? title,
    String? subtitle,
    Map<String, dynamic>? values,
    dynamic customContent,
  }) {
    return TooltipData(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      values: values ?? this.values,
      customContent: customContent ?? this.customContent,
    );
  }
}

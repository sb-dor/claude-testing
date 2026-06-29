import 'package:flutter/widgets.dart';

/// Responsive breakpoints used to pick mobile vs desktop widget trees.
enum ScreenSize { mobile, tablet, desktop }

/// Responsive helpers on [BuildContext]. Features select their layout with
/// [screenSizeMaybeWhen], rendering `widgets/mobile/` or `widgets/desktop/`.
extension ScreenSizeX on BuildContext {
  ScreenSize get screenSize {
    final width = MediaQuery.sizeOf(this).width;
    if (width >= 1200) return ScreenSize.desktop;
    if (width >= 600) return ScreenSize.tablet;
    return ScreenSize.mobile;
  }

  /// Resolves a value by current [ScreenSize], falling back to [orElse] for any
  /// breakpoint without an explicit builder.
  T screenSizeMaybeWhen<T>({
    required T Function() orElse,
    T Function()? mobile,
    T Function()? tablet,
    T Function()? desktop,
  }) => switch (screenSize) {
    ScreenSize.mobile => (mobile ?? orElse)(),
    ScreenSize.tablet => (tablet ?? orElse)(),
    ScreenSize.desktop => (desktop ?? orElse)(),
  };
}

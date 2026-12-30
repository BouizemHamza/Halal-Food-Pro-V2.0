import 'package:flutter/material.dart';
import 'package:halal_food/l10n/app_languages.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:material_symbols_icons/symbols.dart';

class AppColors {
  AppColors._();

  static const Color bg = Color(0xFFF7F8F3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF17251D);
  static const Color muted = Color(0xFF54655A);

  static const Color primary = Color(0xFF146543);
  static const Color primaryDark = Color(0xFF0D4A31);
  static const Color primarySoft = Color(0xFFE2F0E7);
  static const Color sage = Color(0xFF9DBEAA);

  static const Color gold = Color(0xFFA67C26);
  static const Color goldSoft = Color(0xFFF6ECD4);
  static const Color border = Color(0xFFD8E2DA);

  static const Color halal = Color(0xFF147A3F);
  static const Color halalSoft = Color(0xFFE0F4E7);
  static const Color halalText = Color(0xFF0D5C2D);

  static const Color haram = Color(0xFFC0392B);
  static const Color haramSoft = Color(0xFFFDE8E5);
  static const Color haramText = Color(0xFF8E2418);

  static const Color mushbooh = Color(0xFFB07412);
  static const Color mushboohSoft = Color(0xFFFFF1D6);
  static const Color mushboohText = Color(0xFF7A4D00);

  static const Color unknown = Color(0xFF6B7280);
  static const Color unknownSoft = Color(0xFFEEF0F2);
  static const Color unknownText = Color(0xFF4B5563);

  static const Color scannerDark = Color(0xFF0B130E);

  static Color statusColor(int status) {
    switch (status) {
      case 1:
        return halal;
      case 2:
        return haram;
      case 3:
        return mushbooh;
      default:
        return unknown;
    }
  }

  static Color statusSoft(int status) {
    switch (status) {
      case 1:
        return halalSoft;
      case 2:
        return haramSoft;
      case 3:
        return mushboohSoft;
      default:
        return unknownSoft;
    }
  }

  static Color statusText(int status) {
    switch (status) {
      case 1:
        return halalText;
      case 2:
        return haramText;
      case 3:
        return mushboohText;
      default:
        return unknownText;
    }
  }

  static IconData statusIcon(int status) {
    switch (status) {
      case 1:
        return Icons.check_rounded;
      case 2:
        return Icons.close_rounded;
      case 3:
        return Icons.priority_high_rounded;
      default:
        return Icons.question_mark_rounded;
    }
  }

  static String statusLabel(BuildContext context, int status) {
    final l10n = AppLocalizations.of(context)!;
    switch (status) {
      case 1:
        return l10n.halal;
      case 2:
        return l10n.haram;
      case 3:
        return l10n.mushbooh;
      default:
        return l10n.noResult;
    }
  }
}

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    const colorScheme = ColorScheme.light(
      primary: AppColors.primary,
      onPrimary: Colors.white,
      secondary: AppColors.gold,
      onSecondary: Colors.white,
      surface: AppColors.surface,
      onSurface: AppColors.ink,
      error: AppColors.haram,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.bg,
      fontFamily: 'NotoSans',
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'NotoSans',
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppColors.ink,
        ),
      ),
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 26,
          fontWeight: FontWeight.bold,
          color: AppColors.ink,
          height: 1.35,
        ),
        headlineSmall: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: AppColors.ink,
          height: 1.35,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: AppColors.ink,
          height: 1.35,
        ),
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: AppColors.ink,
          height: 1.35,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          color: AppColors.ink,
          height: 1.55,
        ),
        bodyMedium: TextStyle(
          fontSize: 14,
          color: AppColors.muted,
          height: 1.55,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        hintStyle: const TextStyle(
          color: AppColors.muted,
          fontSize: 15,
          fontWeight: FontWeight.normal,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border, width: 1.2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.border, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.6),
        ),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.primary,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.ink,
        contentTextStyle: const TextStyle(
          fontFamily: 'NotoSans',
          color: Colors.white,
          fontSize: 14,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

/// Calm background with subtle decorative sage circles matching the design pack.
class AppCanvas extends StatelessWidget {
  const AppCanvas({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: ColoredBox(
            color: AppColors.bg,
            child: CustomPaint(
              painter: _AppWashPainter(
                isRtl: Directionality.of(context) == TextDirection.rtl,
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _AppWashPainter extends CustomPainter {
  const _AppWashPainter({required this.isRtl});

  final bool isRtl;

  @override
  void paint(Canvas canvas, Size size) {
    final topPaint = Paint()..color = AppColors.sage.withValues(alpha: 0.18);
    final bottomPaint = Paint()..color = AppColors.sage.withValues(alpha: 0.15);

    canvas.drawCircle(
      Offset(-size.width * 0.14, -size.height * 0.04),
      size.width * 0.56,
      topPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 1.09, size.height * 1.03),
      size.width * 0.62,
      bottomPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _AppWashPainter oldDelegate) =>
      oldDelegate.isRtl != isRtl;
}

/// Standard white surface card with subtle ink shadow and border.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color = AppColors.surface,
    this.borderColor = AppColors.border,
    this.borderWidth = 1.2,
    this.radius = 20,
    this.margin,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Color borderColor;
  final double borderWidth;
  final double radius;
  final EdgeInsetsGeometry? margin;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final card = Container(
      margin: margin,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.055),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Material(
          color: Colors.transparent,
          child: onTap != null
              ? InkWell(
                  onTap: onTap,
                  child: Padding(padding: padding, child: child),
                )
              : Padding(padding: padding, child: child),
        ),
      ),
    );
    return card;
  }
}

/// Rounded square back button used in top app bars.
class AppBackButton extends StatelessWidget {
  const AppBackButton({
    super.key,
    this.onPressed,
    this.dark = false,
  });

  final VoidCallback? onPressed;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: dark ? Colors.white.withValues(alpha: 0.14) : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: dark ? Colors.white.withValues(alpha: 0.24) : AppColors.border,
          width: 1.2,
        ),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: Icon(
          Icons.arrow_back_rounded,
          color: dark ? Colors.white : AppColors.ink,
          size: 22,
        ),
        onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
      ),
    );
  }
}

/// Rounded square language picker button opening a clean scrollable menu
/// with 2-letter country codes and an active-row highlight.
class AppLanguageButton extends StatelessWidget {
  const AppLanguageButton({
    super.key,
    required this.onSelected,
  });

  final ValueChanged<String> onSelected;

  Future<void> _openLanguageMenu(BuildContext context) async {
    final RenderBox button = context.findRenderObject()! as RenderBox;
    final RenderBox overlay =
        Navigator.of(context).overlay!.context.findRenderObject()! as RenderBox;
    final Offset topLeft =
        button.localToGlobal(Offset.zero, ancestor: overlay);
    final Offset bottomRight = button.localToGlobal(
      button.size.bottomRight(Offset.zero),
      ancestor: overlay,
    );
    final String currentCode = Localizations.localeOf(context).languageCode;

    final String? chosen = await showDialog<String>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.14),
      builder: (dialogContext) {
        final Size screen = MediaQuery.sizeOf(dialogContext);
        const double menuWidth = 236;
        final double maxMenuHeight = (screen.height * 0.56).clamp(240.0, 420.0);
        final bool isRtl = Directionality.of(context) == TextDirection.rtl;
        final double top =
            (bottomRight.dy + 8).clamp(16.0, screen.height - maxMenuHeight - 16);
        final double left = isRtl
            ? topLeft.dx.clamp(16.0, screen.width - menuWidth - 16)
            : (bottomRight.dx - menuWidth)
                .clamp(16.0, screen.width - menuWidth - 16);

        return Stack(
          children: [
            Positioned(
              left: left,
              top: top,
              width: menuWidth,
              child: Material(
                color: AppColors.surface,
                elevation: 10,
                shadowColor: AppColors.ink.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
                clipBehavior: Clip.antiAlias,
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxHeight: maxMenuHeight),
                  child: Scrollbar(
                    thumbVisibility: true,
                    thickness: 5,
                    radius: const Radius.circular(999),
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      shrinkWrap: true,
                      itemCount: AppLanguages.all.length,
                      itemBuilder: (ctx, index) {
                        final lang = AppLanguages.all[index];
                        final bool isSelected = lang.code == currentCode;
                        return InkWell(
                          onTap: () => Navigator.of(dialogContext).pop(lang.code),
                          child: Container(
                            color: isSelected
                                ? AppColors.primarySoft.withValues(alpha: 0.55)
                                : Colors.transparent,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 13,
                            ),
                            child: Directionality(
                              textDirection: TextDirection.ltr,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 34,
                                    child: Text(
                                      lang.countryCode,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w700,
                                        letterSpacing: 0.3,
                                        color: isSelected
                                            ? AppColors.primary
                                            : AppColors.muted,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      lang.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: isSelected
                                            ? FontWeight.w600
                                            : FontWeight.w500,
                                        color: isSelected
                                            ? AppColors.primary
                                            : AppColors.ink,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );

    if (chosen != null) {
      onSelected(chosen);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border, width: 1.2),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: const Icon(
          Symbols.language,
          color: AppColors.primary,
          size: 22,
          weight: 600,
        ),
        onPressed: () => _openLanguageMenu(context),
      ),
    );
  }
}

/// Status pill always combining icon + color + label together.
class AppStatusBadge extends StatelessWidget {
  const AppStatusBadge({
    super.key,
    required this.status,
    this.label,
    this.compact = false,
  });

  final int status;
  final String? label;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final bg = AppColors.statusSoft(status);
    final circleColor = AppColors.statusColor(status);
    final textColor = AppColors.statusText(status);
    final displayLabel = label ?? AppColors.statusLabel(context, status);
    final iconSize = compact ? 12.0 : 14.0;
    final circleSize = compact ? 18.0 : 20.0;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 10 : 12,
        vertical: compact ? 5 : 6,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: circleSize,
            height: circleSize,
            decoration: BoxDecoration(
              color: circleColor,
              shape: BoxShape.circle,
            ),
            child: Icon(
              AppColors.statusIcon(status),
              color: Colors.white,
              size: iconSize,
            ),
          ),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              displayLabel,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor,
                fontSize: compact ? 12 : 13,
                fontWeight: FontWeight.bold,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Primary solid `#146543` full-width button.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.height = 54,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: AppColors.border,
          disabledForegroundColor: AppColors.muted,
          elevation: 2,
          shadowColor: AppColors.primaryDark.withValues(alpha: 0.28),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontFamily: 'NotoSans',
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 22, color: Colors.white),
              const SizedBox(width: 10),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Secondary white outlined `#146543` full-width button.
class AppSecondaryButton extends StatelessWidget {
  const AppSecondaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.height = 54,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: height,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.surface,
          foregroundColor: AppColors.primary,
          side: const BorderSide(color: AppColors.primary, width: 1.5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontFamily: 'NotoSans',
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 22, color: AppColors.primary),
              const SizedBox(width: 10),
            ],
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Standard top header bar used inside AppCanvas screens.
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.leading,
    this.trailing,
  });

  final String title;
  final Widget? leading;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
      child: Row(
        children: [
          if (leading != null) ...[
            leading!,
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 10),
            trailing!,
          ],
        ],
      ),
    );
  }
}

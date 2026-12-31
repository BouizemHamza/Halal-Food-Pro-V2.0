import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:halal_food/app_router.dart';
import 'package:halal_food/l10n/app_localizations.dart';
import 'package:halal_food/providers/locale_notifier.dart';
import 'package:halal_food/theme/app_theme.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:get_storage/get_storage.dart';

final isHoveredProvider = StateProvider<bool>((ref) => false);

@RoutePage()
class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final TextEditingController _barcodeController = TextEditingController();

  @override
  void dispose() {
    _barcodeController.dispose();
    super.dispose();
  }

  void _submitBarcode(String value) {
    final barcode = value.trim();
    if (barcode.isNotEmpty && barcode.length >= 8) {
      context.router.push(ResultRoute(barcode: barcode));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: AppCanvas(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.halalFood,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ),
                    AppLanguageButton(
                      onSelected: (String languageCode) {
                        GetStorage().write('locale', languageCode);
                        ref
                            .read(localeNotifierProvider.notifier)
                            .setLocale(Locale(languageCode));
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Animated, clearly clickable hero barcode scan card
                      _AnimatedScanHeroCard(
                        title: l10n.scanBarcode,
                        subtitle:
                            '${l10n.halal} • ${l10n.haram} • ${l10n.mushbooh}',
                        ctaLabel: l10n.barcodeScanning,
                        onTap: () =>
                            context.router.push(const BarcodeScannerRoute()),
                      ),
                      const SizedBox(height: 26),
                      Text(
                        l10n.orElse,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _barcodeController,
                        keyboardType: const TextInputType.numberWithOptions(
                          signed: true,
                        ),
                        textInputAction: TextInputAction.search,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AppColors.ink,
                        ),
                        decoration: InputDecoration(
                          hintText: l10n.enterBarcode,
                          prefixIcon: const Icon(
                            Symbols.barcode,
                            color: AppColors.muted,
                            size: 26,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () =>
                                _submitBarcode(_barcodeController.text),
                            icon: const Icon(
                              Symbols.arrow_forward,
                              color: AppColors.primary,
                              weight: 700,
                            ),
                          ),
                        ),
                        onSubmitted: _submitBarcode,
                      ),
                      const SizedBox(height: 26),
                      _HomeNavTile(
                        title: l10n.searchAdditives,
                        icon: Symbols.search,
                        onTap: () => context.router.push(SearchRoute()),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.aboutApp,
                        icon: Symbols.info,
                        onTap: () => context.router.pushPath('/about'),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.explanation,
                        icon: Symbols.menu_book,
                        onTap: () => context.router.pushPath('/explanation'),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.howToUse,
                        icon: Symbols.help,
                        onTap: () => context.router.pushPath('/how-to-use'),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.usagePolicy,
                        icon: Symbols.policy,
                        onTap: () => context.router.pushPath('/usage-policy'),
                      ),
                      const SizedBox(height: 10),
                      _HomeNavTile(
                        title: l10n.donate,
                        icon: Symbols.favorite,
                        backgroundColor: AppColors.goldSoft,
                        borderColor: AppColors.gold.withValues(alpha: 0.55),
                        iconColor: AppColors.gold,
                        onTap: () => context.router.pushPath('/donate'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AnimatedScanHeroCard extends StatefulWidget {
  const _AnimatedScanHeroCard({
    required this.title,
    required this.subtitle,
    required this.ctaLabel,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final String ctaLabel;
  final VoidCallback onTap;

  @override
  State<_AnimatedScanHeroCard> createState() => _AnimatedScanHeroCardState();
}

class _AnimatedScanHeroCardState extends State<_AnimatedScanHeroCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _laserPosition;
  late final Animation<double> _bracketScale;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _laserPosition = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
    _bracketScale = Tween<double>(begin: 1.0, end: 1.045).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isRtl = Directionality.of(context) == TextDirection.rtl;

    return AnimatedScale(
      scale: _pressed ? 0.975 : 1.0,
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryDark.withValues(alpha: 0.34),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: widget.onTap,
            onHighlightChanged: (value) {
              if (_pressed != value) {
                setState(() => _pressed = value);
              }
            },
            splashColor: Colors.white.withValues(alpha: 0.16),
            highlightColor: Colors.white.withValues(alpha: 0.08),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(22, 24, 22, 22),
              child: Column(
                children: [
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      return Transform.scale(
                        scale: _bracketScale.value,
                        child: SizedBox(
                          width: 116,
                          height: 82,
                          child: CustomPaint(
                            painter: _BarcodeScanPainter(
                              progress: _laserPosition.value,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  Text(
                    widget.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    widget.subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.white.withValues(alpha: 0.85),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.16),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Symbols.photo_camera,
                          color: AppColors.primary,
                          size: 20,
                          weight: 600,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            widget.ctaLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryDark,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Icon(
                          isRtl
                              ? Icons.arrow_back_rounded
                              : Icons.arrow_forward_rounded,
                          color: AppColors.primary,
                          size: 18,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BarcodeScanPainter extends CustomPainter {
  const _BarcodeScanPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    // Subtle viewfinder backdrop
    final backdropPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.10)
      ..style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(4, 4, w - 8, h - 8),
        const Radius.circular(14),
      ),
      backdropPaint,
    );

    // Crisp barcode bars inside the viewfinder
    final barPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..style = PaintingStyle.fill;
    const List<double> widths = [3.5, 2.0, 5.0, 2.5, 4.0, 2.0, 3.0, 5.0, 2.5, 3.5];
    const double gap = 4.2;
    final double totalBarsWidth =
        widths.fold(0.0, (a, b) => a + b) + gap * (widths.length - 1);
    double x = (w - totalBarsWidth) / 2;
    const double barTop = 18;
    final double barHeight = h - 36;
    for (final bw in widths) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(x, barTop, bw, barHeight),
          const Radius.circular(1.5),
        ),
        barPaint,
      );
      x += bw + gap;
    }

    // White L-shaped corner brackets
    const double corner = 18;
    const double pad = 4;
    final bracketPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path()
      // Top-left
      ..moveTo(pad, pad + corner)
      ..lineTo(pad, pad + 6)
      ..quadraticBezierTo(pad, pad, pad + 6, pad)
      ..lineTo(pad + corner, pad)
      // Top-right
      ..moveTo(w - pad - corner, pad)
      ..lineTo(w - pad - 6, pad)
      ..quadraticBezierTo(w - pad, pad, w - pad, pad + 6)
      ..lineTo(w - pad, pad + corner)
      // Bottom-left
      ..moveTo(pad, h - pad - corner)
      ..lineTo(pad, h - pad - 6)
      ..quadraticBezierTo(pad, h - pad, pad + 6, h - pad)
      ..lineTo(pad + corner, h - pad)
      // Bottom-right
      ..moveTo(w - pad - corner, h - pad)
      ..lineTo(w - pad - 6, h - pad)
      ..quadraticBezierTo(w - pad, h - pad, w - pad, h - pad - 6)
      ..lineTo(w - pad, h - pad - corner);

    canvas.drawPath(path, bracketPaint);

    // Sweeping laser scan beam with soft glow
    final double laserY = 14 + progress * (h - 28);
    final glowRect = Rect.fromLTWH(10, laserY - 8, w - 20, 16);
    final glowPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF7FFFD4).withValues(alpha: 0.0),
          const Color(0xFF7FFFD4).withValues(alpha: 0.42),
          const Color(0xFF7FFFD4).withValues(alpha: 0.0),
        ],
      ).createShader(glowRect);
    canvas.drawRect(glowRect, glowPaint);

    final laserLinePaint = Paint()
      ..color = const Color(0xFFD6FFE8)
      ..strokeWidth = 2.4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(12, laserY),
      Offset(w - 12, laserY),
      laserLinePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _BarcodeScanPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

class _HomeNavTile extends StatelessWidget {
  const _HomeNavTile({
    required this.title,
    required this.icon,
    required this.onTap,
    this.backgroundColor = AppColors.surface,
    this.borderColor = AppColors.border,
    this.iconColor = AppColors.primary,
  });

  final String title;
  final IconData icon;
  final VoidCallback onTap;
  final Color backgroundColor;
  final Color borderColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      color: backgroundColor,
      borderColor: borderColor,
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      onTap: onTap,
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 22, weight: 600),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),
          ),
          const SizedBox(width: 8),
          const Icon(
            Icons.chevron_right_rounded,
            color: AppColors.muted,
            size: 22,
          ),
        ],
      ),
    );
  }
}

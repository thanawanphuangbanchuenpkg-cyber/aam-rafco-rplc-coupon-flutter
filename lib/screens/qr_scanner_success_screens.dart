import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/coupon.dart';
import '../theme/app_theme.dart';
import 'coupon_detail_screen.dart';
import '../widgets/coupon_tabs_and_cards.dart';

class CustomerQrScreen extends StatelessWidget {
  const CustomerQrScreen({
    super.key,
    required this.coupon,
    required this.secondsLeft,
    required this.onCancel,
    required this.onMockMerchantScan,
  });

  final Coupon coupon;
  final int secondsLeft;
  final VoidCallback onCancel;
  final VoidCallback onMockMerchantScan;

  @override
  Widget build(BuildContext context) {
    final minutes = (secondsLeft ~/ 60).toString().padLeft(2, '0');
    final seconds = (secondsLeft % 60).toString().padLeft(2, '0');

    return ScreenFrame(
      title: 'QR code',
      showBackButton: false,
      centerTitle: true,
      child: Stack(
        children: [
          const Positioned.fill(child: ColoredBox(color: AppColors.warmCanvas)),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.screen,
              12,
              AppSpace.screen,
              112,
            ),
            children: [
              GestureDetector(
                onDoubleTap: onMockMerchantScan,
                child: Container(
                  height: 380,
                  padding: const EdgeInsets.all(24.8),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: AppColors.labelSecondary.withValues(alpha: .29),
                      width: .8,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'ให้ร้านค้าสแกน QR Code นี้',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          color: AppColors.title,
                          height: 1.4,
                        ),
                      ),
                      SizedBox.square(
                        dimension: 200,
                        child: CustomPaint(
                          painter: QrMockPainter(
                            seed: coupon.id.codeUnits.fold<int>(
                              17,
                              (value, unit) => value * 31 + unit,
                            ),
                          ),
                        ),
                      ),
                      const Text(
                        'QR Code หมดอายุใน',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.muted,
                          height: 1.18,
                        ),
                      ),
                      Text(
                        '$minutes:$seconds',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.figmaOrange,
                          fontSize: 34,
                          height: 1.24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(
                        width: 279,
                        child: Text(
                          'หากครบ 10 นาทีโดยไม่มีการสแกน สิทธิ์นี้จะหมดอายุ',
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: 12,
                            height: 1.5,
                            color: AppColors.warmMuted,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const CustomerQrInstructions(),
            ],
          ),
          Positioned(
            left: AppSpace.screen,
            right: AppSpace.screen,
            bottom: 32,
            child: CustomerQrCancelButton(onPressed: onCancel),
          ),
        ],
      ),
    );
  }
}

class CustomerQrInstructions extends StatelessWidget {
  const CustomerQrInstructions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: .2),
          width: .8,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '📱 วิธีใช้งาน',
            style: TextStyle(
              color: AppColors.heavyOrange,
              fontSize: 14,
              height: 1.29,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          const Padding(
            padding: EdgeInsets.only(left: 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'แสดง QR Code นี้ให้ร้านค้า',
                  style: TextStyle(
                    color: AppColors.title,
                    fontSize: 12,
                    height: 1.47,
                  ),
                ),
                Text(
                  'เจ้าหน้าที่สแกน QR Code เพื่อยืนยันการใช้สิทธิ์',
                  style: TextStyle(
                    color: AppColors.title,
                    fontSize: 12,
                    height: 1.47,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CustomerQrCancelButton extends StatelessWidget {
  const CustomerQrCancelButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xffb85a00),
          side: const BorderSide(color: Color(0xffe6d8ce)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Text(
          'ยกเลิกการใช้สิทธิ์',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({
    super.key,
    required this.onBack,
    required this.onScanned,
  });

  final VoidCallback onBack;
  final VoidCallback onScanned;

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'สแกน QR ร้านค้า',
      onBack: onBack,
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.black,
                    AppColors.primary.withValues(alpha: .9),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.screen,
              52,
              AppSpace.screen,
              24,
            ),
            children: [
              GestureDetector(
                onTap: onScanned,
                child: Container(
                  height: 343,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.white, width: 3),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      'assets/figma/icon_qr_solid.svg',
                      width: 110,
                      height: 110,
                      colorFilter: const ColorFilter.mode(
                        Colors.white,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const InfoPanel(
                dark: true,
                title: 'วิธีใช้งาน',
                lines: [
                  'จัดกรอบให้ QR Code ของร้านค้าอยู่ในกรอบสี่เหลี่ยม',
                  'ระบบจะสแกนอัตโนมัติเมื่อ QR Code อยู่ในกรอบ',
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FigmaScannerScreen extends StatelessWidget {
  const FigmaScannerScreen({
    super.key,
    required this.onBack,
    required this.onScanned,
  });

  final VoidCallback onBack;
  final VoidCallback onScanned;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.primary.withValues(alpha: .72),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
        ),
        AppHeader(title: 'สแกน QR ร้านค้า', onBack: onBack),
        Positioned(
          left: AppSpace.screen,
          right: AppSpace.screen,
          top: 108,
          child: GestureDetector(
            onTap: onScanned,
            child: CustomPaint(
              painter: _ScannerFramePainter(),
              child: SizedBox(
                height: 343,
                child: Center(
                  child: SvgPicture.asset(
                    'assets/figma/icon_qr_solid.svg',
                    width: 96,
                    height: 96,
                    colorFilter: const ColorFilter.mode(
                      Colors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: AppSpace.screen,
          right: AppSpace.screen,
          top: 467,
          child: const InfoPanel(
            dark: true,
            title: 'วิธีใช้งาน',
            lines: [
              'จัดกรอบให้ QR Code ของร้านค้าอยู่ในกรอบสี่เหลี่ยม',
              'ระบบจะสแกนอัตโนมัติเมื่อ QR Code อยู่ในกรอบ',
            ],
          ),
        ),
      ],
    );
  }
}

class _ScannerFramePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final overlayPaint = Paint()..color = Colors.black.withValues(alpha: .16);
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(24)),
      overlayPaint,
    );

    final cornerPaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    const inset = 10.0;
    const length = 54.0;
    final w = size.width;
    final h = size.height;
    canvas.drawLine(
      const Offset(inset, inset),
      const Offset(inset + length, inset),
      cornerPaint,
    );
    canvas.drawLine(
      const Offset(inset, inset),
      const Offset(inset, inset + length),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(w - inset, inset),
      Offset(w - inset - length, inset),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(w - inset, inset),
      Offset(w - inset, inset + length),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(inset, h - inset),
      Offset(inset + length, h - inset),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(inset, h - inset),
      Offset(inset, h - inset - length),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(w - inset, h - inset),
      Offset(w - inset - length, h - inset),
      cornerPaint,
    );
    canvas.drawLine(
      Offset(w - inset, h - inset),
      Offset(w - inset, h - inset - length),
      cornerPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key, required this.coupon, required this.onHome});

  final Coupon coupon;
  final VoidCallback onHome;

  @override
  Widget build(BuildContext context) {
    return ScreenFrame(
      title: 'ใช้สิทธิ์สำเร็จ',
      showBackButton: false,
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.screen,
              24,
              AppSpace.screen,
              112,
            ),
            child: Column(
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 96,
                          height: 96,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primarySoft,
                          ),
                          child: const Center(
                            child: Text(
                              '✓',
                              style: TextStyle(
                                color: Color(0xff4caf50),
                                fontSize: 58,
                                fontWeight: FontWeight.w700,
                                height: 1,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 22),
                        const Text(
                          'ใช้สิทธิ์สำเร็จ',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          coupon.partner,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.muted,
                          ),
                        ),
                        const SizedBox(height: 24),
                        CouponCard(
                          coupon: coupon.copyWith(
                            status: CouponStatus.used,
                            usedAt: DateTime.now(),
                          ),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            left: AppSpace.screen,
            right: AppSpace.screen,
            bottom: 32,
            child: PrimaryActionButton(
              icon: Icons.home_outlined,
              label: 'กลับหน้าหลัก',
              onPressed: onHome,
            ),
          ),
        ],
      ),
    );
  }
}

class InfoPanel extends StatelessWidget {
  const InfoPanel({
    super.key,
    required this.title,
    required this.lines,
    this.dark = false,
  });

  final String title;
  final List<String> lines;
  final bool dark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? Colors.white.withValues(alpha: .14) : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: dark ? Colors.white.withValues(alpha: .22) : AppColors.border,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.info_outline_rounded,
                size: 18,
                color: dark ? Colors.white : AppColors.primary,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: dark ? Colors.white : AppColors.ink,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          for (final line in lines)
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(
                '• $line',
                style: TextStyle(
                  fontSize: 13,
                  height: 1.35,
                  color: dark ? Colors.white : AppColors.muted,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class QrMockPainter extends CustomPainter {
  const QrMockPainter({required this.seed});

  final int seed;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppColors.ink;
    final bg = Paint()..color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(12)),
      bg,
    );
    final cell = size.width / 21;
    final random = math.Random(seed);
    for (var y = 0; y < 21; y++) {
      for (var x = 0; x < 21; x++) {
        final finder =
            (x < 7 && y < 7) || (x > 13 && y < 7) || (x < 7 && y > 13);
        final filled = finder
            ? (x == 0 ||
                  y == 0 ||
                  x == 6 ||
                  y == 6 ||
                  (x >= 2 && x <= 4 && y >= 2 && y <= 4))
            : random.nextBool();
        if (filled) {
          canvas.drawRect(
            Rect.fromLTWH(x * cell, y * cell, cell * .86, cell * .86),
            paint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant QrMockPainter oldDelegate) =>
      oldDelegate.seed != seed;
}

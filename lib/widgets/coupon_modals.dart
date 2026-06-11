import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../theme/app_theme.dart';

class ConfirmModal extends StatelessWidget {
  const ConfirmModal({
    super.key,
    required this.title,
    required this.body,
    required this.confirmLabel,
    required this.onCancel,
    required this.onConfirm,
    this.danger = false,
  });

  final String title;
  final String body;
  final String confirmLabel;
  final VoidCallback onCancel;
  final VoidCallback onConfirm;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 311,
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: .18),
              blurRadius: 26,
              offset: const Offset(0, 14),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              body,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.muted,
                height: 1.45,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: OutlinedButton(
                      onPressed: onCancel,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xffb85a00),
                        side: const BorderSide(color: Color(0xffe6d8ce)),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: const Text('ยกเลิก'),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 44,
                    child: FilledButton(
                      onPressed: onConfirm,
                      style: FilledButton.styleFrom(
                        backgroundColor: danger
                            ? AppColors.red
                            : AppColors.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(22),
                        ),
                      ),
                      child: Text(
                        confirmLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class UseMethodSheet extends StatelessWidget {
  const UseMethodSheet({super.key, required this.onQr, required this.onScan});

  final VoidCallback onQr;
  final VoidCallback onScan;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Container(
      height: 345 + bottomInset,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: Color(0x1a4a2e8c),
            blurRadius: 16,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 12,
            child: Center(
              child: Container(
                width: 60,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0x261a1818),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          const Positioned(
            left: 24,
            top: 34,
            width: 260,
            child: Text(
              'เลือกวิธีใช้คูปอง',
              style: TextStyle(
                fontSize: 20,
                height: 28 / 20,
                fontWeight: FontWeight.w700,
                color: Color(0xff1a1f30),
              ),
            ),
          ),
          const Positioned(
            left: 24,
            top: 66,
            width: 294,
            child: Text(
              'เลือกวิธียืนยันสิทธิ์ ระบบจะเริ่มนับเวลา 10 นาทีหลังเลือก',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 12,
                height: 18 / 12,
                color: Color(0xff1a1f30),
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            top: 104,
            child: SheetOption(
              iconAsset: 'assets/figma/icon_qr_solid.svg',
              title: 'แสดง QR Code ให้ร้านค้าสแกน',
              subtitle:
                  'เหมาะเมื่อลูกค้าเปิด QR ให้พนักงานสแกนจากเครื่องร้าน',
              onTap: onQr,
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            top: 220,
            child: SheetOption(
              iconAsset: 'assets/figma/icon_camera_solid.svg',
              title: 'เปิดกล้องสแกน QR ร้านค้า',
              subtitle: 'เหมาะเมื่อร้านค้ามี QR ตั้งไว้หน้าจุดชำระเงิน',
              onTap: onScan,
            ),
          ),
          if (bottomInset > 0)
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: bottomInset,
              child: const ColoredBox(color: AppColors.surface),
            ),
        ],
      ),
    );
  }
}

class SheetOption extends StatelessWidget {
  const SheetOption({
    super.key,
    required this.iconAsset,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String iconAsset;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(24),
      onTap: onTap,
      child: Container(
        height: 104,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.tabBorder),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 15,
              top: 19,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xfffdfeff),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    iconAsset,
                    width: 34,
                    height: 34,
                    colorFilter: ColorFilter.mode(
                      AppColors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: 77,
              right: 31,
              top: 17,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  height: 22 / 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xff1a1f30),
                ),
              ),
            ),
            Positioned(
              left: 77,
              right: 31,
              top: 46,
              child: Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 12,
                  height: 18 / 12,
                  color: Color(0xff1a1f30),
                ),
              ),
            ),
            Positioned(
              right: 2,
              top: 26,
              width: 44,
              height: 44,
              child: SvgPicture.asset('assets/figma/icon_chevron_right.svg'),
            ),
          ],
        ),
      ),
    );
  }
}

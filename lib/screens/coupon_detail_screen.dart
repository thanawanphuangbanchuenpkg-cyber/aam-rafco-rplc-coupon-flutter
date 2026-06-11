import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/coupon.dart';
import '../theme/app_theme.dart';
import '../utils/coupon_utils.dart';
import '../widgets/coupon_tabs_and_cards.dart';

class CouponDetailScreen extends StatelessWidget {
  const CouponDetailScreen({
    super.key,
    required this.coupon,
    required this.onBack,
    required this.onClaim,
    required this.onUse,
  });

  final Coupon coupon;
  final VoidCallback onBack;
  final VoidCallback onClaim;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    final action = switch (coupon.status) {
      CouponStatus.claimable => DetailAction.claim,
      CouponStatus.ready => DetailAction.use,
      _ => DetailAction.none,
    };
    return ScreenFrame(
      title: 'รายละเอียดสิทธิ์',
      onBack: onBack,
      child: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpace.screen,
              0,
              AppSpace.screen,
              112,
            ),
            children: [
              const SizedBox(height: 12),
              CouponHero(coupon: coupon),
              const SizedBox(height: 16),
              Text(
                coupon.description,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.45,
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 14),
              RewardTitle(coupon: coupon),
              const SizedBox(height: 12),
              MetadataList(coupon: coupon),
            ],
          ),
          if (action != DetailAction.none)
            Positioned(
              left: AppSpace.screen,
              right: AppSpace.screen,
              bottom: 24,
              child: PrimaryActionButton(
                icon: action == DetailAction.claim
                    ? Icons.add_card_rounded
                    : Icons.local_activity_outlined,
                label: action == DetailAction.claim ? 'รับสิทธิ์' : 'ใช้สิทธิ์',
                onPressed: action == DetailAction.claim ? onClaim : onUse,
              ),
            ),
        ],
      ),
    );
  }
}

class FigmaDetailScreen extends StatelessWidget {
  const FigmaDetailScreen({
    super.key,
    required this.coupon,
    required this.onBack,
    required this.onClaim,
    required this.onUse,
  });

  final Coupon coupon;
  final VoidCallback onBack;
  final VoidCallback onClaim;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    final action = switch (coupon.status) {
      CouponStatus.claimable => DetailAction.claim,
      CouponStatus.ready => DetailAction.use,
      _ => DetailAction.none,
    };
    return SizedBox.expand(
      child: ColoredBox(
        color: AppColors.canvas,
        child: Stack(
          children: [
            Positioned(
              left: 0,
              right: 0,
              top: 48,
              child: CouponHero(coupon: coupon),
            ),
            Positioned(
              left: AppSpace.screen,
              right: AppSpace.screen,
              top: 323,
              child: Text(
                coupon.title,
                maxLines: 2,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 20,
                  height: 1.35,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Positioned(
              left: AppSpace.screen,
              right: AppSpace.screen,
              top: 398,
              child: RewardTitle(coupon: coupon),
            ),
            Positioned(
              left: AppSpace.screen,
              right: AppSpace.screen,
              top: 474,
              child: MetadataList(coupon: coupon),
            ),
            if (action != DetailAction.none)
              Positioned(
                left: AppSpace.screen,
                right: AppSpace.screen,
                bottom: 32,
                child: PrimaryActionButton(
                  icon: action == DetailAction.claim
                      ? Icons.add_card_rounded
                      : Icons.local_activity_outlined,
                  label: action == DetailAction.claim
                      ? 'รับสิทธิ์'
                      : 'ใช้สิทธิ์',
                  onPressed: action == DetailAction.claim ? onClaim : onUse,
                ),
              ),
            if (action == DetailAction.none)
              Positioned(
                left: AppSpace.screen,
                right: AppSpace.screen,
                bottom: 32,
                child: DetailStatusButton(status: coupon.status),
              ),
            AppHeader(title: 'สิทธิ์ AAM', onBack: onBack),
          ],
        ),
      ),
    );
  }
}

class StableDetailScreen extends StatelessWidget {
  const StableDetailScreen({
    super.key,
    required this.coupon,
    required this.onBack,
    required this.onClaim,
    required this.onUse,
  });

  final Coupon coupon;
  final VoidCallback onBack;
  final VoidCallback onClaim;
  final VoidCallback onUse;

  @override
  Widget build(BuildContext context) {
    final action = switch (coupon.status) {
      CouponStatus.claimable => DetailAction.claim,
      CouponStatus.ready => DetailAction.use,
      _ => DetailAction.none,
    };

    return SizedBox.expand(
      child: ColoredBox(
        color: Colors.white,
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: action == DetailAction.none ? 32 : 112,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 48),
                    CouponHero(coupon: coupon),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: Text(
                        coupon.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 20,
                          height: 1.35,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: RewardTitle(coupon: coupon),
                    ),
                    if (expiryUrgencyFor(coupon) case final urgency?)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                        child: ExpiryUrgencyNotice(urgency: urgency),
                      ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      child: MetadataList(coupon: coupon),
                    ),
                    if (action == DetailAction.none)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
                        child: DetailStatusButton(status: coupon.status),
                      ),
                  ],
                ),
              ),
            ),
            if (action != DetailAction.none)
              Positioned(
                left: AppSpace.screen,
                right: AppSpace.screen,
                bottom: 32,
                child: PrimaryActionButton(
                  icon: action == DetailAction.claim
                      ? Icons.add_card_rounded
                      : Icons.local_activity_outlined,
                  label: action == DetailAction.claim
                      ? 'รับสิทธิ์'
                      : 'ใช้สิทธิ์',
                  onPressed: action == DetailAction.claim ? onClaim : onUse,
                ),
              ),
            AppHeader(title: 'สิทธิ์ AAM', onBack: onBack),
          ],
        ),
      ),
    );
  }
}

class DetailStatusButton extends StatelessWidget {
  const DetailStatusButton({super.key, required this.status});

  final CouponStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, icon) = switch (status) {
      CouponStatus.used => (
        '\u0e43\u0e0a\u0e49\u0e2a\u0e34\u0e17\u0e18\u0e34\u0e4c\u0e41\u0e25\u0e49\u0e27',
        Icons.check_rounded,
      ),
      CouponStatus.expired => (
        '\u0e2b\u0e21\u0e14\u0e2d\u0e32\u0e22\u0e38',
        Icons.event_busy_outlined,
      ),
      CouponStatus.quotaFull => (
        '\u0e2a\u0e34\u0e17\u0e18\u0e34\u0e4c\u0e40\u0e15\u0e47\u0e21',
        Icons.block_rounded,
      ),
      _ => (
        '\u0e44\u0e21\u0e48\u0e1e\u0e23\u0e49\u0e2d\u0e21\u0e43\u0e0a\u0e49\u0e07\u0e32\u0e19',
        Icons.info_outline_rounded,
      ),
    };
    final iconSize = status == CouponStatus.used ? 24.0 : 20.0;

    return Container(
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.disabledSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 24,
            height: 24,
            child: Center(
              child: Icon(
                icon,
                size: iconSize,
                color: AppColors.labelSecondary,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: AppColors.muted,
            ),
          ),
        ],
      ),
    );
  }
}

class CouponHero extends StatelessWidget {
  const CouponHero({super.key, required this.coupon});

  final Coupon coupon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 259,
      alignment: Alignment.center,
      color: AppColors.productPanel,
      child: SizedBox(
        width: 259,
        height: 259,
        child: Image.asset(
          _detailImageFor(coupon),
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Center(
            child: Icon(
              Icons.confirmation_number_outlined,
              color: AppColors.primary,
              size: 64,
            ),
          ),
        ),
      ),
    );
  }
}

String _detailImageFor(Coupon coupon) {
  if (coupon.isBirthday) return 'assets/figma/coupon_food.png';
  return switch (coupon.category) {
    ClaimCategory.food => 'assets/figma/coupon_food.png',
    ClaimCategory.service => 'assets/figma/coupon_staff.png',
    ClaimCategory.all => 'assets/figma/coupon_car_news.png',
  };
}

class RewardTitle extends StatelessWidget {
  const RewardTitle({super.key, required this.coupon});

  final Coupon coupon;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.productPanel,
        borderRadius: BorderRadius.circular(AppSpace.radius),
        border: Border.all(color: AppColors.orangeStroke.withValues(alpha: .45)),
      ),
      child: Text(
        coupon.reward,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w800,
          color: AppColors.productOlive,
        ),
      ),
    );
  }
}

class ExpiryUrgencyNotice extends StatelessWidget {
  const ExpiryUrgencyNotice({super.key, required this.urgency});

  final ExpiryUrgency urgency;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: urgency.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: urgency.border),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .72),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              urgency.critical
                  ? Icons.warning_amber_rounded
                  : Icons.schedule_rounded,
              size: 18,
              color: urgency.foreground,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              urgency.detailLabel,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: urgency.foreground,
                fontSize: 13,
                height: 1.35,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DashedRRectBorderPainter extends CustomPainter {
  const DashedRRectBorderPainter({
    required this.color,
    required this.radius,
    this.strokeWidth = 1,
    this.dash = 6,
    this.gap = 4,
  });

  final Color color;
  final double radius;
  final double strokeWidth;
  final double dash;
  final double gap;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(
      rect.deflate(strokeWidth / 2),
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..color = color;

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        final next = math.min(distance + dash, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), paint);
        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(covariant DashedRRectBorderPainter oldDelegate) {
    return color != oldDelegate.color ||
        radius != oldDelegate.radius ||
        strokeWidth != oldDelegate.strokeWidth ||
        dash != oldDelegate.dash ||
        gap != oldDelegate.gap;
  }
}

class MetadataList extends StatelessWidget {
  const MetadataList({super.key, required this.coupon});

  final Coupon coupon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MetadataRow(
          iconAsset: 'assets/figma/icon_location.svg',
          label: 'สถานที่ใช้ได้',
          value: coupon.location,
        ),
        const MetadataDivider(),
        MetadataRow(
          iconAsset: 'assets/figma/icon_time.svg',
          label: 'ระยะเวลา',
          value: coupon.period,
        ),
        const MetadataDivider(),
        MetadataRow(
          iconAsset: 'assets/figma/icon_group.svg',
          label: 'จำนวนการใช้สิทธิ์',
          value: coupon.status == CouponStatus.quotaFull
              ? 'ใช้แล้ว 100%'
              : 'ใช้แล้ว ${(coupon.usagePercent * 100).round()}%',
          progress: coupon.usagePercent,
        ),
        if (coupon.usedAt != null) ...[
          const MetadataDivider(),
          MetadataRow(
            iconAsset: 'assets/figma/icon_coupon.svg',
          label: 'เวลาที่ใช้สิทธิ์',
            value: formatUsedAt(coupon.usedAt!),
          ),
        ],
      ],
    );
  }
}

class MetadataDivider extends StatelessWidget {
  const MetadataDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 16),
      child: Divider(height: 1, thickness: 1, color: Color(0xffeeeeee)),
    );
  }
}

class MetadataRow extends StatelessWidget {
  const MetadataRow({
    super.key,
    required this.iconAsset,
    required this.label,
    required this.value,
    this.progress,
  });

  final String iconAsset;
  final String label;
  final String value;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 45,
            height: 45,
            margin: const EdgeInsets.only(left: 0, right: 8),
            decoration: BoxDecoration(
              color: AppColors.disabledSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: SvgPicture.asset(
                iconAsset,
                width: 24,
                height: 24,
                colorFilter: const ColorFilter.mode(
                  AppColors.labelSecondary,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 16.5 / 12,
                    color: AppColors.muted,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        value,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 16.5 / 16,
                          color: AppColors.ink,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    if (progress != null) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(99),
                          child: LinearProgressIndicator(
                            minHeight: 12,
                            value: progress!.clamp(0, 1),
                            color: progress! >= 1
                                ? AppColors.orange
                                : AppColors.primary,
                            backgroundColor: const Color(0xffededed),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PrimaryActionButton extends StatelessWidget {
  const PrimaryActionButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    this.danger = false,
    this.iconAsset,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final bool danger;
  final String? iconAsset;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: (iconAsset == null && icon != Icons.local_activity_outlined)
            ? Icon(icon, size: 22)
            : SvgPicture.asset(
                iconAsset ?? 'assets/figma/icon_coupon.svg',
                width: 22,
                height: 22,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
        label: Text(
          label,
          style: const TextStyle(
            fontFamily: 'Prompt',
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: danger ? AppColors.red : AppColors.productOlive,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}

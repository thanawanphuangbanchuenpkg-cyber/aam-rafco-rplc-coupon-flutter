import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/coupon.dart';
import '../theme/app_theme.dart';
import '../utils/coupon_utils.dart';

class CouponTabShell extends StatelessWidget {
  const CouponTabShell({
    super.key,
    required this.tab,
    required this.category,
    required this.coupons,
    required this.onTab,
    required this.onCategory,
    required this.onOpenDetail,
    required this.onClaim,
  });

  final MainTab tab;
  final ClaimCategory category;
  final List<Coupon> coupons;
  final ValueChanged<MainTab> onTab;
  final ValueChanged<ClaimCategory> onCategory;
  final ValueChanged<Coupon> onOpenDetail;
  final ValueChanged<Coupon> onClaim;

  @override
  Widget build(BuildContext context) {
    final readyCoupons =
        coupons.where((c) => c.status == CouponStatus.ready).toList()
          ..sort(compareCouponForTab);
    final claimCoupons = coupons.where((c) {
      final statusOk =
          c.status == CouponStatus.claimable ||
          c.status == CouponStatus.quotaFull;
      final categoryOk =
          category == ClaimCategory.all || c.category == category;
      return statusOk && categoryOk;
    }).toList()..sort(compareCouponForTab);
    final historyCoupons =
        coupons
            .where(
              (c) =>
                  c.status == CouponStatus.used ||
                  c.status == CouponStatus.expired,
            )
            .toList()
          ..sort(compareCouponForTab);

    return ScreenFrame(
      title: 'คูปอง',
      showBackButton: true,
      child: Column(
        children: [
          CouponTabs(selected: tab, onChanged: onTab),
          const SizedBox(height: 8),
          Expanded(
            child: switch (tab) {
              MainTab.myCoupons => MyCouponsView(
                coupons: readyCoupons,
                onOpenDetail: onOpenDetail,
              ),
              MainTab.claimCoupons => ClaimCouponsView(
                category: category,
                coupons: claimCoupons,
                onCategory: onCategory,
                onOpenDetail: onOpenDetail,
                onClaim: onClaim,
              ),
              MainTab.history => HistoryView(
                coupons: historyCoupons,
                onOpenDetail: onOpenDetail,
              ),
            },
          ),
        ],
      ),
    );
  }
}

class ScreenFrame extends StatelessWidget {
  const ScreenFrame({
    super.key,
    required this.title,
    required this.child,
    this.onBack,
    this.showBackButton = true,
    this.centerTitle = false,
  });

  final String title;
  final Widget child;
  final VoidCallback? onBack;
  final bool showBackButton;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AppHeader(
          title: title,
          onBack: onBack,
          showBackButton: showBackButton,
          centerTitle: centerTitle,
        ),
        Expanded(child: child),
      ],
    );
  }
}

class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.onBack,
    this.showBackButton = true,
    this.centerTitle = false,
  });

  final String title;
  final VoidCallback? onBack;
  final bool showBackButton;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    final headerIconAsset = switch (AppColors.brand) {
      CouponBrand.rafco => 'assets/figma/icon_coupon_header_rafco.svg',
      CouponBrand.rplc => 'assets/figma/icon_coupon_header_rplc.svg',
      CouponBrand.aam => 'assets/figma/icon_coupon_header.svg',
    };

    return Container(
      height: 106,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: .8),
      ),
      child: Stack(
        children: [
          const Positioned(
            left: 32,
            top: 13,
            child: Text(
              '9:41',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: Colors.black,
              ),
            ),
          ),
          const Positioned(
            right: 23,
            top: 17,
            child: Row(
              children: [
                Icon(Icons.signal_cellular_alt_rounded, size: 17),
                SizedBox(width: 4),
                Icon(Icons.wifi_rounded, size: 17),
                SizedBox(width: 4),
                Icon(Icons.battery_full_rounded, size: 24),
              ],
            ),
          ),
          if (showBackButton)
            Positioned(
              left: 24,
              top: 67,
              width: 24,
              height: 24,
              child: IconButton(
                padding: EdgeInsets.zero,
                onPressed: onBack ?? () {},
                icon: const Icon(Icons.chevron_left_rounded, size: 28),
                color: AppColors.ink,
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            top: 67,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.black8,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Transform.translate(
                      offset: const Offset(-0.44, 0),
                      child: SvgPicture.asset(
                        headerIconAsset,
                        width: 24,
                        height: 24,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 16,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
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

class CouponTabs extends StatelessWidget {
  const CouponTabs({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final MainTab selected;
  final ValueChanged<MainTab> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        8,
        AppSpace.screen,
        0,
      ),
      child: Container(
        height: 45,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.primarySoft,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            _TabButton(
              label: 'พร้อมใช้งาน',
              active: selected == MainTab.myCoupons,
              onTap: () => onChanged(MainTab.myCoupons),
            ),
            _TabButton(
              label: 'คูปองอื่นๆ',
              active: selected == MainTab.claimCoupons,
              onTap: () => onChanged(MainTab.claimCoupons),
            ),
            _TabButton(
              label: 'ประวัติ',
              active: selected == MainTab.history,
              onTap: () => onChanged(MainTab.history),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? AppColors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: active ? Border.all(color: AppColors.tabBorder) : null,
            boxShadow: active
                ? [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .08),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 14,
              letterSpacing: .14,
              fontWeight: FontWeight.w400,
              color: AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

class MyCouponsView extends StatelessWidget {
  const MyCouponsView({
    super.key,
    required this.coupons,
    required this.onOpenDetail,
  });

  final List<Coupon> coupons;
  final ValueChanged<Coupon> onOpenDetail;

  @override
  Widget build(BuildContext context) {
    if (coupons.isEmpty) return const EmptyState();
    final birthday = coupons.where((c) => c.isBirthday).toList();
    final regular = coupons.where((c) => !c.isBirthday).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        0,
        AppSpace.screen,
        24,
      ),
      children: [
        if (birthday.isNotEmpty) ...[
          const SectionTitle(title: 'พิเศษ'),
          CouponCard(
            coupon: birthday.first,
            highlight: true,
            onTap: () => onOpenDetail(birthday.first),
          ),
          const SizedBox(height: 10),
        ],
        const SectionTitle(title: 'คูปองพร้อมใช้'),
        for (final coupon in regular) ...[
          CouponCard(coupon: coupon, onTap: () => onOpenDetail(coupon)),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class ClaimCouponsView extends StatelessWidget {
  const ClaimCouponsView({
    super.key,
    required this.category,
    required this.coupons,
    required this.onCategory,
    required this.onOpenDetail,
    required this.onClaim,
  });

  final ClaimCategory category;
  final List<Coupon> coupons;
  final ValueChanged<ClaimCategory> onCategory;
  final ValueChanged<Coupon> onOpenDetail;
  final ValueChanged<Coupon> onClaim;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        0,
        AppSpace.screen,
        24,
      ),
      children: [
        CategoryTabs(selected: category, onChanged: onCategory),
        const SizedBox(height: 12),
        for (final coupon in coupons) ...[
          CouponCard(
            coupon: coupon,
            onTap: () => onOpenDetail(coupon),
            actionLabel: coupon.status == CouponStatus.quotaFull
                ? 'สิทธิ์เต็ม'
                : 'รับสิทธิ์',
            onAction: coupon.status == CouponStatus.quotaFull
                ? null
                : () => onClaim(coupon),
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class HistoryView extends StatelessWidget {
  const HistoryView({
    super.key,
    required this.coupons,
    required this.onOpenDetail,
  });

  final List<Coupon> coupons;
  final ValueChanged<Coupon> onOpenDetail;

  @override
  Widget build(BuildContext context) {
    if (coupons.isEmpty) {
      return const EmptyState(
        title: 'ยังไม่มีประวัติ',
        message: 'คูปองที่ใช้แล้วหรือหมดอายุจะแสดงที่นี่',
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpace.screen,
        8,
        AppSpace.screen,
        24,
      ),
      children: [
        const SectionTitle(title: 'ใช้แล้ว / หมดอายุ'),
        for (final coupon in coupons) ...[
          CouponCard(
            coupon: coupon,
            onTap: () => onOpenDetail(coupon),
            showUsedAt: true,
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

class CategoryTabs extends StatelessWidget {
  const CategoryTabs({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final ClaimCategory selected;
  final ValueChanged<ClaimCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Pill(
          label: 'ทั้งหมด',
          selected: selected == ClaimCategory.all,
          onTap: () => onChanged(ClaimCategory.all),
        ),
        const SizedBox(width: 8),
        _Pill(
          label: 'อาหาร',
          selected: selected == ClaimCategory.food,
          onTap: () => onChanged(ClaimCategory.food),
        ),
        const SizedBox(width: 8),
        _Pill(
          label: 'บริการ',
          selected: selected == ClaimCategory.service,
          onTap: () => onChanged(ClaimCategory.service),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? AppColors.primary : AppColors.border,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: .18),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
            color: selected ? Colors.white : AppColors.muted,
          ),
        ),
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    this.title = 'ยังไม่มีสิทธิ์',
    this.message = 'สิทธิ์ที่พร้อมใช้งานจะแสดงที่นี่',
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        width: 240,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 74,
              height: 74,
              decoration: BoxDecoration(
                color: AppColors.faint,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.account_balance_wallet_outlined,
                size: 38,
                color: AppColors.muted,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 13, color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32,
      child: Align(
        alignment: Alignment.topCenter,
        child: Row(
          children: [
            SizedBox(
              width: 3,
              height: 16,
              child: DecoratedBox(
                decoration: BoxDecoration(color: AppColors.primary),
              ),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.ink,
                shadows: [
                  Shadow(
                    color: Color(0x33000000),
                    offset: Offset(0, 1),
                    blurRadius: 2,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ExpiryUrgencyChip extends StatelessWidget {
  const ExpiryUrgencyChip({super.key, required this.urgency});

  final ExpiryUrgency urgency;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        height: 20,
        padding: const EdgeInsets.symmetric(horizontal: 7),
        decoration: BoxDecoration(
          color: urgency.background,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: urgency.border, width: .8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              urgency.critical
                  ? Icons.warning_amber_rounded
                  : Icons.schedule_rounded,
              size: 12,
              color: urgency.foreground,
            ),
            const SizedBox(width: 3),
            Text(
              urgency.shortLabel,
              style: TextStyle(
                color: urgency.foreground,
                fontSize: 10,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CouponCard extends StatelessWidget {
  const CouponCard({
    super.key,
    required this.coupon,
    required this.onTap,
    this.highlight = false,
    this.actionLabel,
    this.onAction,
    this.showUsedAt = false,
  });

  final Coupon coupon;
  final VoidCallback onTap;
  final bool highlight;
  final String? actionLabel;
  final VoidCallback? onAction;
  final bool showUsedAt;

  @override
  Widget build(BuildContext context) {
    final actionDisabled =
        coupon.status == CouponStatus.used ||
        coupon.status == CouponStatus.expired ||
        coupon.status == CouponStatus.quotaFull;
    final dimCard = actionDisabled;
    final showUsage = coupon.status == CouponStatus.claimable;
    final urgency = expiryUrgencyFor(coupon);
    final showUsedAtLine =
        showUsedAt &&
        coupon.status == CouponStatus.used &&
        coupon.usedAt != null;
    final birthdayGradient = AppColors.brand == CouponBrand.rplc
        ? const LinearGradient(
            colors: [Color(0xfffef9c3), Color(0xffe9eae8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )
        : const LinearGradient(
            colors: [Color(0xffffe6f0), Color(0xfff0e6ff)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          );
    final actionDividerColor = actionDisabled
        ? AppColors.barBorder
            : AppColors.brand == CouponBrand.rafco
        ? AppColors.primary.withValues(alpha: .15)
        : AppColors.orangeDash;
    return InkWell(
      borderRadius: BorderRadius.circular(AppSpace.cardRadius),
      onTap: onTap,
      child: Opacity(
        opacity: dimCard ? .60 : 1,
        child: SizedBox(
          height: 106,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final leftWidth = constraints.maxWidth - 106;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: leftWidth,
                  height: 106,
                    padding: const EdgeInsets.fromLTRB(8, 8, 5, 8),
                  decoration: BoxDecoration(
                    gradient: highlight ? birthdayGradient : null,
                    color: highlight ? null : Colors.white,
                    borderRadius: BorderRadius.circular(AppSpace.cardRadius),
                    border: highlight
                        ? null
                        : Border.all(color: AppColors.couponCardBorder),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 90,
                        height: 90,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: highlight
                              ? const _BirthdayThumb()
                              : _CouponImageThumb(coupon: coupon),
                        ),
                      ),
                      const SizedBox(width: 8),
                          Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                                SizedBox(
                                  height: 52,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        highlight
                                            ? '🎂 สุขสันต์เดือนเกิด!'
                                            : coupon.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: highlight ? 13 : 14,
                                          height: 19.5 / 14,
                                          fontWeight: FontWeight.w700,
                                          color: highlight
                                              ? AppColors.pink
                                              : const Color(0xff1a1a1a),
                                        ),
                                      ),
                                      if (urgency != null && !highlight) ...[
                                        const SizedBox(height: 2),
                                        ExpiryUrgencyChip(urgency: urgency),
                                      ],
                                      Text(
                                        coupon.description,
                                        maxLines: highlight ? 2 : 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: highlight
                                              ? const Color(0xff7a2e48)
                                              : const Color(0xff888780),
                                          height: 16.5 / 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    if (showUsedAtLine) ...[
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          Icon(
                                            Icons.schedule_rounded,
                                            size: 11,
                                            color: AppColors.red.withValues(
                                              alpha: .78,
                                            ),
                                          ),
                                          const SizedBox(width: 3),
                                          Flexible(
                                            child: Text(
                                              'ใช้เมื่อ ${formatUsedAt(coupon.usedAt!)}',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.right,
                                              style: TextStyle(
                                                fontSize: 10,
                                                color: AppColors.red
                                                    .withValues(alpha: .78),
                                                height: 1.1,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                    ],
                                    if (showUsage) ...[
                                      Text(
                                        coupon.status == CouponStatus.claimable
                                            ? 'ใช้งานแล้ว ${(coupon.usagePercent * 100).round()}%'
                                            : 'Used ${(coupon.usagePercent * 100).round()}%',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: AppColors.red.withValues(
                                            alpha: .60,
                                          ),
                                          height: 1.1,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      _UsageAmountBar(
                                        value: coupon.usagePercent,
                                      ),
                                      const SizedBox(height: 2),
                                    ],
                                    Align(
                                      alignment: Alignment.centerRight,
                                      child: Text(
                                        coupon.status == CouponStatus.claimable
                                            ? 'ควรใช้ก่อน ${_compactDate(coupon.expiresOnKey)}'
                                            : 'Expired ${_compactDate(coupon.expiresOnKey)}',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        textAlign: TextAlign.right,
                                        style: TextStyle(
                                          fontSize: 10,
                                          height: 15 / 10,
                                          color: Colors.black.withValues(
                                            alpha: .20,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  SizedBox(
                    width: 106,
                    height: 106,
                    child: CustomPaint(
                      painter: _DashedDividerPainter(
                        color: actionDividerColor,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: actionDisabled ? AppColors.disabledSoft : null,
                          gradient: actionDisabled
                              ? null
                              : LinearGradient(
                                  colors: [
                                    AppColors.orangeSoft,
                                    AppColors.orangeSoft,
                                  ],
                                ),
                          borderRadius: BorderRadius.circular(
                            AppSpace.cardRadius,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: 52,
                              child: Center(
                                child: Text(
                                  _rewardLines(coupon),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color:
                                        actionDisabled
                                        ? AppColors.labelSecondary
                                        : AppColors.primary,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                    height: 1.22,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 90,
                              height: 34,
                              child:
                                Text(
                                  actionLabel ??
                                      (coupon.status == CouponStatus.used
                                          ? 'ใช้แล้ว'
                                          : coupon.status ==
                                                CouponStatus.expired
                                          ? 'หมดอายุ'
                                          : coupon.status ==
                                                CouponStatus.quotaFull
                                          ? 'สิทธิ์เต็ม'
                                          : 'ใช้สิทธิ์'),
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: actionDisabled
                                        ? AppColors.labelSecondary
                                        : Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ).wrapButton(
                                  enabled:
                                      !actionDisabled &&
                                      (onAction != null || actionLabel == null),
                                  color: actionDisabled
                                      ? AppColors.disabledSoft
                                      : AppColors.primary,
                                  borderColor: actionDisabled
                                      ? AppColors.labelSecondary
                                      : AppColors.primary,
                                  onTap: onAction,
                                ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  static String _compactDate(int yyyymmdd) {
    final raw = yyyymmdd.toString().padLeft(8, '0');
    return '${raw.substring(6, 8)}.${raw.substring(4, 6)}.${raw.substring(2, 4)}';
  }

  static String _rewardLines(Coupon coupon) {
    if (coupon.reward.contains('Portfolio')) return 'Portfolio\nbonus';
    if (coupon.reward.contains('Advisory')) return 'Advisory\n1:1';
    if (coupon.reward.contains('Fee')) return 'Fee\ncredit';
    if (coupon.reward.contains('Partner')) return 'Partner\nperk';
    if (coupon.reward.contains('Cashback')) return 'Cashback';
    if (coupon.reward.contains('Completed')) return 'Completed';
    if (coupon.reward.contains('Seat')) return 'Seat\nfull';
    return coupon.reward.replaceFirst(' ', '\n');
  }
}

class _CouponImageThumb extends StatelessWidget {
  const _CouponImageThumb({required this.coupon});

  final Coupon coupon;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/figma/coupon_placeholder.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) =>
              CustomPaint(painter: _CheckerThumbPainter()),
        ),
        if (coupon.status == CouponStatus.claimable)
          Positioned(
            left: 6,
            top: 6,
            child: Container(
              height: 19,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: .20),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SvgPicture.asset(
                    'assets/figma/icon_coupon_badge.svg',
                    width: 9,
                    height: 9,
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'ที่พัก',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      height: 15 / 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: .3,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _UsageAmountBar extends StatelessWidget {
  const _UsageAmountBar({required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final progress = value.clamp(0.0, 1.0).toDouble();
    return SizedBox(
      width: double.infinity,
      height: 4,
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Container(
            height: 4,
            decoration: BoxDecoration(
              color: const Color(0xffcfd4dc),
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          FractionallySizedBox(
            widthFactor: progress,
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.figmaOrange,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedDividerPainter extends CustomPainter {
  const _DashedDividerPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1;
    const dashHeight = 5.0;
    const dashGap = 4.0;
    const verticalInset = 8.0;
    final bottom = size.height - verticalInset;
    var y = verticalInset;
    while (y < bottom) {
      final dashEnd = y + dashHeight > bottom ? bottom : y + dashHeight;
      canvas.drawLine(Offset(0, y), Offset(0, dashEnd), paint);
      y += dashHeight + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedDividerPainter oldDelegate) {
    return oldDelegate.color != color;
  }
}

class _CheckerThumbPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const cell = 8.0;
    final light = Paint()..color = const Color(0xfff8fafc);
    final dark = Paint()..color = const Color(0xffedf1f6);
    canvas.drawRect(Offset.zero & size, light);
    for (var y = 0.0; y < size.height; y += cell) {
      for (var x = 0.0; x < size.width; x += cell) {
        final even = ((x / cell).floor() + (y / cell).floor()).isEven;
        canvas.drawRect(Rect.fromLTWH(x, y, cell, cell), even ? light : dark);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CheckerThumbPainter oldDelegate) => false;
}

class _BirthdayThumb extends StatelessWidget {
  const _BirthdayThumb();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xffffe6f0), Color(0xfff0e6ff)],
        ),
      ),
      child: Stack(
        children: [
          Center(
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: .72),
                shape: BoxShape.circle,
              ),
              child: Padding(
                padding: const EdgeInsets.all(13.5),
                child: SvgPicture.asset(
                  'assets/figma/icon_birthday_cake.svg',
                  colorFilter: const ColorFilter.mode(
                    AppColors.pink,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 6,
            top: 6,
            child: Container(
              height: 22,
              padding: const EdgeInsets.symmetric(horizontal: 7),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: .2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/figma/icon_coupon_badge.svg',
                    width: 9,
                    height: 9,
                  ),
                  const SizedBox(width: 3),
                  const Text(
                    'วันเกิด',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: .3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

extension _ButtonWrap on Widget {
  Widget wrapButton({
    required bool enabled,
    required Color color,
    required Color borderColor,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: enabled ? onTap : null,
        child: Container(
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: borderColor, width: .5),
          ),
          child: this,
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});

  final CouponStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, color, bg) = switch (status) {
      CouponStatus.claimable => (
        'รับสิทธิ์ได้',
        AppColors.primary,
        AppColors.primarySoft,
      ),
      CouponStatus.ready => (
        'พร้อมใช้งาน',
        AppColors.primary,
        AppColors.primarySoft,
      ),
      CouponStatus.used => ('ใช้แล้ว', AppColors.disabled, AppColors.faint),
      CouponStatus.expired => (
        'หมดอายุ',
        AppColors.red,
        const Color(0xffffeeee),
      ),
      CouponStatus.quotaFull => (
        'สิทธิ์เต็ม',
        AppColors.labelSecondary,
        AppColors.disabledSoft,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}




import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

enum MainTab { myCoupons, claimCoupons, history }

enum ClaimCategory { all, food, service }

enum CouponStatus { claimable, ready, used, expired, quotaFull }

enum DetailAction { claim, use, none }

class ExpiryUrgency {
  const ExpiryUrgency({required this.daysLeft, required this.critical});

  final int daysLeft;
  final bool critical;

  String get shortLabel {
    if (daysLeft == 0) return 'หมดอายุวันนี้';
    return 'เหลือ $daysLeft วัน';
  }

  String get detailLabel {
    if (daysLeft == 0) return 'สิทธิ์นี้หมดอายุวันนี้ รีบใช้ก่อนหมดเวลา';
    return 'สิทธิ์นี้กำลังจะหมดอายุใน $daysLeft วัน รีบใช้ก่อนหมดอายุ';
  }

  Color get background =>
      critical ? const Color(0xffffe5e5) : const Color(0xfffff1df);

  Color get foreground => critical ? AppColors.red : AppColors.heavyOrange;

  Color get border =>
      critical ? const Color(0xffffb8b8) : const Color(0xffffd2a1);
}

class Coupon {
  const Coupon({
    required this.id,
    required this.partner,
    required this.title,
    required this.description,
    required this.reward,
    required this.location,
    required this.period,
    required this.category,
    required this.status,
    required this.usagePercent,
    required this.expiresOnKey,
    this.isBirthday = false,
    this.usedAt,
  });

  final String id;
  final String partner;
  final String title;
  final String description;
  final String reward;
  final String location;
  final String period;
  final ClaimCategory category;
  final CouponStatus status;
  final double usagePercent;
  final int expiresOnKey;
  final bool isBirthday;
  final DateTime? usedAt;

  Coupon copyWith({CouponStatus? status, DateTime? usedAt}) {
    return Coupon(
      id: id,
      partner: partner,
      title: title,
      description: description,
      reward: reward,
      location: location,
      period: period,
      category: category,
      status: status ?? this.status,
      usagePercent: usagePercent,
      expiresOnKey: expiresOnKey,
      isBirthday: isBirthday,
      usedAt: usedAt ?? this.usedAt,
    );
  }
}

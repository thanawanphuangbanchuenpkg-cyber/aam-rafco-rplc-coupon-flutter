import '../models/coupon.dart';

bool isInactiveCoupon(Coupon coupon) {
  return coupon.status == CouponStatus.used ||
      coupon.status == CouponStatus.expired ||
      coupon.status == CouponStatus.quotaFull;
}

int _couponEventKey(Coupon coupon) {
  final usedAt = coupon.usedAt;
  if (usedAt != null) {
    return usedAt.millisecondsSinceEpoch;
  }
  return coupon.expiresOnKey;
}

int compareCouponForTab(Coupon a, Coupon b) {
  final aInactive = isInactiveCoupon(a);
  final bInactive = isInactiveCoupon(b);
  if (aInactive != bInactive) {
    return aInactive ? 1 : -1;
  }

  if (aInactive) {
    return _couponEventKey(b).compareTo(_couponEventKey(a));
  }

  final expiryCompare = a.expiresOnKey.compareTo(b.expiresOnKey);
  if (expiryCompare != 0) return expiryCompare;
  return a.title.compareTo(b.title);
}

DateTime _dateFromKey(int key) {
  final year = key ~/ 10000;
  final month = (key ~/ 100) % 100;
  final day = key % 100;
  return DateTime(year, month, day);
}

DateTime _todayOnly() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

int _daysUntilExpiry(Coupon coupon) {
  return _dateFromKey(coupon.expiresOnKey).difference(_todayOnly()).inDays;
}

ExpiryUrgency? expiryUrgencyFor(Coupon coupon) {
  if (isInactiveCoupon(coupon)) return null;
  final daysLeft = _daysUntilExpiry(coupon);
  if (daysLeft < 0 || daysLeft > 7) return null;
  final critical = daysLeft <= 3;
  return ExpiryUrgency(daysLeft: daysLeft, critical: critical);
}

String formatUsedAt(DateTime value) {
  final h = value.hour.toString().padLeft(2, '0');
  final m = value.minute.toString().padLeft(2, '0');
  return '${value.day}/${value.month}/${value.year + 543} $h:$m น.';
}

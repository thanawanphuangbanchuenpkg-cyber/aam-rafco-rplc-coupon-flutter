import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/mock_coupons.dart';
import '../models/coupon.dart';
import '../theme/app_theme.dart';
import '../widgets/coupon_modals.dart';
import '../widgets/coupon_tabs_and_cards.dart';
import 'coupon_detail_screen.dart';
import 'qr_scanner_success_screens.dart';

class CouponFlowPage extends StatefulWidget {
  const CouponFlowPage({super.key});

  @override
  State<CouponFlowPage> createState() => _CouponFlowPageState();
}

class _CouponFlowPageState extends State<CouponFlowPage> {
  MainTab _tab = _initialTab();
  ClaimCategory _category = ClaimCategory.all;
  Coupon? _detailCoupon;
  bool _showScanner = false;
  bool _showQr = false;
  bool _showSuccess = false;
  Timer? _qrTimer;
  int _qrSecondsLeft = 600;

  static MainTab _initialTab() {
    final params = Uri.base.queryParameters;
    final previewKey = params['v']?.toLowerCase() ?? '';
    if (params.containsKey('historyUsedAtPreview')) return MainTab.history;
    if (params.containsKey('claimCouponsPreview')) return MainTab.claimCoupons;
    if (previewKey.contains('history')) return MainTab.history;
    if (previewKey.contains('claim')) return MainTab.claimCoupons;
    return MainTab.myCoupons;
  }

  late List<Coupon> _coupons;

  @override
  void initState() {
    super.initState();
    _coupons = List.of(seedCoupons);
    if (Uri.base.queryParameters.containsKey('useMethodSheetPreview')) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        final coupon = _coupons.firstWhere(
          (item) => item.status == CouponStatus.ready,
          orElse: () => _coupons.first,
        );
        _showUseMethodSheet(coupon);
      });
    }
  }

  @override
  void dispose() {
    _qrTimer?.cancel();
    super.dispose();
  }

  Coupon get _activeDetail {
    final id = _detailCoupon?.id;
    return _coupons.firstWhere(
      (coupon) => coupon.id == id,
      orElse: () => _coupons.first,
    );
  }

  void _openTab(MainTab tab) {
    setState(() {
      _tab = tab;
      _detailCoupon = null;
      _showScanner = false;
      _showQr = false;
      _showSuccess = false;
    });
  }

  void _openDetail(Coupon coupon) {
    setState(() {
      _detailCoupon = coupon;
      _showScanner = false;
      _showQr = false;
      _showSuccess = false;
    });
  }

  void _updateCoupon(String id, CouponStatus status, {DateTime? usedAt}) {
    setState(() {
      _coupons = [
        for (final coupon in _coupons)
          if (coupon.id == id)
            coupon.copyWith(status: status, usedAt: usedAt)
          else
            coupon,
      ];
      _detailCoupon = _coupons.firstWhere((coupon) => coupon.id == id);
    });
  }

  Future<void> _claimCoupon(Coupon coupon) async {
    final confirmed = await _showConfirmDialog(
      title: 'ยืนยันการรับสิทธิ์',
      body: 'รับสิทธิ์ ${coupon.partner} ${coupon.reward} หรือไม่?',
      confirmLabel: 'ยืนยันรับสิทธิ์',
    );
    if (!mounted || !confirmed) return;
    setState(() {
      _coupons = [
        for (final item in _coupons)
          if (item.id == coupon.id)
            item.copyWith(status: CouponStatus.ready)
          else
            item,
      ];
      _tab = MainTab.myCoupons;
      _detailCoupon = null;
      _showScanner = false;
      _showQr = false;
      _showSuccess = false;
    });
  }

  Future<void> _startUseFlow(Coupon coupon) async {
    final confirmed = await _showConfirmDialog(
      title: 'ยืนยันการใช้สิทธิ์',
      body:
          'ต้องการใช้สิทธิ์นี้หรือไม่? หลังยืนยันให้เลือกรูปแบบ QR หรือสแกน QR จากเจ้าหน้าที่',
      confirmLabel: 'ยืนยัน',
    );
    if (!mounted || !confirmed) return;
    await _showUseMethodSheet(coupon);
  }

  Future<void> _cancelQrUse() async {
    final confirmed = await _showConfirmDialog(
      title: 'ยืนยันการยกเลิกใช้สิทธิ์',
      body:
          'ต้องการยกเลิกการใช้สิทธิ์ครั้งนี้หรือไม่? ระบบจะกลับไปหน้าสิทธิ์ที่พร้อมใช้งาน',
      confirmLabel: 'ยืนยัน',
      danger: true,
    );
    if (!mounted || !confirmed) return;
    _qrTimer?.cancel();
    setState(() {
      _showQr = false;
      _showScanner = false;
      _showSuccess = false;
      _qrSecondsLeft = 600;
    });
  }

  Future<bool> _showConfirmDialog({
    required String title,
    required String body,
    required String confirmLabel,
    bool danger = false,
  }) async {
    final result = await showGeneralDialog<bool>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss modal',
      barrierColor: Colors.black.withValues(alpha: .45),
      transitionDuration: const Duration(milliseconds: 180),
      pageBuilder: (context, animation, secondaryAnimation) {
        return Center(
          child: ConfirmModal(
            title: title,
            body: body,
            confirmLabel: confirmLabel,
            danger: danger,
            onCancel: () => Navigator.of(context).pop(false),
            onConfirm: () => Navigator.of(context).pop(true),
          ),
        );
      },
      transitionBuilder: (context, animation, _, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: ScaleTransition(
            scale: Tween(begin: .96, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            ),
            child: child,
          ),
        );
      },
    );
    return result ?? false;
  }

  Future<void> _showUseMethodSheet(Coupon coupon) async {
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: false,
      useSafeArea: true,
      barrierColor: Colors.black.withValues(alpha: .45),
      backgroundColor: Colors.transparent,
      transitionAnimationController: AnimationController(
        vsync: Navigator.of(context),
        duration: const Duration(milliseconds: 280),
        reverseDuration: const Duration(milliseconds: 220),
      ),
      builder: (context) {
        return UseMethodSheet(
          onQr: () {
            Navigator.of(context).pop();
            _openQr(coupon);
          },
          onScan: () {
            Navigator.of(context).pop();
            setState(() {
              _detailCoupon = coupon;
              _showScanner = true;
              _showQr = false;
              _showSuccess = false;
            });
          },
        );
      },
    );
  }

  void _openQr(Coupon coupon) {
    _qrTimer?.cancel();
    setState(() {
      _detailCoupon = coupon;
      _qrSecondsLeft = 600;
      _showQr = true;
      _showScanner = false;
      _showSuccess = false;
    });
    _qrTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_qrSecondsLeft <= 1) {
        timer.cancel();
        if (!mounted) return;
        _updateCoupon(coupon.id, CouponStatus.expired);
        setState(() {
          _showQr = false;
          _tab = MainTab.history;
          _detailCoupon = null;
        });
        return;
      }
      setState(() => _qrSecondsLeft--);
    });
  }

  void _completeUse(Coupon coupon) {
    _qrTimer?.cancel();
    _updateCoupon(coupon.id, CouponStatus.used, usedAt: DateTime.now());
    setState(() {
      _showQr = false;
      _showScanner = false;
      _showSuccess = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.canvas,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final screenWidth = constraints.maxWidth.isFinite
              ? constraints.maxWidth
              : 375.0;
          final screenHeight = constraints.maxHeight.isFinite
              ? constraints.maxHeight
              : 817.0;
          final appWidth = math.min(screenWidth, 430.0);
          final appHeight = screenWidth > 430
              ? math.min(math.max(screenHeight, 640.0), 932.0)
              : math.max(screenHeight, 640.0);
          final framedPreview = screenWidth > 430;

          return Center(
            child: SizedBox(
              width: appWidth,
              height: appHeight,
              child: Container(
                clipBehavior: Clip.antiAlias,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(framedPreview ? 20 : 0),
                  gradient: const LinearGradient(
                    colors: [AppColors.canvas, Color(0xffffffff)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                foregroundDecoration: BoxDecoration(
                  border: framedPreview
                      ? Border.all(color: Colors.black, width: 1.5)
                      : null,
                  borderRadius: BorderRadius.circular(framedPreview ? 20 : 0),
                ),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  transitionBuilder: _screenTransition,
                  layoutBuilder: (currentChild, previousChildren) {
                    return Stack(
                      fit: StackFit.expand,
                      alignment: Alignment.topLeft,
                      children: [...previousChildren, ?currentChild],
                    );
                  },
                  child: _buildCurrentScreen(),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  static Widget _screenTransition(Widget child, Animation<double> animation) {
    final key = child.key;
    final keyValue = key is ValueKey ? key.value.toString() : '';
    if (keyValue.startsWith('tab-')) {
      return child;
    }
    if (keyValue.startsWith('detail-')) {
      final slide = Tween<Offset>(
        begin: const Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic));
      return SlideTransition(
        position: slide,
        child: FadeTransition(opacity: animation, child: child),
      );
    }
    return FadeTransition(opacity: animation, child: child);
  }

  Widget _buildCurrentScreen() {
    if (_showSuccess) {
      return SuccessScreen(
        key: const ValueKey('success'),
        coupon: _activeDetail,
        onHome: () => _openTab(MainTab.myCoupons),
      );
    }
    if (_showQr) {
      return CustomerQrScreen(
        key: const ValueKey('qr'),
        coupon: _activeDetail,
        secondsLeft: _qrSecondsLeft,
        onCancel: _cancelQrUse,
        onMockMerchantScan: () => _completeUse(_activeDetail),
      );
    }
    if (_showScanner) {
      return FigmaScannerScreen(
        key: const ValueKey('scanner'),
        onBack: () => setState(() => _showScanner = false),
        onScanned: () => _completeUse(_activeDetail),
      );
    }
    if (_detailCoupon != null) {
      return StableDetailScreen(
        key: ValueKey('detail-${_activeDetail.id}-${_activeDetail.status}'),
        coupon: _activeDetail,
        onBack: () => setState(() => _detailCoupon = null),
        onClaim: () => _claimCoupon(_activeDetail),
        onUse: () => _startUseFlow(_activeDetail),
      );
    }
    return CouponTabShell(
      key: const ValueKey('tabs'),
      tab: _tab,
      category: _category,
      coupons: _coupons,
      onTab: _openTab,
      onCategory: (category) => setState(() => _category = category),
      onOpenDetail: _openDetail,
      onClaim: _claimCoupon,
    );
  }
}

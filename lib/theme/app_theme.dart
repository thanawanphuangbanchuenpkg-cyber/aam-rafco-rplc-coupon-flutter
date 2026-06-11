import 'package:flutter/material.dart';

enum CouponBrand { aam, rafco, rplc }

class AamColorPalette {
  const AamColorPalette({
    required this.canvas,
    required this.warmCanvas,
    required this.canvasCutout,
    required this.surface,
    required this.ink,
    required this.cocoa,
    required this.title,
    required this.muted,
    required this.warmMuted,
    required this.warmBorder,
    required this.faint,
    required this.border,
    required this.tabBorder,
    required this.primary,
    required this.figmaOrange,
    required this.primarySoft,
    required this.orange,
    required this.heavyOrange,
    required this.orangeStroke,
    required this.orangeSoft,
    required this.orangeDash,
    required this.pink,
    required this.pinkSoft,
    required this.red,
    required this.blue,
    required this.disabled,
    required this.disabledSoft,
    required this.labelSecondary,
    required this.black8,
    required this.black10,
    required this.barBorder,
    required this.yellow,
    required this.logoOrange,
    required this.logoPurple,
    required this.productGold,
    required this.productOlive,
    required this.productPanel,
  });

  final Color canvas;
  final Color warmCanvas;
  final Color canvasCutout;
  final Color surface;
  final Color ink;
  final Color cocoa;
  final Color title;
  final Color muted;
  final Color warmMuted;
  final Color warmBorder;
  final Color faint;
  final Color border;
  final Color tabBorder;
  final Color primary;
  final Color figmaOrange;
  final Color primarySoft;
  final Color orange;
  final Color heavyOrange;
  final Color orangeStroke;
  final Color orangeSoft;
  final Color orangeDash;
  final Color pink;
  final Color pinkSoft;
  final Color red;
  final Color blue;
  final Color disabled;
  final Color disabledSoft;
  final Color labelSecondary;
  final Color black8;
  final Color black10;
  final Color barBorder;
  final Color yellow;
  final Color logoOrange;
  final Color logoPurple;
  final Color productGold;
  final Color productOlive;
  final Color productPanel;
}

class AppColors {
  static CouponBrand _brand = _brandFromString(
    const String.fromEnvironment('COUPON_BRAND', defaultValue: 'aam'),
  );

  /// Production hook.
  ///
  /// When this feature is merged into AAMG production, call this once before
  /// opening CouponFlowPage:
  ///
  ///   AppColors.configureBrand(
  ///     `Get.find<AppConfigService>().countryConfigCollection`,
  ///   );
  ///
  /// Accepted values are the production BU strings: aam, rafco, rplc.
  static void configureBrand(String brand) {
    _brand = _brandFromString(brand);
  }

  static CouponBrand get brand => _brand;

  static CouponBrand _brandFromString(String brand) {
    switch (brand.toLowerCase().trim()) {
      case 'rafco':
      case 'blue':
        return CouponBrand.rafco;
      case 'rplc':
      case 'yellow':
      case 'olive':
        return CouponBrand.rplc;
      case 'aam':
      default:
        return CouponBrand.aam;
    }
  }

  static AamColorPalette get palette => switch (brand) {
    CouponBrand.rafco => rafcoPalette,
    CouponBrand.rplc => rplcPalette,
    CouponBrand.aam => currentPalette,
  };

  static const currentPalette = AamColorPalette(
    canvas: Colors.white,
    warmCanvas: Colors.white,
    canvasCutout: Colors.white,
    surface: Colors.white,
    ink: Color(0xff22221d),
    cocoa: Color(0xff2d2a22),
    title: Color(0xff2b2b25),
    muted: Color(0xff858179),
    warmMuted: Color(0xff8c8579),
    warmBorder: Color(0xffe7dfd1),
    faint: Color(0xfff7f1ff),
    border: Color(0xffeadfff),
    tabBorder: Color(0xffe3e9f4),
    primary: Color(0xff792aff),
    figmaOrange: Color(0xffff8a1f),
    primarySoft: Color(0xfff0e6ff),
    orange: Color(0xffff8a1f),
    heavyOrange: Color(0xff792aff),
    orangeStroke: Color(0xffd7c2ff),
    orangeSoft: Color(0x33792aff),
    orangeDash: Color(0x80792aff),
    pink: Color(0xffff2d55),
    pinkSoft: Color(0xfff0e5ff),
    red: Color(0xffff3b30),
    blue: Color(0xff2d6cdf),
    disabled: Color(0xffa7a199),
    disabledSoft: Color(0x1f767680),
    labelSecondary: Color(0x993c3c43),
    black8: Color(0x141a1818),
    black10: Color(0x1a1a1818),
    barBorder: Color(0x4d000000),
    yellow: Color(0xffffc20e),
    logoOrange: Color(0xffff8a1f),
    logoPurple: Color(0xff792aff),
    productGold: Color(0xffa169ff),
    productOlive: Color(0xff792aff),
    productPanel: Color(0xfff0e5ff),
  );

  static const rafcoPalette = AamColorPalette(
    canvas: Colors.white,
    warmCanvas: Colors.white,
    canvasCutout: Colors.white,
    surface: Colors.white,
    ink: Color(0xff1a1818),
    cocoa: Color(0xff1a1818),
    title: Color(0xff1a1818),
    muted: Color(0x801a1818),
    warmMuted: Color(0x801a1818),
    warmBorder: Color(0x40ea1b23),
    faint: Color(0x0dea1b23),
    border: Color(0x40ea1b23),
    tabBorder: Color(0x40ea1b23),
    primary: Color(0xff22409a),
    figmaOrange: Color(0xffea1b23),
    primarySoft: Color(0x1aea1b23),
    orange: Color(0xffea1b23),
    heavyOrange: Color(0xff22409a),
    orangeStroke: Color(0x2622409a),
    orangeSoft: Color(0x2622409a),
    orangeDash: Color(0x8022409a),
    pink: Color(0xffff2d55),
    pinkSoft: Color(0xfff0e5ff),
    red: Color(0xffea1b23),
    blue: Color(0xff22409a),
    disabled: Color(0xffa7a199),
    disabledSoft: Color(0x1f767680),
    labelSecondary: Color(0x993c3c43),
    black8: Color(0x141a1818),
    black10: Color(0x1a1a1818),
    barBorder: Color(0x4d000000),
    yellow: Color(0xffffc20e),
    logoOrange: Color(0xffea1b23),
    logoPurple: Color(0xff22409a),
    productGold: Color(0xff22409a),
    productOlive: Color(0xff22409a),
    productPanel: Color(0x2622409a),
  );

  static const rplcPalette = AamColorPalette(
    canvas: Colors.white,
    warmCanvas: Colors.white,
    canvasCutout: Colors.white,
    surface: Colors.white,
    ink: Color(0xff1a1818),
    cocoa: Color(0xff1a1818),
    title: Color(0xff1a1818),
    muted: Color(0x801a1818),
    warmMuted: Color(0x801a1818),
    warmBorder: Color(0x40ffc20e),
    faint: Color(0x26ffc20e),
    border: Color(0x406a7165),
    tabBorder: Color(0xffe3e9f4),
    primary: Color(0xff6a7165),
    figmaOrange: Color(0xffffc20e),
    primarySoft: Color(0x26ffc20e),
    orange: Color(0xffffc20e),
    heavyOrange: Color(0xff6a7165),
    orangeStroke: Color(0x806a7165),
    orangeSoft: Color(0x266a7165),
    orangeDash: Color(0x806a7165),
    pink: Color(0xffff2d55),
    pinkSoft: Color(0xfffef9c3),
    red: Color(0xffff3b30),
    blue: Color(0xff6a7165),
    disabled: Color(0xffa7a199),
    disabledSoft: Color(0x1f767680),
    labelSecondary: Color(0x993c3c43),
    black8: Color(0x141a1818),
    black10: Color(0x1a1a1818),
    barBorder: Color(0x4d000000),
    yellow: Color(0xffffc20e),
    logoOrange: Color(0xffffc20e),
    logoPurple: Color(0xff6a7165),
    productGold: Color(0xffffc20e),
    productOlive: Color(0xff6a7165),
    productPanel: Color(0x266a7165),
  );

  static const canvas = Colors.white;
  static const warmCanvas = Colors.white;
  static const canvasCutout = Colors.white;
  static const surface = Colors.white;
  static const ink = Color(0xff22221d);
  static const cocoa = Color(0xff2d2a22);
  static const title = Color(0xff2b2b25);
  static const muted = Color(0xff858179);
  static const warmMuted = Color(0xff8c8579);
  static const warmBorder = Color(0xffe7dfd1);
  static Color get faint => palette.faint;
  static Color get border => palette.border;
  static Color get tabBorder => palette.tabBorder;
  static const couponCardBorder = Color(0xffe3e9f4);
  static Color get primary => palette.primary;
  static Color get figmaOrange => palette.figmaOrange;
  static Color get primarySoft => palette.primarySoft;
  static Color get orange => palette.orange;
  static Color get heavyOrange => palette.heavyOrange;
  static Color get orangeStroke => palette.orangeStroke;
  static Color get orangeSoft => palette.orangeSoft;
  static Color get orangeDash => palette.orangeDash;
  static const pink = Color(0xffff2d55);
  static const pinkSoft = Color(0xfff0e5ff);
  static Color get red => palette.red;
  static Color get blue => palette.blue;
  static const disabled = Color(0xffa7a199);
  static const disabledSoft = Color(0x1f767680);
  static const labelSecondary = Color(0x993c3c43);
  static const black8 = Color(0x141a1818);
  static const black10 = Color(0x1a1a1818);
  static const barBorder = Color(0x4d000000);
  static const yellow = Color(0xffffc20e);
  static Color get logoOrange => palette.logoOrange;
  static Color get logoPurple => palette.logoPurple;
  static Color get productGold => palette.productGold;
  static Color get productOlive => palette.productOlive;
  static Color get productPanel => palette.productPanel;
}

class AppSpace {
  static const screen = 16.0;
  static const radius = 12.0;
  static const cardRadius = 12.0;
  static const gap = 8.0;
  static const gapLarge = 12.0;
}

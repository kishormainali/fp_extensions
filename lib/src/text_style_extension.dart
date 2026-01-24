import 'package:flutter/material.dart';

/// Extension methods for [TextStyle] to provide font weight, style, decoration, and spacing utilities
extension TextStyleExtension on TextStyle {
  /// set font weight to light
  TextStyle get light => copyWith(fontWeight: FontWeight.w300);

  /// set font weight to normal
  TextStyle get normal => copyWith(fontWeight: FontWeight.w400);

  /// set font weight to medium
  TextStyle get medium => copyWith(fontWeight: FontWeight.w500);

  /// set font weight to semi bold
  TextStyle get semiBold => copyWith(fontWeight: FontWeight.w600);

  /// set font weight to bold
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);

  /// set font weight to extra bold
  TextStyle get extraBold => copyWith(fontWeight: FontWeight.w800);

  /// set font weight to black
  TextStyle get blackBold => copyWith(fontWeight: FontWeight.w900);

  /// set font style to italic
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);

  /// decorations
  TextStyle decorate({
    TextDecoration decoration = TextDecoration.none,
    Color? decorationColor,
    TextDecorationStyle? decorationStyle,
    double? decorationThickness,
  }) =>
      copyWith(
        decoration: decoration,
        decorationColor: decorationColor,
        decorationStyle: decorationStyle,
        decorationThickness: decorationThickness,
      );

  /// set decoration to underline
  TextStyle get underline => copyWith(decoration: TextDecoration.underline);

  /// set decoration to line through
  TextStyle get lineThrough => copyWith(decoration: TextDecoration.lineThrough);

  /// set decoration to overline
  TextStyle get overline => copyWith(decoration: TextDecoration.overline);

  /// set decoration style to dotted
  TextStyle get underlineDotted => copyWith(
        decoration: TextDecoration.underline,
        decorationStyle: TextDecorationStyle.dotted,
      );

  /// set decoration style to dashed
  TextStyle get underlineDashed => copyWith(
        decoration: TextDecoration.underline,
        decorationStyle: TextDecorationStyle.dashed,
      );

  /// set decoration style to double
  TextStyle get underlineDouble => copyWith(
        decoration: TextDecoration.underline,
        decorationStyle: TextDecorationStyle.double,
      );

  /// set decoration style to wavy
  TextStyle get underlineWavy => copyWith(
        decoration: TextDecoration.underline,
        decorationStyle: TextDecorationStyle.wavy,
      );

  /// set decoration style to line through dotted
  TextStyle get lineThroughDotted => copyWith(
        decoration: TextDecoration.lineThrough,
        decorationStyle: TextDecorationStyle.dotted,
      );

  /// set decoration style to line through dashed
  TextStyle get lineThroughDashed => copyWith(
        decoration: TextDecoration.lineThrough,
        decorationStyle: TextDecorationStyle.dashed,
      );

  /// set decoration style to line through double
  TextStyle get lineThroughDouble => copyWith(
        decoration: TextDecoration.lineThrough,
        decorationStyle: TextDecorationStyle.double,
      );

  /// set decoration style to line through wavy
  TextStyle get lineThroughWavy => copyWith(
        decoration: TextDecoration.lineThrough,
        decorationStyle: TextDecorationStyle.wavy,
      );

  /// set decoration style to overline dotted
  TextStyle get overlineDotted => copyWith(
        decoration: TextDecoration.overline,
        decorationStyle: TextDecorationStyle.dotted,
      );

  /// set decoration style to overline dashed
  TextStyle get overlineDashed => copyWith(
        decoration: TextDecoration.overline,
        decorationStyle: TextDecorationStyle.dashed,
      );

  /// set decoration style to overline double
  TextStyle get overlineDouble => copyWith(
        decoration: TextDecoration.overline,
        decorationStyle: TextDecorationStyle.double,
      );

  /// set decoration style to overline wavy
  TextStyle get overlineWavy => copyWith(
        decoration: TextDecoration.overline,
        decorationStyle: TextDecorationStyle.wavy,
      );

  /// set line height
  TextStyle lineHeight(double height) => copyWith(height: height);

  /// set letter spacing
  TextStyle spacing(double letterSpacing) => copyWith(
        letterSpacing: letterSpacing,
      );
}

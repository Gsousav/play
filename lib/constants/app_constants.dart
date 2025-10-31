import 'package:flutter/material.dart';

/// App-wide design constants for spacing, typography, and styling
class AppConstants {
  AppConstants._(); // Private constructor to prevent instantiation

  // ==================== Spacing ====================
  /// Base spacing unit (8px)
  static const double spacingUnit = 8.0;

  /// Extra small spacing (4px)
  static const double spacingXS = 4.0;

  /// Small spacing (8px)
  static const double spacingS = 8.0;

  /// Medium spacing (12px)
  static const double spacingM = 12.0;

  /// Large spacing (16px)
  static const double spacingL = 16.0;

  /// Extra large spacing (20px)
  static const double spacingXL = 20.0;

  /// Extra extra large spacing (24px)
  static const double spacingXXL = 24.0;

  /// Card padding
  static const double cardPadding = 20.0;

  /// Screen padding
  static const double screenPadding = 16.0;

  /// Card margin bottom
  static const double cardMarginBottom = 20.0;

  /// Section spacing
  static const double sectionSpacing = 20.0;

  /// Button spacing
  static const double buttonSpacing = 12.0;

  /// Icon spacing
  static const double iconSpacing = 12.0;

  /// Small icon spacing
  static const double iconSpacingSmall = 6.0;

  // ==================== Typography ====================
  /// Extra small font size (11px)
  static const double fontSizeXS = 11.0;

  /// Small font size (12px)
  static const double fontSizeS = 12.0;

  /// Medium font size (14px)
  static const double fontSizeM = 14.0;

  /// Large font size (16px)
  static const double fontSizeL = 16.0;

  /// Extra large font size (20px)
  static const double fontSizeXL = 20.0;

  /// Extra extra large font size (24px)
  static const double fontSizeXXL = 24.0;

  /// Header title font size
  static const double headerTitleSize = 20.0;

  /// Header subtitle font size
  static const double headerSubtitleSize = 14.0;

  /// Label font size
  static const double labelSize = 11.0;

  /// Body font size
  static const double bodySize = 14.0;

  /// Button font size
  static const double buttonFontSize = 12.0;

  /// Address/info font size
  static const double infoSize = 12.0;

  // ==================== Letter Spacing ====================
  /// Normal letter spacing
  static const double letterSpacingNormal = 0.3;

  /// Medium letter spacing
  static const double letterSpacingMedium = 0.5;

  /// Wide letter spacing
  static const double letterSpacingWide = 1.2;

  // ==================== Border Radius ====================
  /// Small border radius (8px)
  static const double borderRadiusS = 8.0;

  /// Medium border radius (12px)
  static const double borderRadiusM = 12.0;

  /// Large border radius (16px)
  static const double borderRadiusL = 16.0;

  /// Card border radius
  static const double cardBorderRadius = 16.0;

  /// Button border radius
  static const double buttonBorderRadius = 8.0;

  // ==================== Icon Sizes ====================
  /// Small icon size (14px)
  static const double iconSizeS = 14.0;

  /// Medium icon size (16px)
  static const double iconSizeM = 16.0;

  /// Large icon size (18px)
  static const double iconSizeL = 18.0;

  /// Extra large icon size (32px)
  static const double iconSizeXL = 32.0;

  /// Header icon size
  static const double headerIconSize = 32.0;

  /// Map button icon size
  static const double mapButtonIconSize = 18.0;

  /// Calendar icon size
  static const double calendarIconSize = 18.0;

  /// Clock icon size
  static const double clockIconSize = 14.0;

  /// Location icon size
  static const double locationIconSize = 16.0;

  /// Arrow icon size
  static const double arrowIconSize = 32.0;

  // ==================== Elevation & Shadows ====================
  /// Card shadow blur radius
  static const double shadowBlurRadius = 10.0;

  /// Card shadow offset
  static const Offset shadowOffset = Offset(0, 4);

  /// Card shadow opacity
  static const double shadowOpacity = 0.1;

  // ==================== Opacity ====================
  /// Subtitle opacity
  static const double subtitleOpacity = 0.9;

  /// Background opacity
  static const double backgroundOpacity = 0.1;

  /// Border opacity
  static const double borderOpacity = 0.3;

  /// Gradient end opacity
  static const double gradientEndOpacity = 0.8;

  // ==================== Colors (Grey Scale) ====================
  /// Light grey color index
  static const int greyLight = 50;

  /// Medium grey color index
  static const int greyMedium = 600;

  /// Dark grey color index
  static const int greyDark = 700;

  // ==================== Dashed Line ====================
  /// Dash width for separator lines
  static const double dashWidth = 8.0;

  /// Dash space for separator lines
  static const double dashSpace = 4.0;

  /// Dash line stroke width
  static const double dashStrokeWidth = 1.5;

  // ==================== Button Sizing ====================
  /// Button padding vertical
  static const double buttonPaddingVertical = 12.0;

  /// Button padding horizontal
  static const double buttonPaddingHorizontal = 16.0;

  /// Button border width
  static const double buttonBorderWidth = 1.0;

  // ==================== Edge Insets ====================
  /// Standard card padding
  static const EdgeInsets cardPaddingAll = EdgeInsets.all(cardPadding);

  /// Standard screen padding
  static const EdgeInsets screenPaddingAll = EdgeInsets.all(screenPadding);

  /// Button padding
  static const EdgeInsets buttonPadding = EdgeInsets.symmetric(
    vertical: buttonPaddingVertical,
    horizontal: buttonPaddingHorizontal,
  );

  /// Arrow padding
  static const EdgeInsets arrowPadding = EdgeInsets.symmetric(
    horizontal: spacingM,
  );
}

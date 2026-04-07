// App-wide constants for the Builder App.
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ---------------------------------------------------------------------------
// Owner configuration
// ---------------------------------------------------------------------------
// IMPORTANT: Replace the placeholder below with the actual Firebase UID of
// the pre-created Owner account before releasing the app.
const String kOwnerUID = 'X7UjcFVXxLdfakc467oMDIxKmvM2';
const String kManagerUID = 'kMCReLyAE8fEqIrG1MUq3S6gnlu1';

// ---------------------------------------------------------------------------
// Firestore collection / field names
// ---------------------------------------------------------------------------
const String kUsersCollection = 'users';

const String kRoleOwner = 'owner';
const String kRoleSiteEngineer = 'site_engineer';
const String kRolePurchaseTeam = 'purchase_team';
const String kRoleManager = 'manager';

// ---------------------------------------------------------------------------
// Color palette
// ---------------------------------------------------------------------------
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF2F3E46);
  static const Color primaryLight = Color(0xFF52616A);
  static const Color primaryDark = Color(0xFF243239);
  static const Color primaryTint = Color(0xFFE8EEF1);
  static const Color accent = primary;
  static const Color accentLight = primaryLight;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF1F3F5);
  static const Color card = Color(0xFFFFFFFF);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSurface = Color(0xFF1A2530);
  static const Color onSurfaceSecondary = Color(0xFF2E3D47);
  static const Color onSurfaceMuted = Color(0xFF7A8C95);
  static const Color hint = Color(0xFFA8B5B9);
  static const Color success = Color(0xFF2F7A4D);
  static const Color successSurface = Color(0xFFE6F4EC);
  static const Color warning = Color(0xFFB07D2E);
  static const Color warningSurface = Color(0xFFFBF3E3);
  static const Color info = Color(0xFF4A7C8E);
  static const Color infoSurface = Color(0xFFE8F2F5);
  static const Color error = Color(0xFFD94F4F);
  static const Color errorSurface = Color(0xFFFBECEC);
  static const Color divider = Color(0xFFE8ECEE);
}

// ---------------------------------------------------------------------------
// Text styles
// ---------------------------------------------------------------------------
class AppTextStyles {
  AppTextStyles._();

  static final TextStyle h1 = GoogleFonts.sora(
    fontSize: 26,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
    height: 1.15,
  );

  static final TextStyle h2 = GoogleFonts.sora(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
    height: 1.2,
  );

  static final TextStyle h3 = GoogleFonts.sora(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
    height: 1.2,
  );

  static final TextStyle h4 = GoogleFonts.sora(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.onSurface,
    height: 1.25,
  );

  static final TextStyle bodyLg = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurface,
    height: 1.45,
  );

  static final TextStyle body = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.onSurface,
    height: 1.45,
  );

  static final TextStyle caption = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.hint,
    height: 1.35,
  );

  static final TextStyle label = GoogleFonts.dmSans(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.onSurfaceSecondary,
    height: 1.25,
  );

  static final TextStyle button = GoogleFonts.dmSans(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: Colors.white,
    height: 1.1,
  );

  static final TextStyle appBarTitle = GoogleFonts.sora(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.onPrimary,
    height: 1.15,
  );
}

class AppTone {
  final Color foreground;
  final Color background;

  const AppTone({
    required this.foreground,
    required this.background,
  });

  Color border([double alpha = 0.18]) => foreground.withValues(alpha: alpha);
}

class AppTones {
  AppTones._();

  static const AppTone primary = AppTone(
    foreground: AppColors.primary,
    background: AppColors.primaryTint,
  );
  static const AppTone success = AppTone(
    foreground: AppColors.success,
    background: AppColors.successSurface,
  );
  static const AppTone warning = AppTone(
    foreground: AppColors.warning,
    background: AppColors.warningSurface,
  );
  static const AppTone info = AppTone(
    foreground: AppColors.info,
    background: AppColors.infoSurface,
  );
  static const AppTone danger = AppTone(
    foreground: AppColors.error,
    background: AppColors.errorSurface,
  );
}

AppTone requestStatusTone(String status) {
  switch (status) {
    case 'approved':
      return AppTones.success;
    case 'rejected':
      return AppTones.danger;
    case 'pending_approval':
      return AppTones.warning;
    case 'pending_quotation':
      return AppTones.info;
    default:
      return AppTones.primary;
  }
}

AppTone roleTone(String role) {
  switch (role) {
    case kRoleOwner:
      return AppTones.warning;
    case kRoleManager:
      return AppTones.primary;
    case kRolePurchaseTeam:
      return AppTones.success;
    case kRoleSiteEngineer:
      return AppTones.info;
    default:
      return AppTones.primary;
  }
}

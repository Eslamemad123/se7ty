import 'package:flutter/material.dart';
import 'package:se7ty/core/constants/fonts.dart';
import 'package:se7ty/core/utils/colors.dart';
import 'package:se7ty/core/utils/fonts.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    //scaffold theme
    scaffoldBackgroundColor: AppColors.whiteColor,

    appBarTheme: AppBarTheme(
      centerTitle: true,
      titleTextStyle: TextStyles.headline,
      backgroundColor: AppColors.whiteColor,
      foregroundColor: AppColors.primaryBlueColor,
      surfaceTintColor: Colors.transparent,
    ),

    //snackbar theme
    snackBarTheme: SnackBarThemeData(
      showCloseIcon: true,
      behavior: SnackBarBehavior.floating,
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      backgroundColor: AppColors.primaryBlueColor,
    ),

    //font theme
    fontFamily: AppFonts.fontFamily,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primaryBlueColor,
      onSurface: AppColors.blackColor,
    ),

    //datepicker theme
    datePickerTheme: DatePickerThemeData(
      headerForegroundColor: AppColors.primaryBlueColor,
      backgroundColor: AppColors.whiteColor,
      subHeaderForegroundColor: AppColors.blackColor,
    ),

    //timepicker theme
    timePickerTheme: TimePickerThemeData(
      dayPeriodColor: AppColors.greyColor,
      dayPeriodTextColor: AppColors.primaryBlueColor,
      hourMinuteTextColor: AppColors.whiteColor,
      hourMinuteColor: AppColors.blackColor,
      dialBackgroundColor: AppColors.primaryBlueColor,
      backgroundColor: AppColors.whiteColor,
    ),

    //buttomNavigation bar decoration
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: AppColors.whiteColor,
      showUnselectedLabels: true,
      showSelectedLabels: false,
      selectedItemColor: AppColors.primaryBlueColor,
    ),

    //text buttom theme
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        backgroundColor: AppColors.primaryBlueColor,
        padding: EdgeInsets.all(5),
        foregroundColor: AppColors.whiteColor,
      ),
    ),
    //input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(
          color: AppColors.slateGrayColor.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColors.primaryBlueColor, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: Colors.red, width: 1),
      ),
    ),
  );
}

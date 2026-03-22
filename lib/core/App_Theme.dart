
import 'package:flutter/material.dart';

import 'AppColor.dart';
import 'App_Text_Style.dart';

class AppTheme {
  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    iconButtonTheme:IconButtonThemeData(
      style: IconButton.styleFrom(
        padding: EdgeInsets.zero,
        foregroundColor:  AppColor.primaryLigth,
        backgroundColor: AppColor.white,
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            width: 2,
            color: AppColor.StrokeLight
          )
        )
      )
    ) ,

    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 50),
            shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(16)
                , side: BorderSide(
                color: AppColor.StrokeLight
            )
            ),
            backgroundColor:  AppColor.primaryLigth
            ,foregroundColor: AppColor.white,
            textStyle: AppTextStyle.LabelMedium.copyWith(
                color: AppColor.white
            )
        )
    ),
    inputDecorationTheme: InputDecorationThemeData(
      fillColor: AppColor.white,
      filled: true,
      prefixIconColor: AppColor.DisableLight,
        suffixIconColor: AppColor.DisableLight,
      labelStyle: AppTextStyle.labelSmall.copyWith(
          color: AppColor.SecandaryLight
      ),
      focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color: AppColor.errorLight
          )
      ),
      focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color: AppColor.primaryLigth
          )
      ),
      errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
              color: AppColor.errorLight
          )
      ),
      enabledBorder:OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: AppColor.StrokeLight
        )
      )
    ),
    colorScheme: const ColorScheme.light(
      outline: AppColor.StrokeLight ,
      primary: AppColor.primaryLigth,
      onPrimary: AppColor.white,
      secondary: AppColor.SecandaryLight,
      onSecondary: AppColor.white,
      surface: AppColor.inputLight,
      onSurface: AppColor.DisableLight,
      error: AppColor.errorLight,
      onError: AppColor.white,
      background: AppColor.backgroundLight,
    ),
    cardTheme: CardThemeData(
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15,),
              side: BorderSide(width:1,
              color:AppColor.StrokeLight )
      ),

    ),
    textButtonTheme:TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColor.primaryLigth,
        textStyle:AppTextStyle.labelSmall.copyWith(
          decoration: TextDecoration.underline
        )
      )
    ) ,
    cardColor: AppColor.backgroundLight,
    scaffoldBackgroundColor: AppColor.backgroundLight,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.backgroundLight,
      elevation: 0,
      centerTitle: true,
    ),
    textTheme: TextTheme(
      headlineLarge: AppTextStyle.headlineLarge.copyWith(
        color: AppColor.MainTextLight,
      ),
      labelMedium:AppTextStyle.LabrlMedium.copyWith(
        color: AppColor.primaryLigth
      ) ,
      labelSmall:AppTextStyle.labelSmall.copyWith(
          color: AppColor.SecandaryLight
      ),
      headlineMedium: AppTextStyle.headlineMedium.copyWith(
        color: AppColor.MainTextLight,
      ),
      headlineSmall: AppTextStyle.headlineSmall.copyWith(
        color: AppColor.MainTextLight,
      ),
      titleLarge: AppTextStyle.titleLarge.copyWith(
        color: AppColor.MainTextLight,
      ),
      titleMedium: AppTextStyle.titleMedium.copyWith(
        color: AppColor.MainTextLight,
      ),
      titleSmall: AppTextStyle.titleSmall.copyWith(
        color: AppColor.MainTextLight,
      ),
      bodyLarge: AppTextStyle.bodyLarge.copyWith(
        color: AppColor.MainTextLight,
      ),
      bodyMedium: AppTextStyle.bodyMedium.copyWith(
        color: AppColor.SecandaryLight,
      ),
      bodySmall: AppTextStyle.bodySmall.copyWith(
        color: AppColor.MainTextLight,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColor.primaryLigth,
      foregroundColor: AppColor.white,
      shape: CircleBorder(),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: AppColor.white,
      unselectedLabelColor: AppColor.primaryLigth,
      unselectedLabelStyle: TextStyle(fontSize: 16,
          fontWeight: FontWeight.normal,
      ) ,
      labelStyle: TextStyle(fontSize: 16,
      fontWeight: FontWeight.bold,

      ),
      indicator: BoxDecoration(
        color:AppColor.primaryLigth,
        borderRadius:BorderRadius.circular(15.0),
      )
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColor.white,
      elevation: 0,
      indicatorColor: Colors.transparent,
      labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: AppColor.primaryDark,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          );
        }
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const IconThemeData(color: AppColor.primaryLigth, size: 28);
        }
        return const IconThemeData(color: AppColor.black, size: 28);
      }),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    iconButtonTheme:IconButtonThemeData(
        style: IconButton.styleFrom(
            padding: EdgeInsets.zero,
            foregroundColor:  AppColor.white,
            backgroundColor: AppColor.inputDark,
            alignment: Alignment.center,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
                side: BorderSide(
                    width: 2,
                    color: AppColor.StrokeDark
                )
            )
        )
    ) ,
    elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
            minimumSize: Size(double.infinity, 50),
            shape: RoundedSuperellipseBorder(
                borderRadius: BorderRadius.circular(16)
          , side: BorderSide(
              color: AppColor.StrokeDark
            )
            ),
            backgroundColor: AppColor.primaryDark
        ,foregroundColor: AppColor.white,
            textStyle: AppTextStyle.LabelMedium.copyWith(
                color: AppColor.white
            )
        )
    ),

    inputDecorationTheme: InputDecorationThemeData(

        labelStyle: AppTextStyle.labelSmall.copyWith(
            color: AppColor.SecandaryDark
        ),
        fillColor: AppColor.inputDark,
        filled: true,
        suffixIconColor: AppColor.DisableDark,
        prefixIconColor: AppColor.DisableDark,
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
                color: AppColor.errorDark
            )),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
                color: AppColor.primaryDark
            )
        ),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
                color: AppColor.errorDark
            )
        ),
        enabledBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide(
                color: AppColor.StrokeDark
            )
        )
    ),
    // colorSchemeSeed: ,
    colorScheme: const ColorScheme.dark(
      outline: AppColor.StrokeDark ,
      primary: AppColor.primaryDark,
      onPrimary: AppColor.white,
      secondary: AppColor.SecandaryDark,
      onSecondary: AppColor.white,
      surface: AppColor.inputDark,
      onSurface: AppColor.MainTextDark,
      error: AppColor.errorDark,
      onError: AppColor.white,
      background: AppColor.backgroundDark,
    ),

    cardTheme: CardThemeData(
      clipBehavior: Clip.antiAlias,

      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15,),
          side: BorderSide(width:1,
              color:AppColor.StrokeDark
          ),

      ),

    ),
    textButtonTheme:TextButtonThemeData(
        style: TextButton.styleFrom(
            foregroundColor: AppColor.primaryDark,
            textStyle:AppTextStyle.labelSmall.copyWith(
                decoration: TextDecoration.underline
            )
        )
    ) ,
    cardColor: AppColor.backgroundDark,
    scaffoldBackgroundColor: AppColor.backgroundDark,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColor.backgroundDark,
      elevation: 0,
      centerTitle: true,
    ),
    textTheme: TextTheme(
      headlineLarge: AppTextStyle.headlineLarge.copyWith(
        color: AppColor.MainTextDark,
      ),
      labelMedium:AppTextStyle.LabrlMedium.copyWith(
          color: AppColor.white
      ) ,
      headlineMedium: AppTextStyle.headlineMedium.copyWith(
        color: AppColor.MainTextDark,
      ),
      labelSmall:AppTextStyle.labelSmall.copyWith(
          color: AppColor.SecandaryDark
      ),
      headlineSmall: AppTextStyle.headlineSmall.copyWith(
        color: AppColor.MainTextDark,
      ),
      titleLarge: AppTextStyle.titleLarge.copyWith(
        color: AppColor.MainTextDark,
      ),
      titleMedium: AppTextStyle.titleMedium.copyWith(
        color: AppColor.MainTextDark,
      ),
      titleSmall: AppTextStyle.titleSmall.copyWith(
        color: AppColor.MainTextDark,
      ),
      bodyLarge: AppTextStyle.bodyLarge.copyWith(
        color: AppColor.inputDark,
      ),
      bodyMedium: AppTextStyle.bodyMedium.copyWith(
        color: AppColor.SecandaryDark,
      ),
      bodySmall: AppTextStyle.bodySmall.copyWith(
        color: AppColor.MainTextDark,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: AppColor.primaryDark,
      foregroundColor: AppColor.white,
      shape: CircleBorder(),
    ),
    tabBarTheme: TabBarThemeData(
        labelColor: AppColor.white,
        unselectedLabelColor: AppColor.primaryDark,
        unselectedLabelStyle: TextStyle(fontSize: 16,
            fontWeight: FontWeight.normal
            // color: AppColor.backgroundDark
             ) ,
        labelStyle: TextStyle(fontSize: 16,
            fontWeight: FontWeight.bold),
        indicator: BoxDecoration(
          color: AppColor.primaryDark,
          borderRadius:BorderRadius.circular(15.0),
        )
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColor.backgroundDark,
      elevation: 0,
      indicatorColor: AppColor.transperentColor,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return const TextStyle(
            color: AppColor.primaryDark,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          );
        }
        return const TextStyle(
          color: AppColor.primaryDark,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        );
      }),
    ),
  );
}

import 'dart:io';

import 'package:directive_sun/application/bloc/theme/theme_bloc.dart';
import 'package:directive_sun/presentation/screen/home_Screen/HomScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:directive_sun/application/bloc_blinding/bloc_blinding.dart';
import 'package:directive_sun/core/theme/theme_model/theme_model.dart';
import 'package:permission_handler/permission_handler.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // final prefs = await SharedPreferences.getInstance();
  // final themeModeString = prefs.getString('themeMode') ?? 'system';
  //
  // ThemeMode themeMode;
  // switch (themeModeString) {
  //   case 'light':
  //     themeMode = ThemeMode.light;
  //     break;
  //   case 'dark':
  //     themeMode = ThemeMode.dark;
  //     break;
  //   default:
  //     themeMode = ThemeMode.system;
  // }

  // await requestLocationPermission(); // Call the function

  // ThemeData themeData;
  // if (themeMode == ThemeMode.light) {
  //   themeData = AppTheme.themes[0];
  // } else if (themeMode == ThemeMode.dark) {
  //   themeData = AppTheme.themes[1];
  // } else {
  //   themeData = AppTheme.themes[0]; // Or adapt based on system brightness if you want.
  // }

  runApp(const MyApp());
}

Future<void> requestLocationPermission() async {
  PermissionStatus status = await Permission.location.request();

  if (status.isGranted) {
    print("Location permission granted");
  } else if (status.isDenied) {
    print("Location permission denied");
  } else if (status.isPermanentlyDenied) {
    // Open app settings
    openAppSettings();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return SafeArea(
          bottom: Platform.isIOS ? false : true,
          top: false,
          left: false,
          right: false,
          child: MultiBlocProvider(
            providers: BlocBindings.initializer,
            child: BlocSelector<ThemeBloc, ThemeState, ThemeState>(
              selector: (state) => state,
              builder: (context, state) {
                return GetMaterialApp(
                  title: 'DirectiveSun',
                  debugShowCheckedModeBanner: false,
                  theme: AppTheme.themes[0],
                  darkTheme: AppTheme.themes[1],
                  themeMode: state.themeMode,
                  // home: const ChannelListScreen(),
                  home: const HomePage(),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

import 'package:directive_sun/application/bloc/theme/theme_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocBindings {
  static List<BlocProvider> initializer = [
    BlocProvider<ThemeBloc>(create: (context) => ThemeBloc()..add(LoadTheme())),
  ];
}

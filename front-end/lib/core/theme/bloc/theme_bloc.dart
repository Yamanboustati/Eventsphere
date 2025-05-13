import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../config/storage.dart';
import '../theme.dart';
import 'theme_event.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeData> {
  ThemeBloc() : super(AppTheme.lightTheme) {
    on<InitTheme>((event, emit) {
      bool isDark = getIt.get<SharedPreferences>().getBool('is_dark') ?? false;
      emit(isDark ? AppTheme.darkTheme : AppTheme.lightTheme);
    });
    on<ChangeTheme>((event, emit) {
      bool isDark = state == AppTheme.darkTheme;
      emit(isDark ? AppTheme.lightTheme : AppTheme.darkTheme);
      getIt.get<SharedPreferences>().setBool('is_dark', !isDark);
    });
  }
}

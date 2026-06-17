import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  static const _boxName = 'settings';
  static const _localeKey = 'locale';

  SettingsCubit() : super(SettingsState.initial()) {
    _load();
  }

  void _load() {
    final box = Hive.box<String>(_boxName);
    final lang = box.get(_localeKey, defaultValue: 'en')!;
    emit(SettingsState(locale: Locale(lang)));
  }

  void setLocale(Locale locale) {
    Hive.box<String>(_boxName).put(_localeKey, locale.languageCode);
    emit(state.copyWith(locale: locale));
  }
}

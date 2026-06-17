import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SettingsState extends Equatable {
  final Locale locale;

  const SettingsState({required this.locale});

  factory SettingsState.initial() => const SettingsState(locale: Locale('en'));

  SettingsState copyWith({Locale? locale}) =>
      SettingsState(locale: locale ?? this.locale);

  @override
  List<Object> get props => [locale];
}

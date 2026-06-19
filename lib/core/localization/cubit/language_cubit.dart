import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'language_state.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit() : super(const Locale('en', 'US'));
  void changeLanguage(Locale locale) {
    if (state.languageCode == 'en') {
      emit(const Locale('ar', 'SA'));
    } else {
      emit(const Locale('en', 'US'));
    }
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../storage/local_storage.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(_loadLocale());

  static Locale _loadLocale() {
    final box = LocalStorage.settingsBox;
    final code = box.get('language_code', defaultValue: 'en') as String;
    return Locale(code);
  }

  void changeLanguage(String languageCode) {
    LocalStorage.settingsBox.put('language_code', languageCode);
    emit(Locale(languageCode));
  }
}

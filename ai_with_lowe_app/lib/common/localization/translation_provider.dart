import 'package:ai_with_love_app/common/localization/localizations.dart';
import 'package:ai_with_love_app/common/localization/translation_variables.dart';
import 'package:ai_with_love_app/router/router.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';

typedef ContextFun = BuildContext Function();

@lazySingleton
class TranslationProvider {
  final ContextFun _contextFun;

  TranslationProvider(VitalsRouter router) : _contextFun = (() => router.currentContext);

  String translate(
    String key, {
    LocalizationNamespace namespace = LocalizationNamespace.common,
    int? count,
    LocalizationGender? gender,
    TranslationVariables? variables,
  }) =>
      _contextFun().translate(
        key,
        namespace: namespace,
        count: count,
        gender: gender,
        variables: variables,
      );
}

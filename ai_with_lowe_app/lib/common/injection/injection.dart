import 'package:ai_with_love_app/common/injection/injection.config.dart';
import 'package:injectable/injectable.dart';
import 'package:vitals_arch/vitals_arch.dart';
import 'package:vitals_core/vitals_core.dart' as core;

@injectableInit
void configureInjection({String? environment}) {
  core.configureInjection(getIt, environment: environment);
  getIt.init(environment: environment);
}

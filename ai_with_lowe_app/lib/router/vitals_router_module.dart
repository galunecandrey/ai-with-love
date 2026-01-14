import 'package:ai_with_love_app/router/vitals_router.dart';
import 'package:injectable/injectable.dart';

@module
abstract class VisRouterModule {
  @lazySingleton
  VitalsRouter get router => VitalsRouter();
}

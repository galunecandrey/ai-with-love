// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:ai_with_love_app/common/injection/di_module.dart' as _i57;
import 'package:ai_with_love_app/common/localization/localization_data_source.dart'
    as _i719;
import 'package:ai_with_love_app/common/localization/translation_provider.dart'
    as _i876;
import 'package:ai_with_love_app/common/utils/vitals_system_tray_manager.dart'
    as _i870;
import 'package:ai_with_love_app/features/chat/vm/chat_room_viewmodel.dart'
    as _i875;
import 'package:ai_with_love_app/features/home/vm/home_viewmodel.dart' as _i641;
import 'package:ai_with_love_app/features/init/initializer.dart' as _i250;
import 'package:ai_with_love_app/router/router.dart' as _i339;
import 'package:ai_with_love_app/router/vitals_router.dart' as _i402;
import 'package:ai_with_love_app/router/vitals_router_module.dart' as _i592;
import 'package:get_it/get_it.dart' as _i174;
import 'package:i18next/i18next.dart' as _i391;
import 'package:injectable/injectable.dart' as _i526;
import 'package:vitals_arch/vitals_arch.dart' as _i878;
import 'package:vitals_core/vitals_core.dart' as _i479;
import 'package:vitals_utils/vitals_utils.dart' as _i865;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final dIModule = _$DIModule();
    final visRouterModule = _$VisRouterModule();
    gh.factory<_i641.HomeViewModel>(() => _i641.HomeViewModel());
    gh.lazySingleton<_i878.GetIt>(() => dIModule.di);
    gh.lazySingleton<_i402.VitalsRouter>(() => visRouterModule.router);
    gh.lazySingleton<_i876.TranslationProvider>(
        () => _i876.TranslationProvider(gh<_i339.VitalsRouter>()));
    gh.lazySingleton<_i870.VitalsSystemTrayManager>(
        () => _i870.VitalsSystemTrayManager(gh<_i479.PlatformProvider>()));
    gh.lazySingleton<_i391.LocalizationDataSource>(
        () => _i719.VisLocalizationDataSource());
    gh.lazySingleton<_i250.Initializer>(() => _i250.Initializer(
          gh<_i878.GetIt>(),
          gh<_i865.OperationService>(),
        ));
    gh.factoryParam<_i875.ChatRoomViewModel, _i479.AISession?,
        _i479.AIAgentTypes?>((
      options,
      type,
    ) =>
        _i875.ChatRoomViewModel(
          gh<_i479.AIAgentProvider>(),
          options,
          type,
        ));
    return this;
  }
}

class _$DIModule extends _i57.DIModule {}

class _$VisRouterModule extends _i592.VisRouterModule {}

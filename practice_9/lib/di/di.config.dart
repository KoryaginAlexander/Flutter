// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pr9_app/data/archiver_database.dart' as _i32;
import 'package:pr9_app/data/archivers_repository.dart' as _i1043;
import 'package:pr9_app/pages/home/bloc/home_bloc.dart' as _i214;
import 'package:pr9_app/theme/theme_cubit.dart' as _i679;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i679.ThemeCubit>(() => _i679.ThemeCubit());
    gh.lazySingleton<_i32.AppDatabase>(() => _i32.AppDatabase());
    gh.lazySingleton<_i1043.ArchiversRepository>(
      () => _i1043.ArchiversRepository(gh<_i32.AppDatabase>()),
    );
    gh.factory<_i214.HomeBloc>(
      () => _i214.HomeBloc(gh<_i1043.ArchiversRepository>()),
    );
    return this;
  }
}

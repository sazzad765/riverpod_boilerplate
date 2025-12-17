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

import 'data/api/api_client.dart' as _i625;
import 'data/api/dio_client.dart' as _i368;
import 'data/repo_impl/auth_repo_impl.dart' as _i955;
import 'domain/repository/auth_repository.dart' as _i914;
import 'domain/share_pref/shared_pref.dart' as _i393;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i914.AuthRepository>(
      () => _i955.AuthRepoImpl(
        sharePref: gh<_i393.SharePref>(),
        client: gh<_i625.ApiClient>(),
      ),
    );
    gh.lazySingleton<_i368.DioClient>(
      () => _i368.DioClient(sharePerf: gh<_i393.SharePref>()),
    );
    return this;
  }
}

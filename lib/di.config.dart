// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:book_toscrape_flutter/core/di/app_module.dart' as _i850;
import 'package:book_toscrape_flutter/data/datasources/image_remote_data_source.dart'
    as _i128;
import 'package:book_toscrape_flutter/data/repositories/image_repository_impl.dart'
    as _i384;
import 'package:book_toscrape_flutter/domain/repositories/image_repository.dart'
    as _i740;
import 'package:book_toscrape_flutter/domain/usecases/parse_images_from_page_use_case.dart'
    as _i48;
import 'package:book_toscrape_flutter/presentation/state/image_parser_bloc.dart'
    as _i533;
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    gh.lazySingleton<_i361.Dio>(() => appModule.dio);
    gh.lazySingleton<_i128.ImageRemoteDataSource>(
      () => _i128.ImageRemoteDataSourceImpl(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i740.ImageRepository>(
      () => _i384.ImageRepositoryImpl(gh<_i128.ImageRemoteDataSource>()),
    );
    gh.factory<_i48.ParseImagesFromPage>(
      () => _i48.ParseImagesFromPage(gh<_i740.ImageRepository>()),
    );
    gh.factory<_i533.ImageParserBloc>(
      () => _i533.ImageParserBloc(gh<_i48.ParseImagesFromPage>()),
    );
    return this;
  }
}

class _$AppModule extends _i850.AppModule {}

import 'package:flutter_secure_storage/flutter_secure_storage.dart' as fss;
import 'package:peertube/shared/storage/secure_storage_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'storage_providers.g.dart';

@Riverpod(keepAlive: true)
fss.FlutterSecureStorage flutterSecureStorage(Ref ref) =>
    fss.FlutterSecureStorage();

@Riverpod(keepAlive: true)
SecureStorageService secureStorageService(Ref ref) =>
    FlutterSecureStorageService(ref.watch(flutterSecureStorageProvider));

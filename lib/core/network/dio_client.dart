import 'package:dio/dio.dart';
import '../logger/talker_setup.dart';

class DioClient {
  static Dio? _instance;
  static const Duration _timeout = Duration(seconds: 10);

  static Dio get instance {
    _instance ??= Dio(
      BaseOptions(
        connectTimeout: _timeout,
        receiveTimeout: _timeout,
        sendTimeout: _timeout,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    )..interceptors.add(TalkerSetup.dioLogger);

    return _instance!;
  }
}

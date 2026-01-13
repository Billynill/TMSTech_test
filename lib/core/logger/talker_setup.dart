import 'package:talker/talker.dart';
import 'package:talker_dio_logger/talker_dio_logger.dart';

class TalkerSetup {
  static Talker? _instance;

  static Talker get instance {
    _instance ??= Talker(
      settings: TalkerSettings(enabled: true, useConsoleLogs: true),
    );
    return _instance!;
  }

  static TalkerDioLogger get dioLogger => TalkerDioLogger(
    talker: instance,
    settings: TalkerDioLoggerSettings(
      printRequestHeaders: true,
      printRequestData: true,
      printResponseHeaders: true,
      printResponseData: true,
      printResponseMessage: true,
    ),
  );
}

import 'package:get_it/get_it.dart';
import '../data/isar_chat_repository.dart';
import '../domain/repository/i_chat_repository.dart';
import '../data/script_repository.dart';
import '../services/notification_service.dart';
import '../services/audio_service.dart';
import '../logic/narrative_engine.dart';
import '../logic/expression_evaluator.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<IChatRepository>(IsarChatRepository());
  getIt.registerSingleton<ScriptRepository>(ScriptRepository());
  getIt.registerLazySingleton<ExpressionEvaluator>(() => ExpressionEvaluator());
  getIt.registerLazySingleton<NotificationService>(() => NotificationService());
  getIt.registerLazySingleton<AudioService>(() => AudioService());
  getIt.registerLazySingleton<NarrativeEngine>(
    () => NarrativeEngine(
      getIt<IChatRepository>(),
      getIt<ScriptRepository>(),
      getIt<ExpressionEvaluator>(),
      getIt<NotificationService>(),
      getIt<AudioService>(),
    ),
  );
}

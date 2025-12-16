import 'package:get_it/get_it.dart';
import '../data/isar_chat_repository.dart';
import '../data/script_repository.dart';
import '../domain/repository/i_chat_repository.dart';
import '../logic/narrative_engine.dart';
import '../logic/expression_evaluator.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<IChatRepository>(() => IsarChatRepository());
  getIt.registerLazySingleton<ScriptRepository>(() => ScriptRepository());
  getIt.registerLazySingleton<ExpressionEvaluator>(() => ExpressionEvaluator());
  getIt.registerLazySingleton<NarrativeEngine>(
    () => NarrativeEngine(getIt(), getIt(), getIt()),
  );
}

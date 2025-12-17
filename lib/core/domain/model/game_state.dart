import 'package:isar/isar.dart';

part 'game_state.g.dart';

@collection
class GameState {
  Id id = Isar.autoIncrement; // We usually only have one row, ID 1

  late String currentScriptNodeId;

  late DateTime lastActiveTime;

  // Storing variables as a JSON string because Isar doesn't support Map<String, dynamic> natively well
  // without defining a separate embedded object for every structure.
  // For a narrative engine, flexibility is key.
  String variablesJson = '{}';

  // Flags for unlocked content
  List<String> unlockedMomentIds = [];

  // Inventory or other lists
  List<String> inventoryIds = [];

  // Slice 4: Time & Immersion
  DateTime? waitResumeTime;

  // Slice 6: Visual Polish
  bool isTyping = false;
}

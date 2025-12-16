import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/domain/model/message.dart';
import '../../../../core/domain/model/script_node.dart';
import '../../../../core/domain/model/game_state.dart';
import '../../../../core/domain/repository/i_chat_repository.dart';
import '../../../../core/logic/narrative_engine.dart';
import 'chat_state.dart';

class ChatCubit extends Cubit<ChatState> {
  final IChatRepository _repository;
  final NarrativeEngine _engine;
  StreamSubscription? _messageSubscription;

  ChatCubit(this._repository, this._engine) : super(ChatInitial()) {
    _subscribeToMessages();
    _engine.initialize(); // Start game logic
  }

  Future<void> makeChoice(int index) async {
    await _engine.makeChoice(index);
  }

  Future<void> resetGame() async {
    await _engine.resetGame();
    // Re-subscribe or refresh state if needed, but repository stream should handle it
  }

  void _subscribeToMessages() {
    // Combine messages stream with game state stream (for current node)
    // RxDart combineLatest2 would be cleaner, but using creating a manual combiner for now

    _messageSubscription = _repository.watchMessages().listen((messages) {
      _updateState(messages: messages);
    });

    _repository.watchGameState().listen((gameState) async {
      // Using separate subscription for MVP simplicity
      if (gameState != null) {
        // We need to fetch the actual Node object
        // Ideally Cubit shouldn't access ScriptRepo directly?
        // But Engine is internal logic.
        // Let's cheat slightly and ask Engine or just replicate fetching:
        // Wait, we don't have access to ScriptRepo here except locally?
        // Actually _engine has it.
        // Let's refactor: ChatCubit needs to know "current available choices".

        // Solution: Add method to Engine to get Current Node?
        // OR, Since we inject GetIt, we can get ScriptRepository.
        // Let's assume simpler: Cubit recompiles state when GameState changes.
        _updateState(gameState: gameState);
      }
    });
  }

  // Cache for combiner
  List<Message> _currentMessages = [];
  ScriptNode? _currentNode;

  Future<void> _updateState({
    List<Message>? messages,
    GameState? gameState,
  }) async {
    if (messages != null) _currentMessages = messages;

    // If GameState changed, fetch Node
    if (gameState != null) {
      // Access ScriptRepo via Engine or global?
      // Let's assume we can add a getter to Engine or just import GetIt
      // _engine doesn't expose repo.
      // Let's add `getCurrentNode()` to NarrativeEngine?
      _currentNode = _engine.getNode(gameState.currentScriptNodeId);
    } else if (messages != null && _currentNode == null) {
      // Initial load might miss gameState if separate stream
      final state = await _repository.getGameState();
      if (state != null) {
        _currentNode = _engine.getNode(state.currentScriptNodeId);
      }
    }

    emit(ChatLoaded(_currentMessages, currentNode: _currentNode));
  }

  Future<void> sendMessage(String text) async {
    final msg = Message()
      ..uuid = DateTime.now().toIso8601String()
      ..content = text
      ..speakerId = 'player'
      ..timestamp = DateTime.now()
      ..type = MessageType.text;

    await _repository.saveMessage(msg);
  }

  // Debug method to simulate receiving a message
  Future<void> receiveDebugMessage(String text) async {
    final msg = Message()
      ..uuid = DateTime.now().toIso8601String()
      ..content = text
      ..speakerId = 'Hana'
      ..timestamp = DateTime.now()
      ..type = MessageType.text;

    await _repository.saveMessage(msg);
  }

  @override
  Future<void> close() {
    _messageSubscription?.cancel();
    return super.close();
  }
}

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

  Future<void> makeChoice(int choiceIndex) async {
    await _engine.makeChoice(choiceIndex);
  }

  Future<void> checkWaitStatus() async {
    await _engine.checkWaitStatus();
  }

  void resetGame() async {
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
  Timer? _waitTimer;

  Future<void> _updateState({
    List<Message>? messages,
    GameState? gameState,
  }) async {
    if (messages != null) _currentMessages = messages;

    // If GameState changed, fetch Node
    if (gameState != null) {
      _currentNode = _engine.getNode(gameState.currentScriptNodeId);

      // Handle Wait Logic (Periodic Check)
      _waitTimer?.cancel();
      if (gameState.waitResumeTime != null) {
        print("DEBUG: Wait detected. Starting periodic check.");

        // Check immediately first
        final initialRemaining = gameState.waitResumeTime!.difference(
          DateTime.now(),
        );
        if (initialRemaining.isNegative) {
          print("DEBUG: Already done. Checking.");
          checkWaitStatus();
        } else {
          _waitTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
            final remaining = gameState.waitResumeTime!.difference(
              DateTime.now(),
            );
            print("DEBUG: Tick. Remaining: ${remaining.inSeconds}s");
            if (remaining.isNegative) {
              print("DEBUG: Time up! Checking wait status.");
              timer.cancel();
              checkWaitStatus();
            }
          });
        }
      }
    } else if (messages != null && _currentNode == null) {
      // Initial load might miss gameState if separate stream
      final state = await _repository.getGameState();
      if (state != null) {
        _currentNode = _engine.getNode(state.currentScriptNodeId);

        // Initial check for wait
        if (state.waitResumeTime != null) {
          final remaining = state.waitResumeTime!.difference(DateTime.now());
          if (remaining.isNegative) {
            checkWaitStatus();
          } else {
            Timer(remaining, () => checkWaitStatus());
          }
        }
      }
    }

    emit(
      ChatLoaded(
        _currentMessages,
        currentNode: _currentNode,
        isTyping: gameState?.isTyping ?? false,
      ),
    );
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
    _waitTimer?.cancel();
    return super.close();
  }
}

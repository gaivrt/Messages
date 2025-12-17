import 'dart:convert';
import '../domain/model/message.dart';
import '../domain/model/script_node.dart';
import '../domain/repository/i_chat_repository.dart';
import '../data/script_repository.dart';
import '../domain/model/game_state.dart';
import '../domain/model/feed_post.dart';
import '../services/notification_service.dart';
import '../services/audio_service.dart';
import 'expression_evaluator.dart';

class NarrativeEngine {
  final IChatRepository _repository;
  final ScriptRepository _scriptRepository;
  final ExpressionEvaluator _evaluator;
  final NotificationService _notificationService;
  final AudioService _audioService;

  NarrativeEngine(
    this._repository,
    this._scriptRepository,
    this._evaluator,
    this._notificationService,
    this._audioService,
  );

  ScriptNode? getNode(String id) => _scriptRepository.getNode(id);

  Future<void> initialize() async {
    await _scriptRepository.loadScripts();

    // Check if game started
    GameState? state = await _repository.getGameState();
    if (state == null) {
      await startNewGame();
    }
  }

  Future<void> resetGame() async {
    await _repository.clearAllData();
    await startNewGame();
  }

  Future<void> startNewGame() async {
    // Initialize State
    final state = GameState()
      ..id =
          1 // Force Singleton ID
      ..currentScriptNodeId = 'start'
      ..lastActiveTime = DateTime.now();
    await _repository.saveGameState(state);

    // Initialize Default Moments (Backstory)
    final initialPosts = _scriptRepository.getInitialFeedPosts();
    for (final postData in initialPosts) {
      final List<String> images = [];
      if (postData['images'] != null) {
        images.addAll((postData['images'] as List).map((e) => e.toString()));
      }

      final post = FeedPost()
        ..uuid = postData['id']
        ..authorId = postData['authorId'] ?? 'System'
        ..content = postData['content'] ?? ''
        ..images = images
        ..timestamp = DateTime.now().subtract(
          const Duration(days: 1),
        ); // Backdated 1 day

      // Check if already exists to avoid dupes on restart (though clearAllData handles this usually)
      await _repository.saveFeedPost(post);
    }

    // Process Start Node
    await _processNode('start');
  }

  Future<void> _processNode(String nodeId) async {
    final node = _scriptRepository.getNode(nodeId);
    if (node == null) return; // Error

    // 1. Update State IMMEDIATELY (so if we crash or stop, we are here)
    // Fetch fresh state to avoid stale overwrites
    var currentState = await _repository.getGameState();
    if (currentState != null) {
      currentState.currentScriptNodeId = nodeId;
      await _repository.saveGameState(currentState);
    }

    // Check Condition
    Map<String, dynamic> variables = {};
    if (currentState != null) {
      variables = jsonDecode(currentState.variablesJson);
    }

    if (node.condition != null) {
      if (!_evaluator.evaluateCondition(node.condition!, variables)) {
        if (node.nextNodeId != null) {
          await _processNode(node.nextNodeId!);
        }
        return;
      }
    }

    // Check for Wait
    if (node.wait != null && node.wait!.durationSeconds != null) {
      // ... code kept as is ... (referring to existing wait logic)
      final duration = Duration(seconds: node.wait!.durationSeconds!);
      final resumeTime = DateTime.now().add(duration);

      // Save Resume Time
      if (currentState != null) {
        currentState.waitResumeTime = resumeTime;
        await _repository.saveGameState(currentState);
      }

      // Schedule Notification if provided
      if (node.wait!.notificationText != null) {
        await _notificationService.scheduleNotification(
          id: 100, // ID for story updates
          title: node.speakerId ?? "New Message",
          body: node.wait!.notificationText!,
          delay: duration,
        );
      }

      // STOP Processing (Wait started)
      return;
    }

    // Check for Inline Moment (Feed Post)
    if (node.type == 'moment') {
      // Inline Moment (Feed Post)
      // Uses "text" as content, "speakerId" as authorId
      // Uses "assets['images']" list if present
      final List<String> images = [];
      if (node.assets != null && node.assets!.containsKey('images')) {
        final imgs = node.assets!['images'];
        if (imgs is List) {
          images.addAll(imgs.map((e) => e.toString()));
        }
      }

      int offset = 0;
      if (node.assets != null &&
          node.assets!.containsKey('timestampOffsetSeconds')) {
        offset = node.assets!['timestampOffsetSeconds'] as int;
      }

      final post = FeedPost()
        ..uuid = node.id
        ..authorId = node.speakerId ?? 'System'
        ..content = node.text ?? ''
        ..images = images
        ..timestamp = DateTime.now().add(Duration(seconds: offset));

      await _repository.saveFeedPost(post);

      // Auto-advance if not end
      if (node.nextNodeId != null) {
        // Add small natural delay before continuing
        await Future.delayed(const Duration(milliseconds: 500));
        await _processNode(node.nextNodeId!);
      }
      return; // Done processing moment node
    }

    // Create Message from Node text (if not a pure wait node)
    if (node.text != null) {
      final msg = Message()
        ..uuid = DateTime.now().toIso8601String()
        ..content = node.text!
        ..speakerId = node.speakerId ?? 'system'
        ..timestamp = DateTime.now()
        ..type = node.type == 'system' ? MessageType.system : MessageType.text;

      // Typing Simulation (Slice 6)
      if (node.speakerId != 'player' &&
          node.text != null &&
          currentState != null) {
        currentState!.isTyping = true;
        await _repository.saveGameState(currentState!);

        // Calculate delay: 50ms per char, min 1s, max 4s
        final durationMs = (node.text!.length * 50).clamp(1000, 4000);
        await Future.delayed(Duration(milliseconds: durationMs));

        currentState!.isTyping = false;
        await _repository.saveGameState(currentState!);
      }

      await _repository.saveMessage(msg);

      // Play SFX
      print(
        "DEBUG: NarrativeEngine Triggering SFX for speaker: ${msg.speakerId}",
      );
      // We assume assets exist at 'assets/sounds/...'
      if (msg.speakerId == 'player') {
        await _audioService.playSfx('sounds/message_sent.mp3');
      } else {
        await _audioService.playSfx('sounds/message_received.mp3');
      }
    }

    // Process Actions
    bool stateChanged = false;
    if (node.actions != null) {
      for (final action in node.actions!) {
        if (action.startsWith("unlock_moment")) {
          final regex = RegExp(r"unlock_moment\('(.+)'\)");
          final match = regex.firstMatch(action);
          if (match != null) {
            final momentId = match.group(1)!;
            await _unlockMoment(momentId);
          }
        } else if (action.startsWith("play_bgm")) {
          // New BGM Command: play_bgm('music_file.mp3')
          final regex = RegExp(r"play_bgm\('(.+)'\)");
          final match = regex.firstMatch(action);
          if (match != null) {
            final bgmFile = match.group(1)!;
            // Assume assets/sounds/ prefix or just file? Let's strictly assume relative to assets/sounds/ for now
            // or pass full path. Let's append 'sounds/' for convenience if not present.
            final path = bgmFile.startsWith('sounds/')
                ? bgmFile
                : 'sounds/$bgmFile';
            await _audioService.playBgm(path);
          }
        } else if (action == "stop_bgm") {
          await _audioService.stopBgm();
        } else {
          _evaluator.evaluateAction(action, variables);
          stateChanged = true;
        }
      }
    }

    // Save updated variables if changed
    if (stateChanged) {
      // Fetch fresh state again just in case? Or assume linear execution.
      // Safe to use local 'currentState' reference if we sure no concurrent writes.
      currentState = await _repository.getGameState();
      if (currentState != null) {
        currentState.variablesJson = jsonEncode(variables);
        await _repository.saveGameState(currentState);
      }
    }

    // If node has direct 'next' (linear flow), process it immediately?
    if (node.choices == null && node.nextNodeId != null) {
      await Future.delayed(const Duration(seconds: 1));
      await _processNode(node.nextNodeId!);
    } else if (node.choices != null) {
      // It's a choice node! We don't auto-proceed.
      // We stop here. The state is already updated to this node.
    }
  }

  Future<void> makeChoice(int choiceIndex) async {
    final state = await _repository.getGameState();
    if (state == null) return;

    final node = _scriptRepository.getNode(state.currentScriptNodeId);
    if (node == null || node.choices == null) return;

    // Validate choice index
    // Note: We might want to re-filter based on conditions to ensure security/validity,
    // but trusting UI index is acceptable for single player offline.
    if (choiceIndex < 0 || choiceIndex >= node.choices!.length) return;

    final selectedChoice = node.choices![choiceIndex];

    // Load variables for action processing
    Map<String, dynamic> variables = {};
    if (state.variablesJson.isNotEmpty) {
      // optimize check
      variables = jsonDecode(state.variablesJson);
    }

    // Process Actions (if any - though ScriptChoice logic usually just links)
    // If choice has actions, we handle them here?
    // script_node.dart says: ScriptChoice { text, nextNodeId, actions?, condition? }
    // Let's assume generic "actions" list for future proofing if added.
    // Current definition only has text/next/condition.

    // Create Message from Choice Text (Player speech)
    final msg = Message()
      ..uuid = DateTime.now().toIso8601String()
      ..content = selectedChoice.text ?? "..."
      ..speakerId = 'player'
      ..timestamp = DateTime.now()
      ..type = MessageType.text;

    await _repository.saveMessage(msg);

    // Move to Next Node
    if (selectedChoice.nextNodeId != null) {
      await _processNode(selectedChoice.nextNodeId!);
    }
  }

  Future<void> checkWaitStatus() async {
    final state = await _repository.getGameState();
    if (state == null || state.waitResumeTime == null) {
      print("DEBUG: checkWaitStatus aborted (no state or no wait time)");
      return;
    }

    print(
      "DEBUG: Checking wait. Target: ${state.waitResumeTime}, Now: ${DateTime.now()}",
    );
    if (DateTime.now().isAfter(state.waitResumeTime!)) {
      print("DEBUG: Wait FINISHED. Resuming story.");
      // Wait finished!
      // Clear wait time
      state.waitResumeTime = null;
      await _repository.saveGameState(state);

      // Process NEXT node (how to find it? we need current node)
      final currentNode = _scriptRepository.getNode(state.currentScriptNodeId);
      if (currentNode != null && currentNode.nextNodeId != null) {
        // Proceed!
        await _processNode(currentNode.nextNodeId!);
      }
    } else {
      print("DEBUG: Still waiting...");
    }
  }

  Future<void> _unlockMoment(String momentId) async {
    final data = _scriptRepository.getFeedPostData(momentId);
    if (data == null) return;

    // Check if already unlocked (optimization) - skipped for now

    final post = FeedPost()
      ..uuid = momentId
      ..authorId = data['authorId']
      ..content = data['content']
      ..images = List<String>.from(data['images'] ?? [])
      ..timestamp = DateTime.now().add(
        Duration(seconds: data['timestampOffsetSeconds'] ?? 0),
      );

    await _repository.saveFeedPost(post);
  }
}

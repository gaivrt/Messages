import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../domain/model/message.dart';
import '../domain/model/game_state.dart';
import '../domain/model/feed_post.dart';
import '../domain/repository/i_chat_repository.dart';

class IsarChatRepository implements IChatRepository {
  late Future<Isar> _db;

  IsarChatRepository() {
    _db = _initDb();
  }

  Future<Isar> _initDb() async {
    final dir = await getApplicationDocumentsDirectory();

    // safe-guard for hot-restart: close if open to ensure new schemas are loaded
    if (Isar.instanceNames.isNotEmpty) {
      await Isar.getInstance()!.close();
    }

    return await Isar.open([
      MessageSchema,
      GameStateSchema,
      FeedPostSchema,
    ], directory: dir.path);
  }

  @override
  Future<void> saveMessage(Message message) async {
    final isar = await _db;
    await isar.writeTxn(() async {
      await isar.messages.put(message);
    });
  }

  @override
  Future<List<Message>> getMessages({int limit = 100, int offset = 0}) async {
    final isar = await _db;
    return await isar.messages
        .where()
        .sortByTimestamp() // Needs index on timestamp or manual sort
        .offset(offset)
        .limit(limit)
        .findAll();
  }

  @override
  Stream<List<Message>> watchMessages() async* {
    final isar = await _db;
    yield* isar.messages.where().sortByTimestamp().watch(fireImmediately: true);
  }

  @override
  Future<void> saveGameState(GameState state) async {
    final isar = await _db;
    await isar.writeTxn(() async {
      await isar.gameStates.put(state);
    });
  }

  @override
  Future<GameState?> getGameState() async {
    final isar = await _db;
    return await isar.gameStates.get(1); // Assuming ID 1 for singleton state
  }

  @override
  Stream<GameState?> watchGameState() async* {
    final isar = await _db;
    yield* isar.gameStates.watchObject(1, fireImmediately: true);
  }

  @override
  Future<List<FeedPost>> getUnlockedFeed() async {
    final isar = await _db;
    // We filter by access control logic if needed, or rely on 'uuid' being present in GameState
    // For now, let's assume all posts in DB are "unlocked" or we filter by explicit flag if we added one.
    // In strict v2.2 plan, logic controls what is saved.
    return await isar.feedPosts.where().sortByTimestampDesc().findAll();
  }

  @override
  Stream<List<FeedPost>> watchUnlockedFeed() async* {
    final isar = await _db;
    yield* isar.feedPosts.where().sortByTimestampDesc().watch(
      fireImmediately: true,
    );
  }

  @override
  Future<void> saveFeedPost(FeedPost post) async {
    final isar = await _db;
    await isar.writeTxn(() async {
      await isar.feedPosts.put(post);
    });
  }

  @override
  Future<void> toggleLike(String postUuid) async {
    final isar = await _db;
    await isar.writeTxn(() async {
      final post = await isar.feedPosts
          .filter()
          .uuidEqualTo(postUuid)
          .findFirst();
      if (post != null) {
        post.isLiked = !post.isLiked;
        await isar.feedPosts.put(post);
      }
    });
  }

  @override
  Future<void> clearAllData() async {
    final isar = await _db;
    await isar.writeTxn(() async {
      await isar.clear();
    });
  }
}

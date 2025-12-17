import '../model/message.dart';
import '../model/game_state.dart';
import '../model/feed_post.dart';

abstract class IChatRepository {
  // Chat History
  Future<void> saveMessage(Message message);
  Future<List<Message>> getMessages({int limit = 100, int offset = 0});
  Stream<List<Message>> watchMessages();

  // Game State
  Future<void> saveGameState(GameState state);
  Future<GameState?> getGameState();
  Stream<GameState?> watchGameState();

  // Social Feed
  Future<List<FeedPost>> getUnlockedFeed();
  Stream<List<FeedPost>> watchUnlockedFeed();
  Future<void> saveFeedPost(FeedPost post);
  Future<void> toggleLike(String postUuid);

  // Reset
  Future<void> clearAllData();
}

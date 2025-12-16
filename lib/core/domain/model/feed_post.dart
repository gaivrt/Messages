import 'package:isar/isar.dart';

part 'feed_post.g.dart';

@collection
class FeedPost {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String uuid; // e.g. 'moment_001'

  late String authorId;
  late String content;

  // List of image asset paths
  List<String> images = [];

  // Game time when this post was "posted"
  late DateTime timestamp;

  // State
  bool isLiked = false;
  bool isRead = false; // To clear red dot

  // Comments stored as JSON string for now (simple structure)
  // List<{ author: String, text: String, delay: int }>
  String commentsJson = '[]';
}

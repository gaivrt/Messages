import 'package:isar/isar.dart';

part 'message.g.dart';

@collection
class Message {
  Id id = Isar.autoIncrement;

  @Index()
  late String uuid; // Unique ID for logic/sync

  late String content;

  @Index()
  late String speakerId; // 'player' or character ID

  late DateTime timestamp;

  @Enumerated(EnumType.ordinal)
  late MessageType type;

  String? metadata; // JSON string for extra data (image size, audio duration)
}

enum MessageType { text, image, audio, system }

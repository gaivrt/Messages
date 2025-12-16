import 'package:json_annotation/json_annotation.dart';

part 'script_node.g.dart';

@JsonSerializable()
class ScriptNode {
  final String id;
  final String? text;
  final String? speakerId;
  final String? nextNodeId;

  // Expression based conditions and actions
  final String? condition; // e.g. "trust > 10"
  final List<String>? actions; // e.g. ["trust += 5", "unlock_moment('m1')"]

  final String? type; // "dialogue", "choice", "wait"

  final List<ScriptChoice>? choices;

  final ScriptWait? wait;

  final Map<String, dynamic>? assets; // { "image": "...", "bgm": "..." }

  ScriptNode({
    required this.id,
    this.text,
    this.speakerId,
    this.nextNodeId,
    this.condition,
    this.actions,
    this.type = 'dialogue',
    this.choices,
    this.wait,
    this.assets,
  });

  factory ScriptNode.fromJson(Map<String, dynamic> json) =>
      _$ScriptNodeFromJson(json);
  Map<String, dynamic> toJson() => _$ScriptNodeToJson(this);
}

@JsonSerializable()
class ScriptChoice {
  final String text;
  final String nextNodeId;
  final String? condition;
  final List<String>? actions;

  ScriptChoice({
    required this.text,
    required this.nextNodeId,
    this.condition,
    this.actions,
  });

  factory ScriptChoice.fromJson(Map<String, dynamic> json) =>
      _$ScriptChoiceFromJson(json);
  Map<String, dynamic> toJson() => _$ScriptChoiceToJson(this);
}

@JsonSerializable()
class ScriptWait {
  final int? durationSeconds;
  final bool? realTime; // If true, uses wall-clock time. If false, just delay.
  final String? notificationText;

  ScriptWait({this.durationSeconds, this.realTime, this.notificationText});

  factory ScriptWait.fromJson(Map<String, dynamic> json) =>
      _$ScriptWaitFromJson(json);
  Map<String, dynamic> toJson() => _$ScriptWaitToJson(this);
}

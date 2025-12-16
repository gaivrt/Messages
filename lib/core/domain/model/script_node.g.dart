// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'script_node.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScriptNode _$ScriptNodeFromJson(Map<String, dynamic> json) => ScriptNode(
      id: json['id'] as String,
      text: json['text'] as String?,
      speakerId: json['speakerId'] as String?,
      nextNodeId: json['nextNodeId'] as String?,
      condition: json['condition'] as String?,
      actions:
          (json['actions'] as List<dynamic>?)?.map((e) => e as String).toList(),
      type: json['type'] as String? ?? 'dialogue',
      choices: (json['choices'] as List<dynamic>?)
          ?.map((e) => ScriptChoice.fromJson(e as Map<String, dynamic>))
          .toList(),
      wait: json['wait'] == null
          ? null
          : ScriptWait.fromJson(json['wait'] as Map<String, dynamic>),
      assets: json['assets'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ScriptNodeToJson(ScriptNode instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'speakerId': instance.speakerId,
      'nextNodeId': instance.nextNodeId,
      'condition': instance.condition,
      'actions': instance.actions,
      'type': instance.type,
      'choices': instance.choices,
      'wait': instance.wait,
      'assets': instance.assets,
    };

ScriptChoice _$ScriptChoiceFromJson(Map<String, dynamic> json) => ScriptChoice(
      text: json['text'] as String,
      nextNodeId: json['nextNodeId'] as String,
      condition: json['condition'] as String?,
      actions:
          (json['actions'] as List<dynamic>?)?.map((e) => e as String).toList(),
    );

Map<String, dynamic> _$ScriptChoiceToJson(ScriptChoice instance) =>
    <String, dynamic>{
      'text': instance.text,
      'nextNodeId': instance.nextNodeId,
      'condition': instance.condition,
      'actions': instance.actions,
    };

ScriptWait _$ScriptWaitFromJson(Map<String, dynamic> json) => ScriptWait(
      durationSeconds: (json['durationSeconds'] as num?)?.toInt(),
      realTime: json['realTime'] as bool?,
      notificationText: json['notificationText'] as String?,
    );

Map<String, dynamic> _$ScriptWaitToJson(ScriptWait instance) =>
    <String, dynamic>{
      'durationSeconds': instance.durationSeconds,
      'realTime': instance.realTime,
      'notificationText': instance.notificationText,
    };

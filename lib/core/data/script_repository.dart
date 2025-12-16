import 'dart:convert';
import 'package:flutter/services.dart';
import '../domain/model/script_node.dart';

class ScriptRepository {
  Map<String, ScriptNode> _nodes = {};
  Map<String, dynamic> _feedPostsData = {};
  bool _loaded = false;

  Future<void> loadScripts() async {
    if (_loaded) return;

    // In a real app we might list files, but here we load valid known scripts.
    final jsonString = await rootBundle.loadString(
      'assets/scripts/demo_script.json',
    );
    final json = jsonDecode(jsonString);

    final nodesMap = json['nodes'] as Map<String, dynamic>;
    nodesMap.forEach((key, value) {
      // Ensure ID is set from key if missing
      value['id'] = key;
      _nodes[key] = ScriptNode.fromJson(value);
    });

    // Load Feed
    final feedString = await rootBundle.loadString(
      'assets/scripts/feed_posts.json',
    );
    _feedPostsData = jsonDecode(feedString);

    _loaded = true;
  }

  ScriptNode? getNode(String id) {
    return _nodes[id];
  }

  Map<String, dynamic>? getFeedPostData(String id) => _feedPostsData[id];
}

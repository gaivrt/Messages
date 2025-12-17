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

    // Load Feed (Optional)
    try {
      final feedString = await rootBundle.loadString(
        'assets/scripts/feed_posts.json',
      );
      _feedPostsData = jsonDecode(feedString);
    } catch (e) {
      print(
        "Warning: Could not load feed_posts.json (might be using inline moments only): $e",
      );
      _feedPostsData = {};
    }

    _loaded = true;
  }

  ScriptNode? getNode(String id) {
    return _nodes[id];
  }

  Map<String, dynamic>? getFeedPostData(String id) => _feedPostsData[id];

  List<dynamic> getInitialFeedPosts() {
    // Convert Map<String, dynamic> to List of objects with ID injected
    final List<dynamic> posts = [];
    _feedPostsData.forEach((key, value) {
      final postMap = Map<String, dynamic>.from(value);
      postMap['id'] = key; // Inject key as ID
      posts.add(postMap);
    });
    return posts;
  }
}

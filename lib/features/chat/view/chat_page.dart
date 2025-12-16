import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../feed/view/feed_page.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/services/audio_service.dart';
import '../bloc/chat_cubit.dart';
import '../bloc/chat_state.dart';
import '../../../../core/domain/model/message.dart';
import '../../../../core/domain/model/script_node.dart';

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChatCubit(getIt(), getIt()),
      child: const ChatView(),
    );
  }
}

class ChatView extends StatefulWidget {
  const ChatView({super.key});

  @override
  State<ChatView> createState() => _ChatViewState();
}

class _ChatViewState extends State<ChatView> with WidgetsBindingObserver {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // Request permissions via UI
    getIt<NotificationService>().requestPermissions();
    // Check on launch too
    Future.microtask(() => context.read<ChatCubit>().checkWaitStatus());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<ChatCubit>().checkWaitStatus();
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      // Small delay to allow list to render
      Future.delayed(const Duration(milliseconds: 100), () {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Echo'),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.music_note),
            tooltip: 'Test RX Sound',
            onPressed: () =>
                getIt<AudioService>().playSfx('sounds/message_received.mp3'),
          ),
          IconButton(
            icon: const Icon(Icons.output),
            tooltip: 'Test TX Sound',
            onPressed: () =>
                getIt<AudioService>().playSfx('sounds/message_sent.mp3'),
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FeedPage()),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<ChatCubit, ChatState>(
              listener: (context, state) {
                if (state is ChatLoaded) {
                  _scrollToBottom();
                }
              },
              builder: (context, state) {
                if (state is ChatInitial || state is ChatLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ChatLoaded) {
                  final messages = state.messages;
                  final currentNode = state.currentNode;

                  if (messages.isEmpty &&
                      (currentNode == null || currentNode.choices == null)) {
                    return const Center(child: Text('No messages yet.'));
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    reverse: true, // Display latest messages at the bottom
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 16,
                    ),
                    itemCount:
                        messages.length +
                        (currentNode?.choices != null ? 1 : 0),
                    itemBuilder: (context, index) {
                      // If choices exist, display them at the bottom (index 0 in reversed list)
                      if (currentNode?.choices != null && index == 0) {
                        return _buildChoices(context, currentNode!.choices!);
                      }

                      // Adjust index for messages if choices are present
                      final msgIndex = (currentNode?.choices != null
                          ? index - 1
                          : index);
                      final message =
                          messages[messages.length -
                              1 -
                              msgIndex]; // Access messages in reverse order

                      final isMe = message.speakerId == 'player';
                      return _buildMessageBubble(message, isMe, context);
                    },
                  );
                } else if (state is ChatError) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          _buildInputArea(context),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        mini: true,
        backgroundColor: Colors.red,
        onPressed: () {
          context.read<ChatCubit>().resetGame();
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Game Reset!')));
        },
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _buildChoices(BuildContext context, List<ScriptChoice> choices) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: choices.asMap().entries.map((entry) {
        final idx = entry.key;
        final choice = entry.value;
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0),
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF6B4C9A), // Purple accent
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            onPressed: () {
              context.read<ChatCubit>().makeChoice(idx);
            },
            child: Text(choice.text ?? "Continue"),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMessageBubble(Message msg, bool isMe, BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isMe ? colorScheme.primary : colorScheme.surfaceVariant,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: isMe
                ? const Radius.circular(16)
                : const Radius.circular(4),
            bottomRight: isMe
                ? const Radius.circular(4)
                : const Radius.circular(16),
          ),
        ),
        child: Text(
          msg.content,
          style: TextStyle(
            color: isMe ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }

  Widget _buildInputArea(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Theme.of(context).colorScheme.surface,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Type a message...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                ),
                contentPadding: EdgeInsets.symmetric(horizontal: 16),
              ),
              onSubmitted: (_) => _sendMessage(context),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            onPressed: () => _sendMessage(context),
            icon: const Icon(Icons.send),
          ),
        ],
      ),
    );
  }

  void _sendMessage(BuildContext context) {
    if (_controller.text.trim().isEmpty) return;
    context.read<ChatCubit>().sendMessage(_controller.text);
    _controller.clear();
  }
}

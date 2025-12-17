import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../feed/view/feed_page.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/services/audio_service.dart';
import '../../../../core/services/notification_service.dart';
import '../bloc/chat_cubit.dart';
import 'widgets/typing_indicator.dart';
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
        title: BlocBuilder<ChatCubit, ChatState>(
          builder: (context, state) {
            String title = 'Echo';
            if (state is ChatLoaded) {
              for (final msg in state.messages) {
                if (msg.speakerId != 'player' &&
                    msg.type != MessageType.system) {
                  title = msg.speakerId;
                  break;
                }
              }
            }
            return Text(title);
          },
        ),
        elevation: 0,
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

                  return ListView.builder(
                    controller: _scrollController,
                    reverse: false, // Top-to-bottom
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 16,
                    ),
                    itemCount: messages.length + (state.isTyping ? 1 : 0),
                    itemBuilder: (context, index) {
                      // 1. Messages
                      if (index < messages.length) {
                        final message = messages[index];

                        if (message.type == MessageType.system) {
                          return _buildSystemMessage(message, context);
                        }

                        final isMe = message.speakerId == 'player';
                        bool showAvatar = true;
                        if (!isMe && index > 0) {
                          final prevMessage = messages[index - 1];
                          // Only group if previous wasn't system and speaker matches
                          if (prevMessage.type != MessageType.system &&
                              prevMessage.speakerId == message.speakerId) {
                            showAvatar = false;
                          }
                        }
                        return _buildMessageBubble(
                          message,
                          isMe,
                          context,
                          showAvatar: showAvatar,
                        );
                      }

                      // 2. Typing Indicator (at the very bottom of list)
                      if (state.isTyping) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const FeedPage(),
                                  ),
                                ),
                                child: const CircleAvatar(
                                  radius: 18,
                                  backgroundColor: Colors.transparent,
                                  backgroundImage: AssetImage(
                                    'assets/img/avatar.png',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              const TypingIndicator(),
                            ],
                          ),
                        );
                      }
                      return const SizedBox.shrink();
                    },
                  );
                } else if (state is ChatError) {
                  return Center(child: Text(state.message));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          // Pinned Bottom Area
          BlocBuilder<ChatCubit, ChatState>(
            builder: (context, state) {
              final hasChoices =
                  state is ChatLoaded &&
                  state.currentNode?.choices != null &&
                  state.currentNode!.choices!.isNotEmpty;

              return Column(
                children: [
                  _buildInputArea(context, readOnly: hasChoices),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 200),
                    child: hasChoices
                        ? _buildChoicePanel(
                            context,
                            state.currentNode!.choices!,
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              );
            },
          ),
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

  Widget _buildChoicePanel(BuildContext context, List<ScriptChoice> choices) {
    return Container(
      width: double.infinity,
      color: const Color(0xFF1C1C1E), // Keyboard-like dark background
      padding: const EdgeInsets.only(top: 8, left: 8, right: 8, bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: choices.asMap().entries.map((entry) {
          final idx = entry.key;
          final choice = entry.value;
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2C2C2E), // Key-like color
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              onPressed: () {
                context.read<ChatCubit>().makeChoice(idx);
              },
              child: Text(
                choice.text ?? "Continue",
                style: const TextStyle(fontSize: 16),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildMessageBubble(
    Message msg,
    bool isMe,
    BuildContext context, {
    bool showAvatar = true,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isMe) ...[
            if (showAvatar)
              GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FeedPage()),
                ),
                child: const CircleAvatar(
                  radius: 18,
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage('assets/img/avatar.png'),
                ),
              )
            else
              const SizedBox(width: 36), // 18*2 for radius
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.7,
              ),
              decoration: BoxDecoration(
                color: isMe ? colorScheme.primary : colorScheme.surfaceVariant,
                borderRadius: BorderRadius.only(
                  topLeft: isMe
                      ? const Radius.circular(16)
                      : const Radius.circular(4),
                  topRight: isMe
                      ? const Radius.circular(4)
                      : const Radius.circular(16),
                  bottomLeft: const Radius.circular(16),
                  bottomRight: const Radius.circular(16),
                ),
              ),
              child: Text(
                msg.content,
                style: TextStyle(
                  color: isMe
                      ? colorScheme.onPrimary
                      : colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSystemMessage(Message msg, BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 24),
      child: Text(
        msg.content,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: Theme.of(
            context,
          ).colorScheme.onSurfaceVariant.withOpacity(0.7),
          fontSize: 12,
          fontStyle: FontStyle.italic,
        ),
      ),
    );
  }

  Widget _buildInputArea(BuildContext context, {bool readOnly = false}) {
    // If readOnly (choices mode), we want to prevent keyboard
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      color: Theme.of(context).colorScheme.surface,
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              enabled: !readOnly, // Disable text field when choosing
              decoration: InputDecoration(
                hintText: readOnly ? 'Select a choice...' : 'Type a message...',
                border: const OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(24)),
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                filled: true,
                fillColor: readOnly
                    ? Theme.of(
                        context,
                      ).colorScheme.surfaceVariant.withOpacity(0.5)
                    : null,
              ),
              onSubmitted: (_) => _sendMessage(context),
            ),
          ),
          const SizedBox(width: 8),
          IconButton.filled(
            onPressed: readOnly ? null : () => _sendMessage(context),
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

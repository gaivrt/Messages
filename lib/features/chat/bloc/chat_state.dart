import 'package:equatable/equatable.dart';
import '../../../../core/domain/model/message.dart';
import '../../../../core/domain/model/script_node.dart';

abstract class ChatState extends Equatable {
  const ChatState();

  @override
  List<Object?> get props => [];
}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<Message> messages;
  final ScriptNode? currentNode; // To show choices
  final bool isTyping;

  const ChatLoaded(this.messages, {this.currentNode, this.isTyping = false});

  @override
  List<Object?> get props => [messages, currentNode, isTyping];
}

class ChatError extends ChatState {
  final String message;

  const ChatError(this.message);

  @override
  List<Object> get props => [message];
}

import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/domain/model/feed_post.dart';
import '../../../../core/domain/repository/i_chat_repository.dart';
import 'package:equatable/equatable.dart';

// State
abstract class FeedState extends Equatable {
  const FeedState();
  @override
  List<Object> get props => [];
}

class FeedInitial extends FeedState {}

class FeedLoading extends FeedState {}

class FeedLoaded extends FeedState {
  final List<FeedPost> posts;
  const FeedLoaded(this.posts);
  @override
  List<Object> get props => [posts];
}

class FeedError extends FeedState {
  final String message;
  const FeedError(this.message);
}

// Cubit
class FeedCubit extends Cubit<FeedState> {
  final IChatRepository _repository;
  StreamSubscription? _feedSubscription;

  FeedCubit(this._repository) : super(FeedInitial()) {
    _subscribeToFeed();
  }

  void _subscribeToFeed() {
    emit(FeedLoading());
    _feedSubscription = _repository.watchUnlockedFeed().listen(
      (posts) {
        emit(FeedLoaded(posts));
      },
      onError: (e) {
        emit(FeedError(e.toString()));
      },
    );
  }

  Future<void> toggleLike(String postUuid) async {
    await _repository.toggleLike(postUuid);
  }

  @override
  Future<void> close() {
    _feedSubscription?.cancel();
    return super.close();
  }
}

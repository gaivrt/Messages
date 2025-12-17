import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/service_locator.dart';
import '../bloc/feed_cubit.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FeedCubit(getIt()),
      child: const FeedView(),
    );
  }
}

class FeedView extends StatelessWidget {
  const FeedView({super.key});

  String _formatTime(DateTime timestamp) {
    final now = DateTime.now();
    final difference = now.difference(timestamp);

    if (difference.inHours < 24 && now.day == timestamp.day) {
      // Today: HH:mm
      return "${timestamp.hour.toString().padLeft(2, '0')}:${timestamp.minute.toString().padLeft(2, '0')}";
    } else if (difference.inHours < 48 && now.day - timestamp.day == 1) {
      // Yesterday
      return "Yesterday";
    } else {
      // Older: MM-dd
      return "${timestamp.month.toString().padLeft(2, '0')}-${timestamp.day.toString().padLeft(2, '0')}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Moments')),
      body: BlocBuilder<FeedCubit, FeedState>(
        builder: (context, state) {
          if (state is FeedInitial || state is FeedLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is FeedLoaded) {
            if (state.posts.isEmpty) {
              return const Center(child: Text('No moments yet.'));
            }
            return ListView.separated(
              itemCount: state.posts.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final post = state.posts[index];
                return ListTile(
                  leading: CircleAvatar(child: Text(post.authorId[0])),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        post.authorId,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      // Timestamp (Top Right style, or could be bottom)
                      // Let's put it here for compactness
                    ],
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(post.content),
                      if (post.images.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 8.0),
                          child: SizedBox(
                            height: 150,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              itemCount: post.images.length,
                              itemBuilder: (context, i) {
                                return Container(
                                  width: 150,
                                  margin: const EdgeInsets.only(right: 8),
                                  color: Colors.grey[800],
                                  child: post.images[i].startsWith('assets/')
                                      ? Image.asset(
                                          post.images[i],
                                          fit: BoxFit.cover,
                                        )
                                      : const Icon(
                                          Icons.image,
                                          color: Colors.white,
                                        ),
                                );
                              },
                            ),
                          ),
                        ),
                      const SizedBox(height: 8),
                      Text(
                        _formatTime(post.timestamp),
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.outline,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      post.isLiked ? Icons.favorite : Icons.favorite_border,
                    ),
                    color: post.isLiked ? Colors.red : null,
                    onPressed: () {
                      context.read<FeedCubit>().toggleLike(post.uuid);
                    },
                  ),
                );
              },
            );
          } else if (state is FeedError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

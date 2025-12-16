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
                  title: Text(post.authorId),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                  color:
                                      Colors.grey[800], // Placeholder for image
                                  child: const Icon(
                                    Icons.image,
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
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
                      // TODO: Implement like action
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

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/post_provider.dart';
import '../state/app_state.dart';
import 'shimmer_list.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<PostProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Publicaciones Robustas'),
        actions: [
            IconButton(
                onPressed: provider.fetchPosts,
                icon: const Icon(Icons.refresh),
            )
        ],
      ),
      body: _buildBody(context, provider),
    );
  }

  Widget _buildBody(BuildContext context, PostProvider provider) {
    switch (provider.state) {
      case AppState.loading:
        return const ShimmerList();

      case AppState.success:
        return ListView.builder(
          itemCount: provider.posts.length,
          itemBuilder: (_, i) => ListTile(
            title: Text(
                provider.posts[i].title,
                style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(provider.posts[i].body),
            leading: CircleAvatar(child: Text('${provider.posts[i].id}')),
          ),
        );

      case AppState.empty:
        return const Center(child: Text('No hay datos disponibles'));

      case AppState.error:
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.error_outline, size: 60, color: Colors.red),
                const SizedBox(height: 16),
                Text(
                    provider.errorMessage,
                    textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: provider.fetchPosts,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reintentar'),
                ),
              ],
            ),
          ),
        );
    }
  }
}

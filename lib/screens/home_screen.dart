import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/data_provider.dart';
import '../providers/player_provider.dart';
import '../widgets/playlist_card.dart';
import '../widgets/song_tile.dart';
import '../models/data_models.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final playlistsAsync = ref.watch(playlistsProvider);
    final songsAsync = ref.watch(songsProvider);
    final controller = ref.read(audioControllerProvider);
    final currentSong = ref.watch(currentSongProvider);

    String greeting() {
      var hour = DateTime.now().hour;
      if (hour < 12) return 'Good Morning';
      if (hour < 17) return 'Good Afternoon';
      return 'Good Evening';
    }

    return Scaffold(
      body: CustomScrollView(
        controller: ScrollController(),
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: false,
            snap: false,
            backgroundColor: const Color(0xFF121212),
            expandedHeight: 0,
            toolbarHeight: 80,
            title: Padding(
              padding: const EdgeInsets.only(top: 16.0),
              child: Text(
                greeting(),
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            actions: [
              IconButton(icon: const Icon(Icons.notifications_none), onPressed: () {}),
              IconButton(icon: const Icon(Icons.history), onPressed: () {}),
              IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
            ],
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 220,
              child: playlistsAsync.when(
                data: (playlists) => ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: playlists.length,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemBuilder: (context, index) {
                    return PlaylistCard(
                      playlist: playlists[index],
                      onTap: () {
                        // Navigate to playlist details (not implemented for demo)
                      },
                    );
                  },
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Center(child: Text('Error: $err', style: const TextStyle(color: Colors.red))),
              ),
            ),
          ),
          const SliverPadding(
            padding: EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: Text(
                "Recommended for you",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
          songsAsync.when(
            data: (songs) {
              if (songs.isEmpty) {
                return const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(32.0),
                    child: Center(child: Text("No songs found", style: TextStyle(color: Colors.white))),
                  ),
                );
              }
              return SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final song = songs[index];
                    return SongTile(
                      song: song,
                      isPlaying: currentSong?.id == song.id,
                      onTap: () {
                        controller.play(song);
                      },
                    );
                  },
                  childCount: songs.length,
                ),
              );
            },
            loading: () => const SliverToBoxAdapter(child: Center(child: CircularProgressIndicator())),
            error: (err, stack) => SliverToBoxAdapter(child: Center(child: Text('Error: $err', style: const TextStyle(color: Colors.red)))),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)), // Space for MiniPlayer
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/data_provider.dart';
import '../widgets/song_tile.dart';
import '../providers/player_provider.dart';

class LibraryScreen extends ConsumerWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // For demo, just show songs as "Liked Songs"
    final songsAsync = ref.watch(songsProvider);
    final controller = ref.read(audioControllerProvider);
    final currentSong = ref.watch(currentSongProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF121212),
          elevation: 0,
          leading: const Padding(
             padding: EdgeInsets.all(8.0),
             child: CircleAvatar(backgroundColor: Colors.orange, child: Text("S", style: TextStyle(color: Colors.white))),
          ),
          title: const Text("Your Library", style: TextStyle(fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            indicatorColor: Color(0xFF1DB954),
            labelColor: Colors.white,
            unselectedLabelColor: Color(0xFFB3B3B3),
            labelStyle: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: "Playlists"),
              Tab(text: "Artists"),
              Tab(text: "Albums"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Playlists Tab
            songsAsync.when(
              data: (songs) => ListView.builder(
              controller: ScrollController(),
              padding: const EdgeInsets.only(bottom: 120),
              itemCount: songs.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                   return ListTile(
                     leading: Container(
                       width: 48, height: 48,
                       decoration: const BoxDecoration(
                         gradient: LinearGradient(
                           colors: [Color(0xFF450af5), Color(0xFFc4efd9)],
                           begin: Alignment.topLeft,
                           end: Alignment.bottomRight,
                         )
                       ),
                       child: const Icon(Icons.favorite, color: Colors.white, size: 24),
                     ),
                     title: const Text("Liked Songs", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                     subtitle: Text("${songs.length} songs", style: const TextStyle(color: Color(0xFFB3B3B3))),
                   );
                }
                final song = songs[index - 1];
                 return SongTile(
                  song: song,
                  isPlaying: currentSong?.id == song.id,
                  onTap: () {
                    controller.play(song);
                  },
                );
              },
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, stack) => Center(child: Text("Error: $err", style: const TextStyle(color: Colors.red))),
            ),
             // Artists Tab (Placeholder)
            const Center(child: Text("Artists", style: TextStyle(color: Colors.white))),
             // Albums Tab (Placeholder)
            const Center(child: Text("Albums", style: TextStyle(color: Colors.white))),
          ],
        ),
      ),
    );
  }
}

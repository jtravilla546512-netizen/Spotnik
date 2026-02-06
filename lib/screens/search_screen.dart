import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/data_provider.dart';
import '../providers/player_provider.dart';
import '../widgets/song_tile.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  @override
  Widget build(BuildContext context) {
    var searchResultsAsync = ref.watch(searchResultsProvider(_query));
    final categories = ref.watch(categoriesProvider);
    final controller = ref.read(audioControllerProvider);
    final currentSong = ref.watch(currentSongProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          controller: ScrollController(),
          slivers: [
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text(
                  "Search",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onSubmitted: (value) {
                      setState(() {
                        _query = value;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: "Songs, Artists, Podcasts",
                      hintStyle: TextStyle(color: Colors.grey[800]),
                      prefixIcon: Icon(Icons.search, color: Colors.grey[800]),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.clear, color: Colors.grey[800]), 
                        onPressed: () {
                           _searchController.clear();
                           setState(() {
                             _query = '';
                           });
                        }
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.only(top: 14),
                    ),
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ),
             if (_query.isNotEmpty) ...[
                 const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text("Results", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                  )
                ),
                searchResultsAsync.when(
                  data: (songs) {
                     if (songs.isEmpty) {
                       return const SliverToBoxAdapter(child: Padding(padding: EdgeInsets.all(16), child: Text("No results found.", style: TextStyle(color: Colors.white))));
                     }
                     return SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final song = songs[index];
                            return SongTile(
                              song: song,
                              isPlaying: currentSong?.id == song.id,
                              onTap: () => controller.play(song),
                            );
                          },
                          childCount: songs.length,
                        ),
                     );
                  },
                  loading: () => const SliverToBoxAdapter(child: Center(child: Padding(padding: EdgeInsets.all(20), child: CircularProgressIndicator()))),
                  error: (err, stack) => SliverToBoxAdapter(child: Text("Error: $err", style: const TextStyle(color: Colors.red))),
                ),
             ] else ...[
                const SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16, 24, 16, 16),
                    child: Text(
                      "Browse All",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 1.6,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final category = categories[index];
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.primaries[index % Colors.primaries.length].shade800,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Stack(
                            children: [
                              Positioned(
                                top: 16,
                                left: 16,
                                child: Text(
                                  category.name,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 0,
                                right: -20,
                                child: RotationTransition(
                                  turns: const AlwaysStoppedAnimation(25 / 360),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                                    child: Image.network(
                                      category.imageUrl,
                                      width: 70,
                                      height: 70,
                                      fit: BoxFit.cover,
                                      errorBuilder: (c,e,s) => Container(width: 70, height:70, color: Colors.grey),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                      childCount: categories.length,
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 120)),
             ],
          ],
        ),
      ),
    );
  }
}

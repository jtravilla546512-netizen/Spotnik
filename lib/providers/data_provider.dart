import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/data_models.dart';
import '../services/music_service.dart';

final musicServiceProvider = Provider<MusicService>((ref) => MusicService());

final searchResultsProvider = FutureProvider.family<List<Song>, String>((ref, query) async {
  if (query.isEmpty) return [];
  final service = ref.read(musicServiceProvider);
  return await service.searchSongs(query);
});

final songsProvider = FutureProvider<List<Song>>((ref) async {
  final service = ref.read(musicServiceProvider);
  return await service.fetchTrendingSongs();
});

final playlistsProvider = FutureProvider<List<Playlist>>((ref) async {
  final songsAsync = await ref.watch(songsProvider.future);
  
  // Create mock playlists from fetched songs
  return [
    Playlist(
      id: 'p1',
      title: 'Top Hits',
      description: 'The hottest tracks right now.',
      coverUrl: songsAsync.isNotEmpty ? songsAsync[0].artUri : 'https://picsum.photos/200/200?random=1',
      songs: songsAsync.take(5).toList(),
    ),
    Playlist(
      id: 'p2',
      title: 'Chill Vibes',
      description: 'Relax and unwind.',
      coverUrl: songsAsync.length > 5 ? songsAsync[5].artUri : 'https://picsum.photos/200/200?random=2',
      songs: songsAsync.skip(5).take(5).toList(),
    ),
     Playlist(
      id: 'p3',
      title: 'Workout',
      description: 'Get pumped up!',
      coverUrl: songsAsync.length > 10 ? songsAsync[10].artUri : 'https://picsum.photos/200/200?random=3',
      songs: songsAsync.skip(10).toList(),
    ),
  ];
});

final categoriesProvider = Provider<List<Category>>((ref) {
  return [
    Category(id: 'c1', name: 'Pop', imageUrl: 'https://picsum.photos/200/200?random=4'),
    Category(id: 'c2', name: 'Rock', imageUrl: 'https://picsum.photos/200/200?random=5'),
    Category(id: 'c3', name: 'Jazz', imageUrl: 'https://picsum.photos/200/200?random=6'),
    Category(id: 'c4', name: 'Indie', imageUrl: 'https://picsum.photos/200/200?random=7'),
    Category(id: 'c5', name: 'Hiphop', imageUrl: 'https://picsum.photos/200/200?random=8'),
    Category(id: 'c6', name: 'Workout', imageUrl: 'https://picsum.photos/200/200?random=9'),
  ];
});

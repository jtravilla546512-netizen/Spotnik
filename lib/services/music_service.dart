import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/data_models.dart';

class MusicService {
  static const String _baseUrl = 'https://itunes.apple.com/search';

  Future<List<Song>> fetchTrendingSongs() async {
    // iTunes doesn't have a "trending" endpoint, so we search for "top hits"
    return searchSongs('top hits');
  }

  Future<List<Song>> searchSongs(String query) async {
    print('Searching iTunes for: $query');
    try {
        final uri = Uri.parse('$_baseUrl?term=$query&media=music&entity=song&limit=25');
        print('Requesting: $uri');
        final response = await http.get(uri);

        if (response.statusCode == 200) {
          final data = json.decode(response.body);
          final List results = data['results'];
          print('Found ${results.length} songs');
          
          return results.map((item) => Song(
            id: item['trackId'].toString(),
            title: item['trackName'] ?? 'Unknown',
            artist: item['artistName'] ?? 'Unknown',
            album: item['collectionName'] ?? 'Unknown',
            // Get higher quality image by replacing 100x100 with 600x600
            artUri: (item['artworkUrl100'] as String?)?.replaceAll('100x100', '600x600') ?? '', 
            audioUrl: item['previewUrl'] ?? '',
            duration: _formatMillis(item['trackTimeMillis'] ?? 0),
          )).toList();
        } else {
           print('iTunes API Error: ${response.statusCode}');
           return [];
        }
    } catch (e) {
        print('Exception fetching songs: $e');
        return [];
    }
  }

  String _formatMillis(int millis) {
    final duration = Duration(milliseconds: millis);
    final minutes = duration.inMinutes;
    final seconds = duration.inSeconds.remainder(60);
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }

  // Legacy method kept for compatibility but unused
  List<Song> _getMockSongs() {
    return [];
  }
}

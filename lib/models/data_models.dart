class Song {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String artUri;
  final String audioUrl;
  final String duration;

  Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    required this.artUri,
    required this.audioUrl,
    required this.duration,
  });

  factory Song.fromJson(Map<String, dynamic> json) {
    return Song(
      id: json['id']?.toString() ?? '',
      title: json['name'] ?? 'Unknown Title',
      artist: json['artist_name'] ?? 'Unknown Artist',
      album: json['album_name'] ?? 'Unknown Album',
      artUri: json['image'] ?? '',
      audioUrl: json['audio'] ?? '',
      duration: _formatDuration(json['duration'] ?? 0),
    );
  }

  static String _formatDuration(int seconds) {
    final duration = Duration(seconds: seconds);
    final minutes = duration.inMinutes;
    final remainingSeconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$minutes:$remainingSeconds';
  }
}

class Playlist {
  final String id;
  final String title;
  final String description;
  final String coverUrl;
  final List<Song> songs;

  Playlist({
    required this.id,
    required this.title,
    required this.description,
    required this.coverUrl,
    required this.songs,
  });
}

class Category {
  final String id;
  final String name;
  final String imageUrl;

  Category({required this.id, required this.name, required this.imageUrl});
}

class MediaItem {
 final String id, title, category, description;
 final String? posterUrl, videoUrl;
 final int? releaseYear;
 const MediaItem({required this.id, required this.title, required this.category, required this.description, this.posterUrl, this.videoUrl, this.releaseYear});
 factory MediaItem.fromMap(Map<String,dynamic> m) => MediaItem(
  id: m['id'].toString(), title: m['title'] ?? '', category: m['category'] ?? 'movie',
  description: m['description'] ?? '', posterUrl: m['poster_url'], videoUrl: m['video_url'], releaseYear: m['release_year']);
}

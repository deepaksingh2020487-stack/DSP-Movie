import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/media_item.dart';
class MediaService {
 final _c = Supabase.instance.client;
 Future<List<MediaItem>> getCatalog({String? category}) async {
  var q = _c.from('media').select().eq('is_published',true);
  if(category != null && category != 'all') q = q.eq('category',category);
  final rows = await q.order('created_at',ascending:false);
  return rows.map((r)=>MediaItem.fromMap(r)).toList();
 }
 Future<bool> isFavorite(String id) async {
  final u=_c.auth.currentUser; if(u==null)return false;
  final rows=await _c.from('favorites').select('id').eq('user_id',u.id).eq('media_id',id);
  return rows.isNotEmpty;
 }
 Future<void> toggleFavorite(String id) async {
  final u=_c.auth.currentUser; if(u==null)throw Exception('Please sign in');
  final rows=await _c.from('favorites').select('id').eq('user_id',u.id).eq('media_id',id);
  if(rows.isNotEmpty){await _c.from('favorites').delete().eq('id',rows.first['id']);}
  else{await _c.from('favorites').insert({'user_id':u.id,'media_id':id});}
 }
 Future<List<MediaItem>> getFavorites() async {
  final rows=await _c.from('favorites').select('media:media_id(*)').order('created_at',ascending:false);
  return rows.map((r)=>MediaItem.fromMap(r['media'])).toList();
 }
 Future<void> addMedia({required String title,required String category,required String description,String? posterUrl,String? videoUrl,int? releaseYear}) async {
  await _c.from('media').insert({'title':title,'category':category,'description':description,
   'poster_url':posterUrl,'video_url':videoUrl,'release_year':releaseYear,'is_published':true});
 }
}

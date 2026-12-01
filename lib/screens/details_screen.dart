import 'package:flutter/material.dart'; import 'package:cached_network_image/cached_network_image.dart';
import '../models/media_item.dart'; import '../services/media_service.dart'; import 'player_screen.dart';
class DetailsScreen extends StatefulWidget { final MediaItem item; const DetailsScreen({super.key,required this.item}); @override State<DetailsScreen> createState()=>_DetailsScreenState(); }
class _DetailsScreenState extends State<DetailsScreen>{bool favorite=false;
 @override void initState(){super.initState();loadFavorite();}
 Future<void> loadFavorite()async{try{final v=await MediaService().isFavorite(widget.item.id);if(mounted)setState(()=>favorite=v);}catch(_){}}
 @override Widget build(BuildContext context){final item=widget.item;return Scaffold(appBar:AppBar(title:Text(item.title)),body:ListView(padding:const EdgeInsets.all(18),children:[
 ClipRRect(borderRadius:BorderRadius.circular(16),child:AspectRatio(aspectRatio:16/10,child:item.posterUrl==null?const ColoredBox(color:Colors.black,child:Icon(Icons.movie,size:60)):CachedNetworkImage(imageUrl:item.posterUrl!,fit:BoxFit.cover))),
 const SizedBox(height:20),Text(item.title,style:const TextStyle(fontSize:26,fontWeight:FontWeight.bold)),const SizedBox(height:8),
 Text('${item.category.toUpperCase()}${item.releaseYear==null?'':' • ${item.releaseYear}'}',style:const TextStyle(color:Colors.white60)),
 const SizedBox(height:16),Text(item.description),const SizedBox(height:22),
 ElevatedButton.icon(onPressed:item.videoUrl==null||item.videoUrl!.isEmpty?null:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>PlayerScreen(title:item.title,url:item.videoUrl!))),
 icon:const Icon(Icons.play_arrow),label:const Text('PLAY NOW')),
 const SizedBox(height:8),OutlinedButton.icon(onPressed:()async{await MediaService().toggleFavorite(item.id);if(mounted)setState(()=>favorite=!favorite);},
 icon:Icon(favorite?Icons.bookmark:Icons.bookmark_border),label:Text(favorite?'REMOVE FROM WATCHLIST':'ADD TO WATCHLIST'))]));}
}

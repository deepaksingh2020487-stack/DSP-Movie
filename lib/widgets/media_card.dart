import 'package:flutter/material.dart'; import 'package:cached_network_image/cached_network_image.dart';
import '../models/media_item.dart'; import '../screens/details_screen.dart';
class MediaCard extends StatelessWidget { final MediaItem item; const MediaCard({super.key,required this.item});
 @override Widget build(BuildContext context)=>InkWell(borderRadius:BorderRadius.circular(12),
 onTap:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>DetailsScreen(item:item))),
 child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
 Expanded(child:ClipRRect(borderRadius:BorderRadius.circular(12),child:SizedBox(width:double.infinity,
 child:item.posterUrl==null||item.posterUrl!.isEmpty?Container(color:const Color(0xFF242424),child:const Icon(Icons.movie,size:48)):
 CachedNetworkImage(imageUrl:item.posterUrl!,fit:BoxFit.cover,placeholder:(_,__)=>Container(color:const Color(0xFF242424)),
 errorWidget:(_,__,___)=>Container(color:const Color(0xFF242424),child:const Icon(Icons.broken_image)))))),
 const SizedBox(height:7),Text(item.title,maxLines:1,overflow:TextOverflow.ellipsis,style:const TextStyle(fontWeight:FontWeight.bold)),
 Text('${item.category.toUpperCase()}${item.releaseYear==null?'':' • ${item.releaseYear}'}',style:const TextStyle(color:Colors.white54,fontSize:11))]));
}

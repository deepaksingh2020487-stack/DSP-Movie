import 'package:flutter/material.dart'; import '../models/media_item.dart'; import '../services/media_service.dart'; import '../widgets/media_card.dart';
class WatchlistScreen extends StatelessWidget{const WatchlistScreen({super.key});@override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('My Watchlist')),
 body:FutureBuilder<List<MediaItem>>(future:MediaService().getFavorites(),builder:(context,s){
 if(s.connectionState==ConnectionState.waiting)return const Center(child:CircularProgressIndicator());
 if(s.hasError)return Center(child:Text('Error: ${s.error}'));final items=s.data??[];
 if(items.isEmpty)return const Center(child:Text('Your watchlist is empty.'));
 return GridView.builder(padding:const EdgeInsets.all(16),itemCount:items.length,gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,childAspectRatio:.62,crossAxisSpacing:12,mainAxisSpacing:12),itemBuilder:(_,i)=>MediaCard(item:items[i]));}));}

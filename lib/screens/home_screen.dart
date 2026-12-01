import 'package:flutter/material.dart';
import '../models/media_item.dart'; import '../services/auth_service.dart'; import '../services/media_service.dart';
import '../widgets/media_card.dart'; import 'admin_screen.dart'; import 'watchlist_screen.dart';
class HomeScreen extends StatefulWidget { const HomeScreen({super.key}); @override State<HomeScreen> createState()=>_HomeScreenState(); }
class _HomeScreenState extends State<HomeScreen>{
 String category='all'; late Future<List<MediaItem>> catalog; final cats=['all','movie','series','anime','music'];
 @override void initState(){super.initState();refresh();}
 void refresh()=>catalog=MediaService().getCatalog(category:category);
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('DSP MOVIES',style:TextStyle(fontWeight:FontWeight.w900,letterSpacing:1.2)),
 actions:[IconButton(icon:const Icon(Icons.bookmark_border),onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const WatchlistScreen()))),
 IconButton(icon:const Icon(Icons.admin_panel_settings_outlined),onPressed:()=>Navigator.push(context,MaterialPageRoute(builder:(_)=>const AdminScreen()))),
 IconButton(icon:const Icon(Icons.logout),onPressed:()=>AuthService().signOut())]),
 body:RefreshIndicator(onRefresh:()async=>setState(refresh),child:ListView(padding:const EdgeInsets.all(16),children:[
 Container(height:155,padding:const EdgeInsets.all(20),decoration:BoxDecoration(borderRadius:BorderRadius.circular(18),
 gradient:const LinearGradient(colors:[Color(0xFF7F0000),Color(0xFF171717)])),
 child:const Column(crossAxisAlignment:CrossAxisAlignment.start,mainAxisAlignment:MainAxisAlignment.end,children:[
 Text('YOUR ENTERTAINMENT HUB',style:TextStyle(color:Colors.white70,fontSize:11,letterSpacing:2)),
 SizedBox(height:8),Text('Movies. Series. Anime.',style:TextStyle(fontSize:24,fontWeight:FontWeight.bold)),
 Text('Discover something worth watching',style:TextStyle(color:Colors.white70))])),
 const SizedBox(height:18),SingleChildScrollView(scrollDirection:Axis.horizontal,child:Row(children:cats.map((c)=>Padding(padding:const EdgeInsets.only(right:8),
 child:ChoiceChip(label:Text(c.toUpperCase()),selected:category==c,onSelected:(_)=>setState(() { category = c; refresh(); })))).toList())),
 const SizedBox(height:18),FutureBuilder<List<MediaItem>>(future:catalog,builder:(context,s){
 if(s.connectionState==ConnectionState.waiting)return const Center(child:Padding(padding:EdgeInsets.all(40),child:CircularProgressIndicator()));
 if(s.hasError)return Text('Could not load catalog: ${s.error}'); final items=s.data??[];
 if(items.isEmpty)return const Padding(padding:EdgeInsets.all(30),child:Text('No published titles yet. Add licensed content from admin panel.'));
 return GridView.builder(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),itemCount:items.length,
 gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:2,childAspectRatio:.62,crossAxisSpacing:12,mainAxisSpacing:12),
 itemBuilder:(_,i)=>MediaCard(item:items[i]));})])));
}

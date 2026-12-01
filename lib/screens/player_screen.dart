import 'package:flutter/material.dart'; import 'package:video_player/video_player.dart';
class PlayerScreen extends StatefulWidget {final String title,url;const PlayerScreen({super.key,required this.title,required this.url});@override State<PlayerScreen> createState()=>_PlayerScreenState();}
class _PlayerScreenState extends State<PlayerScreen>{late final VideoPlayerController controller;String? error;
 @override void initState(){super.initState();controller=VideoPlayerController.networkUrl(Uri.parse(widget.url))
 ..initialize().then((_){if(mounted)setState((){});controller.play();}).catchError((e){if(mounted)setState(()=>error=e.toString());});}
 @override void dispose(){controller.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:Text(widget.title)),body:Center(child:error!=null?Padding(padding:const EdgeInsets.all(20),child:Text('Playback error: $error')):
 controller.value.isInitialized?AspectRatio(aspectRatio:controller.value.aspectRatio,child:Stack(alignment:Alignment.bottomCenter,children:[
 VideoPlayer(controller),VideoProgressIndicator(controller,allowScrubbing:true),
 Center(child:IconButton(iconSize:64,onPressed:()=>setState(()=>controller.value.isPlaying?controller.pause():controller.play()),
 icon:Icon(controller.value.isPlaying?Icons.pause_circle:Icons.play_circle,color:Colors.white)))])):const CircularProgressIndicator()));
}

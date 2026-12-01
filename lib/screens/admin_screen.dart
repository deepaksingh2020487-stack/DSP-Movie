import 'package:flutter/material.dart'; import 'package:supabase_flutter/supabase_flutter.dart'; import '../services/media_service.dart';
class AdminScreen extends StatefulWidget{const AdminScreen({super.key});@override State<AdminScreen> createState()=>_AdminScreenState();}
class _AdminScreenState extends State<AdminScreen>{
 final title=TextEditingController(),description=TextEditingController(),poster=TextEditingController(),video=TextEditingController(),year=TextEditingController();
 String category='movie';bool busy=false;String? message;
 Future<void> save()async{setState(() { busy = true; message = null; });try{
 await MediaService().addMedia(title:title.text.trim(),category:category,description:description.text.trim(),
 posterUrl:poster.text.trim().isEmpty?null:poster.text.trim(),videoUrl:video.text.trim().isEmpty?null:video.text.trim(),releaseYear:int.tryParse(year.text));
 message='Content added.';title.clear();description.clear();poster.clear();video.clear();year.clear();
 }catch(e){message='Could not save: $e';}if(mounted)setState(() { busy = false; });}
 @override void dispose(){title.dispose();description.dispose();poster.dispose();video.dispose();year.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>FutureBuilder(future:Supabase.instance.client.from('profiles').select('role').eq('id',Supabase.instance.client.auth.currentUser!.id).maybeSingle(),
 builder:(context,s){if(s.connectionState==ConnectionState.waiting)return const Scaffold(body:Center(child:CircularProgressIndicator()));
 final admin=s.data?['role']=='admin';return Scaffold(appBar:AppBar(title:const Text('Admin Dashboard')),
 body:!admin?const Center(child:Text('Admin access required. Project owner must grant the admin role.')):ListView(padding:const EdgeInsets.all(18),children:[
 const Text('Add licensed media',style:TextStyle(fontSize:22,fontWeight:FontWeight.bold)),const SizedBox(height:14),
 TextField(controller:title,decoration:const InputDecoration(labelText:'Title')),const SizedBox(height:10),
 DropdownButtonFormField<String>(value:category,decoration:const InputDecoration(labelText:'Category'),items:const ['movie','series','anime','music'].map((v)=>DropdownMenuItem(value:v,child:Text(v))).toList(),onChanged:(v)=>setState(() { category = v ?? 'movie'; })),
 const SizedBox(height:10),TextField(controller:description,maxLines:3,decoration:const InputDecoration(labelText:'Description')),
 const SizedBox(height:10),TextField(controller:poster,decoration:const InputDecoration(labelText:'Poster image URL')),
 const SizedBox(height:10),TextField(controller:video,decoration:const InputDecoration(labelText:'Licensed video URL')),
 const SizedBox(height:10),TextField(controller:year,keyboardType:TextInputType.number,decoration:const InputDecoration(labelText:'Release year')),
 const SizedBox(height:16),ElevatedButton(onPressed:busy?null:save,child:Text(busy?'Saving...':'ADD CONTENT')),
 if(message!=null)Padding(padding:const EdgeInsets.only(top:12),child:Text(message!))]));});
}

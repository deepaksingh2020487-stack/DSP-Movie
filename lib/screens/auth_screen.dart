import 'package:flutter/material.dart';
import '../services/auth_service.dart';
class AuthScreen extends StatefulWidget { const AuthScreen({super.key}); @override State<AuthScreen> createState()=>_AuthScreenState(); }
class _AuthScreenState extends State<AuthScreen> {
 final email=TextEditingController(),password=TextEditingController(); bool signup=false,busy=false; String? message;
 Future<void> submit() async {
  setState(() { busy = true; message = null; });
  try { if(signup){await AuthService().signUp(email.text.trim(),password.text); message='Account request sent. Check your email if confirmation is enabled.';}
   else{await AuthService().signIn(email.text.trim(),password.text);} }
  catch(e){message=e.toString();}
  if(mounted)setState(() { busy = false; });
 }
 @override void dispose(){email.dispose();password.dispose();super.dispose();}
 @override Widget build(BuildContext context)=>Scaffold(body:Center(child:SingleChildScrollView(padding:const EdgeInsets.all(24),
  child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:420),child:Column(crossAxisAlignment:CrossAxisAlignment.stretch,children:[
   const Icon(Icons.movie_filter,color:Colors.redAccent,size:70),const SizedBox(height:12),
   const Text('DSP MOVIES',textAlign:TextAlign.center,style:TextStyle(fontSize:28,fontWeight:FontWeight.w900,letterSpacing:2)),
   const SizedBox(height:30),Text(signup?'Create account':'Welcome back',style:const TextStyle(fontSize:22,fontWeight:FontWeight.bold)),
   const SizedBox(height:18),TextField(controller:email,keyboardType:TextInputType.emailAddress,decoration:const InputDecoration(labelText:'Email')),
   const SizedBox(height:12),TextField(controller:password,obscureText:true,decoration:const InputDecoration(labelText:'Password')),
   if(message!=null)Padding(padding:const EdgeInsets.only(top:12),child:Text(message!,style:const TextStyle(color:Colors.orangeAccent))),
   const SizedBox(height:20),ElevatedButton(onPressed:busy?null:submit,child:Text(busy?'Please wait...':signup?'Sign up':'Login')),
   TextButton(onPressed:()=>setState(() { signup = !signup; message = null; }),child:Text(signup?'Already registered? Login':'New here? Create account')),
  ])))));
}

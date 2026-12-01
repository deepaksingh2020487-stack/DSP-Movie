import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/theme.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment('SUPABASE_URL');
  const key = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
  if (url.isNotEmpty && key.isNotEmpty) {
    await Supabase.initialize(url: url, publishableKey: key);
  }
  runApp(const DspMoviesApp());
}
class DspMoviesApp extends StatelessWidget {
  const DspMoviesApp({super.key});
  @override
  Widget build(BuildContext context) {
    final configured = Supabase.instanceOrNull != null;
    return MaterialApp(
      debugShowCheckedModeBanner: false, title: 'DSP Movies',
      theme: buildDspTheme(),
      home: configured ? const AuthGate() : const SetupScreen(),
    );
  }
}
class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) => StreamBuilder(
    stream: Supabase.instance.client.auth.onAuthStateChange,
    builder: (context, snapshot) => Supabase.instance.client.auth.currentUser == null
      ? const AuthScreen() : const HomeScreen(),
  );
}
class SetupScreen extends StatelessWidget {
  const SetupScreen({super.key});
  @override
  Widget build(BuildContext context) => const Scaffold(body: Center(child: Padding(
    padding: EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(Icons.movie_creation_outlined, size: 64, color: Colors.redAccent),
      SizedBox(height: 16), Text('DSP Movies', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
      SizedBox(height: 12), Text('Supabase is not configured. Follow README.md and pass SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY using --dart-define.'),
    ]),
  )));
}

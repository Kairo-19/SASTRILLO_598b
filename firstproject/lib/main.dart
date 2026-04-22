import 'package:firstproject/screen/chat_screen.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Supabase.initialize(
      url: "https://gwnaveklhegiiytopqhc.supabase.co",
      anonKey:"eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imd3bmF2ZWtsaGVnaWl5dG9wcWhjIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzQzOTAwODYsImV4cCI6MjA4OTk2NjA4Nn0.8Mxsj5mblw0J7Za81oD94CXkJZ9a6DWih2SJfVidQpM",
    );
  } catch (e) {
    print('Supabase initialization error: $e');
  }

  runApp(const MyApp());  
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: ChatPage(username: 'Sastrillo'),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:us/presentation/headlines/headlines_viewmodel.dart';
import 'package:us/presentation/headlines/headlines_screen.dart';
import 'data/datasource/remote_data_source.dart';
import 'data/repo/headlines_repo.dart';


void main() {
  final remoteDataSource = HeadlinesRemoteDataSource();
  final repo = HeadlinesRepo(remoteDataSource);
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => HeadlinesViewModel(headlinesRepo: repo)..fetchHeadlines(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HeadlinesScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

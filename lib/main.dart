import 'package:flutter/material.dart';
import 'package:lesson30/app_dependencies.dart';
import 'package:lesson30/domain/usecase/get_user_info_use_case.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppDependencies.init();
  runApp(MyApp.fromDependencies());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.getUserInfoUseCase});

  factory MyApp.fromDependencies() {
    return MyApp(
      getUserInfoUseCase: AppDependencies.instance<GetUserInfoUseCase>(),
    );
  }

  final GetUserInfoUseCase getUserInfoUseCase;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lesson 30',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: HomePage(getUserInfoUseCase: getUserInfoUseCase),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.getUserInfoUseCase,
  });

  final GetUserInfoUseCase getUserInfoUseCase;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder(
        future: getUserInfoUseCase(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator.adaptive(
                backgroundColor: Colors.black,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          final data = snapshot.data;
          if (data == null) {
            return const Center(child: Text('No user data'));
          }

          return Center(
            child: Text(
              'Name: ${data.name}\nSurname: ${data.surname}\nImagePath: ${data.imagePath}',
              textAlign: TextAlign.center,
            ),
          );
        },
      ),
    );
  }
}

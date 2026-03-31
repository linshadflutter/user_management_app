import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:user_management_app/provider/provider.dart';
import 'package:user_management_app/screens/list_screen.dart';
import 'screens/login_screen.dart'; // or UserListScreen if needed

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final userProvider = UserProvider();
  await userProvider.loadUsers();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => userProvider),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'User Management App',

      
      home:LoginScreen(),

    
    );
  }
}
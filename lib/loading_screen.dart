import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:halal_food/loading_page.dart';
import 'package:halal_food/welcome_page.dart';
import 'package:halal_food/home_page.dart';

@RoutePage()
class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  Future<void> _loadData() async {
    await Future.delayed(const Duration(seconds: 4));
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: _loadData(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingPage();
        } else if (GetStorage().read('new_user') ?? true) {
          return WelcomePage();
        } else {
          return HomePage();
        }
      },
    );
  }
}
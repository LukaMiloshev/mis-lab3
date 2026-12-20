import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import '../screens/meal_detail_screen.dart';
import 'api_service.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class NotificationService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> init() async {
    await _messaging.requestPermission();
    final token = await _messaging.getToken();
    debugPrint('FCM token: $token');

    // апликацијата е во позадина, корисникот допира на нотификацијата
    FirebaseMessaging.onMessageOpenedApp.listen((_) => _openRandomRecipe());

    // апликацијата била затворена, па се отвора од нотификацијата
    final initial = await _messaging.getInitialMessage();
    if (initial != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _openRandomRecipe());
    }
  }

  Future<void> _openRandomRecipe() async {
    final meal = await ApiService().getRandomMeal();
    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (_) => MealDetailScreen(mealId: meal.id)),
    );
  }
}
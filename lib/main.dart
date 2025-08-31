import 'package:firebase_auth_project/injection.dart';
import 'package:firebase_auth_project/presentation/core/app_widget.dart';
import 'package:firebase_auth_project/presentation/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

void main() {
  try {
    configureInjection(Environment.prod);
    print('Injection configured ');

    getIt.registerSingleton<AppRouter>(AppRouter());
    runApp(const AppWidget());
  } catch (e) {
    print('Error in main file:$e');
  }
}

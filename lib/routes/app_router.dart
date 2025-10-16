import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:frontkudos/views/auth/signup_view.dart';
import 'package:frontkudos/views/auth/password_view.dart';
import 'package:frontkudos/views/home/home_view.dart';
import 'package:frontkudos/views/habits/create_habit_view.dart';
import 'package:frontkudos/views/habits/edit_habit_view.dart';
import 'package:frontkudos/views/habits/delete_habit_view.dart';
import 'package:frontkudos/models/habit.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) => '/signup',
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpView(),
      routes: [
        GoRoute(
          path: 'password',
          builder: (context, state) => const PasswordView(),
        ),
      ],
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeView(),
    ),
    GoRoute(
      path: '/habits/create',
      builder: (context, state) => const CreateHabitView(),
    ),
    GoRoute(
      path: '/habits/edit',
      builder: (context, state) => EditHabitView(
        habit: state.extra as Habit,
      ),
    ),
    GoRoute(
      path: '/habits/delete',
      builder: (context, state) => const DeleteHabitView(),
    ),
  ],
);
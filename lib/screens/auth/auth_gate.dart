import 'package:flutter/material.dart';

import 'package:gift_box/core/app_scope.dart';

import 'package:gift_box/core/theme/app_colors.dart';

import 'package:gift_box/screens/auth/login_screen.dart';

import 'package:gift_box/screens/main/main_shell_screen.dart';

import 'package:gift_box/screens/parent/parent_shell_screen.dart';



class AuthGate extends StatelessWidget {

  const AuthGate({super.key});



  @override

  Widget build(BuildContext context) {

    final controller = AppScope.of(context);



    if (controller.isRestoringSession) {

      return Scaffold(

        backgroundColor: AppColors.background,

        body: Center(

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              Icon(

                Icons.card_giftcard_rounded,

                size: 96,

                color: AppColors.neonPurple,

              ),

              const SizedBox(height: 24),

              const CircularProgressIndicator(color: AppColors.neonPurple),

              const SizedBox(height: 16),

              Text(

                'GiftBox',

                style: Theme.of(context).textTheme.titleLarge,

              ),

            ],

          ),

        ),

      );

    }



    if (controller.isParentLoggedIn) {

      return const ParentShellScreen();

    }



    if (controller.loggedInChild != null) {

      return const MainShellScreen();

    }



    return const LoginScreen();

  }

}



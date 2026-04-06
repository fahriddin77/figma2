import 'package:figma2/features/auth/view/%20login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_cubit.dart';
import 'signup_page.dart';


class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: const AuthView(),
    );
  }
}

class AuthView extends StatelessWidget {
  const AuthView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: BlocBuilder<AuthCubit, bool>(
        builder: (context, isLogin) {
          return Stack(
            children: [
              Positioned(
                top: -20,
                left: -20,
                child: Opacity(
                  opacity: 0.25,
                  
                ),
              ),
              Positioned(
                top: 60,
                right: -20,
                child: Opacity(
                  opacity: 0.25,
                  
                ),
              ),
              Positioned(
                bottom: 40,
                left: -10,
                child: Opacity(
                  opacity: 0.25,
                 
                ),
              ),
              Positioned(
                bottom: 80,
                right: -15,
                child: Opacity(
                  opacity: 0.25,
                
                ),
              ),
              isLogin
                  ? LoginPage(onTap: () => context.read<AuthCubit>().toggle())
                  : SignUpPage(onTap: () => context.read<AuthCubit>().toggle()),
            ],
          );
        },
      ),
    );
  }
}
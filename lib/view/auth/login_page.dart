import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sign_bloc/colors/pallet.dart';
import 'package:sign_bloc/widgets/auth/loginpagewidget.dart';

import '../../bloc/authentication_bloc.dart';
//port '../../colors/pallet.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      body: BlocConsumer<AuthenticationBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthenticationFailure) {
            final snackBar = SnackBar(
              content: Text(state.error),
              backgroundColor: Colors.red,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          }
          if (state is AuthenticationSuccess) {
            final snackBar = SnackBar(
              content: Text(state.toString()),
              backgroundColor: Colors.red,
            );
            ScaffoldMessenger.of(context).showSnackBar(snackBar);
          } else {}
        },
        builder: (BuildContext context, AuthState state) { 
          if (state is AuthenticationLoading) {
            log("chakkaaaaa");
            return Row(
              children: [
                Center(
                  child: CircularProgressIndicator(
                    color: Pallete.gradient3,
                  ),
                ),
                Text("data")
              ],
            );
          }
          return Container(
          //color:  Color(0xFF000000),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/img/bmw_i8_2018_4k.jpg'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Color.fromRGBO(0, 0, 0, 0.5), // same as black.withOpacity(0.5)
                BlendMode.darken,
              ),
            ),
          ),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Sign in.',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 50,
                ),
              ),
              const SizedBox(height: 50),
              SocialButton(
                iconPath: 'assets/img/google.png',
                label: "Sign in with Google",
              ),
              SizedBox(height: 20),
              SocialButton(
                iconPath: 'assets/img/Facebook_logo_(square).png',
                label: "Sign in with Sanush",
              ),
              SizedBox(height: 30),
              Text("or", style: TextStyle(color: Colors.white, fontSize: 25)),
              SizedBox(height: 30),
              LoginPageController(
                controller: usernameController,
                hinttext: "Username",
              ),
              SizedBox(height: 20),
              LoginPageController(
                controller: passwordController,
                hinttext: "Password",
              ),
              SizedBox(height: 40),
              SignIn(
                onPressed: () {
                  context.read<AuthenticationBloc>().add(
                    LoginButtonPressed(
                      username: usernameController.text.trim(),
                      password: passwordController.text.trim(),
                    ),
                  );
                },
              ),
            ],
          ),
        );
        }
      ),
    );
  }
}

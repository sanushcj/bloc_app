import 'package:flutter/material.dart';
import 'package:sign_bloc/colors/pallet.dart';
import 'package:sign_bloc/widgets/auth/loginpagewidget.dart';
//port '../../colors/pallet.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController();
    final passwordController = TextEditingController();

    return Scaffold(
      body: Container(
        //color:  Color(0xFF000000),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('img/bmw_i8_2018_4k.jpg'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Color.fromRGBO(0, 0, 0, 0.5), // same as black.withOpacity(0.5)
              BlendMode.darken,
            ),
          ),
        ),
        child: Container(
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width/3.5,
          margin: EdgeInsets.only(
            left: MediaQuery.of(context).size.width / 3,
            right: MediaQuery.of(context).size.width / 3,
            top: MediaQuery.of(context).size.height / 6,
            bottom: MediaQuery.of(context).size.height / 6,
          ),
          color: Pallete.backgroundColor.withOpacity( 0.7),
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
                iconPath: 'img/google.png',
                label: "Sign in with Google",
              ),
              SizedBox(height: 20),
              SocialButton(
                iconPath: 'img/Facebook_logo_(square).png',
                label: "Sign in with facebook",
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
              SignIn(),
            ],
          ),
        ),
      ),
    );
  }
}

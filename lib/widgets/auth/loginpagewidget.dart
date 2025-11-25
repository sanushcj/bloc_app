import 'package:flutter/material.dart';
import '../../colors/pallet.dart';

class LoginPageController extends StatelessWidget {
  const LoginPageController({
    super.key,
    required this.hinttext,
    required this.controller,
  });

  final String hinttext;

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: MediaQuery.of(context).size.width / 1.5,
      ),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          filled: true,
          // ignore: deprecated_member_use
          fillColor: const Color.fromARGB(255, 51, 43, 37).withOpacity(0.3),

          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
            borderSide: BorderSide(width: 30, color: Pallete.whiteColor),
            gapPadding: 10,
          ),
          focusColor: Pallete.whiteColor,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Pallete.whiteColor, width: 2),
          ),
          hintText: hinttext,
          hintStyle: TextStyle(color: Colors.white),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue, width: 2),
          ),
        ),
        style: TextStyle(color: Colors.white),
      ),
    );
  }
}

class SignIn extends StatelessWidget {
  const SignIn({super.key, required this.onPressed});

final  VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height / 15,
      width: MediaQuery.of(context).size.width / 1.5,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Pallete.gradient1, Pallete.gradient2, Pallete.gradient3],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
        borderRadius: BorderRadius.circular(7),
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          fixedSize: const Size(395, 55),
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
        child: const Text(
          'Sign in',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 17),
        ),
      ),
    );
  }
}

class SocialButton extends StatelessWidget {
  final String iconPath;
  final String label;
  final double horizontalPadding;
  const SocialButton({
    super.key,
    required this.iconPath,
    required this.label,
    this.horizontalPadding = 100,
  });

  @override
  Widget build(BuildContext context) {
    // print("hiiii");
    return Flexible(
      flex: 1,
      child: SizedBox(
        height: MediaQuery.of(context).size.height / 15,
        width: MediaQuery.of(context).size.width/2,
        //height: 1,

        child: TextButton.icon(
          onPressed: () {
         //   print("button_workeddd");
          },
          icon: Image(image: AssetImage(iconPath), height: 30, width: 30),
          label: Text(
            label,
            style: const TextStyle(color: Pallete.whiteColor, fontSize: 17),
          ),
          style: ButtonStyle(
            backgroundColor: WidgetStateProperty.all(Pallete.borderColor),
          ),
        ),
      ),
    );
  }
}

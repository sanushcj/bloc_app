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
        maxWidth: 
        MediaQuery.of(context).size.width / 4,
      ),
      child: TextField(

        controller: controller,
        decoration: InputDecoration(  
          filled: true,
          fillColor: const Color.fromARGB(255, 241, 195, 163).withOpacity(  0.3),
          
          border: OutlineInputBorder( borderRadius: BorderRadius.all( Radius.circular(10.0),), borderSide: BorderSide(width: 30)  ,gapPadding: 10),

          hintText: hinttext,
          hintStyle: TextStyle(color: Colors.white),
        ),
        style: TextStyle(color: Colors.white,
      ),)
    );
  }
}



class SignIn extends StatelessWidget {
  const SignIn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Pallete.gradient1,
            Pallete.gradient2,
            Pallete.gradient3,
          ],
          begin: Alignment.bottomLeft,
          end: Alignment.topRight,
        ),
        borderRadius: BorderRadius.circular(7),
      ),
      child: ElevatedButton(
        onPressed: () {},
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
    return TextButton.icon(
      onPressed: () {},
      icon: Image(width: 30,
        image: AssetImage(iconPath),
      ),
      label: Text(
        label,
        style: const TextStyle(
          color: Pallete.whiteColor,
          fontSize: 17,
        ),
      ),
      style: TextButton.styleFrom(
        backgroundColor: Pallete.borderColor.withOpacity( 0.3),
        padding: EdgeInsets.symmetric(vertical: 30, horizontal: horizontalPadding),
        shape: RoundedRectangleBorder(
          side: const BorderSide(
            color: Pallete.borderColor,
            width: 3,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

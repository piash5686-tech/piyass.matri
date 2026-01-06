import 'package:flutter/material.dart';
import 'package:my_project_two/ui/widgets/screen_background.dart';

import 'forget_passworod_pin_verify_OTP.dart';

class SingUpScreen extends StatelessWidget {
  const SingUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ScreenBackground(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 100,
                ),
                Text(
                  "Join With Us ",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(
                  height: 10,
                ),

                TextFormField(
                  decoration: InputDecoration(hintText: 'Email'),
                ),
                const SizedBox(
                  height: 15,
                ),
                TextFormField(
                  decoration: InputDecoration(hintText: 'First Name'),
                ),
                const SizedBox(
                  height: 15,
                ),
                TextFormField(
                  decoration: InputDecoration(hintText: 'Last Name '),
                ),
                const SizedBox(
                  height: 15,
                ),
                TextFormField(
                  decoration: InputDecoration(hintText: 'Mobile'),
                ),
                const SizedBox(
                  height: 15,
                ),
                TextFormField(
                  decoration: InputDecoration(hintText: 'pasword'),
                ),
                const SizedBox(
                  height: 15,
                ),
                FilledButton(
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => ForgetPasswordPinVerify()));
                    },
                    child: Icon(Icons.arrow_circle_right_outlined)),
                const SizedBox(
                  height: 35,
                ),
                Center(
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Have account ?",
                          children: [
                            TextSpan(
                                text: 'Sign in',
                                style: TextStyle(
                                  color: Colors.green,
                                ))
                          ],
                          style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          )),
    );
  }
}

class ForgetPassworodPinVerifyOtp {
}

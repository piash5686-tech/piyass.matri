import 'package:flutter/material.dart';
import 'package:my_project_two/ui/widgets/screen_background.dart';

import 'forget_passworod_pin_verify_OTP.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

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
                  height: 190,
                ),
                Text(
                  "Set password",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "Minimum length password 8 character with Latter and number combination",
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: Colors.grey),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormField(
                  decoration: InputDecoration(hintText: 'password'),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextFormField(
                  decoration: InputDecoration(hintText: 'password confirm'),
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
                    child: Icon(Icons.arrow_circle_right_outlined,)),
                const SizedBox(
                  height: 35,
                ),
                Center(
                  child: Column(
                    children: [
                      RichText(
                        text: TextSpan(
                          text: "Already have an an account ?",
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

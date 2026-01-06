import 'package:flutter/material.dart';
import 'package:my_project_two/ui/widgets/screen_background.dart';

import 'forget_passworod_pin_verify_OTP.dart';

class ForgetPasswordEmailVerify extends StatelessWidget {
  const ForgetPasswordEmailVerify({super.key});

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
              "Your Email Address",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              "A 6 digits OTP will be sent to your eamil address",
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: Colors.grey),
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

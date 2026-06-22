import 'package:flutter/material.dart';
import 'package:flutter_application_1/custom/bottomnavigation.dart';

import 'package:flutter_application_1/service/googleservice.dart';

final Googleservice googleservice = Googleservice();
Widget googleButton(BuildContext context) {
  return InkWell(
    onTap: () async {
      final data = await googleservice.signInWithGoogle();
      if (data == null) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (context) => Bottomnavigation()),
        );
      }
    },
    child: Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset("assets/huh.jpg", height: 24),
          SizedBox(width: 10),
          Text(
            "Sign in with Google",
            style: TextStyle(
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}

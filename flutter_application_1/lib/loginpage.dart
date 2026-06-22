import 'package:flutter/material.dart';
import 'package:flutter_application_1/adminui.dart';
import 'package:flutter_application_1/custom/bottomnavigation.dart';
import 'package:flutter_application_1/custom/googlecustom.dart';
import 'package:flutter_application_1/service/googleservice.dart';
import 'package:flutter_application_1/services.dart';
import 'package:google_fonts/google_fonts.dart';

class Loginpage extends StatelessWidget {
  final Authservice authservice = Authservice();
  final Googleservice googleservice=Googleservice();
  Loginpage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController name = TextEditingController();
    final TextEditingController email = TextEditingController();
    final TextEditingController password = TextEditingController();
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              Color.fromARGB(255, 0, 4, 78),
              Color.fromARGB(255, 0, 0, 0),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                height: 200,
                width: 200,

                child: Image.asset("assets/hishamnkd.png"),
              ),
              Text(
                "Hello Again!",
                style: GoogleFonts.aBeeZee(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Welcome Back You’ve Been Missed!",
                style: GoogleFonts.amiri(color: Colors.white),
              ),
              Container(
                height: 240,
                width: 290,

                child: Column(
                  children: [
                    Padding(padding: EdgeInsetsGeometry.all(10)),
                    TextFormField(
                      controller: name,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                      decoration: InputDecoration(
                        hintText: "Name",
                        hintStyle: TextStyle(
                          color: const Color.fromARGB(179, 255, 255, 255),
                        ),

                        prefixIcon: Icon(
                          Icons.person,
                          color: const Color.fromARGB(179, 212, 212, 212),
                        ),

                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          0,
                          0,
                          0,
                        ).withOpacity(0.1),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 243, 243, 243),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: email,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                      decoration: InputDecoration(
                        hintText: "Email",
                        hintStyle: TextStyle(
                          color: const Color.fromRGBO(255, 255, 255, 0.702),
                        ),

                        prefixIcon: Icon(
                          Icons.lock,
                          color: const Color.fromARGB(179, 255, 255, 255),
                        ),

                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          0,
                          0,
                          0,
                        ).withOpacity(0.1),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextFormField(
                      controller: password,
                      style: TextStyle(
                        color: const Color.fromARGB(255, 255, 255, 255),
                      ),
                      decoration: InputDecoration(
                        hintText: "Password",

                        hintStyle: TextStyle(
                          color: const Color.fromRGBO(255, 255, 255, 0.702),
                        ),
                        prefixIcon: Icon(
                          Icons.email,
                          color: const Color.fromARGB(179, 255, 255, 255),
                        ),

                        filled: true,
                        fillColor: const Color.fromARGB(
                          255,
                          0,
                          0,
                          0,
                        ).withOpacity(0.1),

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide.none,
                        ),

                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 0, 0, 0),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 200,
                height: 50,
                padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color.fromARGB(255, 0, 4, 78),
                      Color.fromARGB(255, 0, 0, 0),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: ElevatedButton(
                  onPressed: () async {
                    final user = await authservice.login(
                      email.text,
                      password.text,
                    );
                    if (user == null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Bottomnavigation(),
                        ),
                      );
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("login Sucesssful")),
                      );
                    } else {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text("$user")));
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(0, 59, 15, 15),
                    shadowColor: const Color.fromARGB(0, 0, 13, 255),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "Login",
                    style: TextStyle(
                      color: const Color.fromARGB(255, 255, 255, 255),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                   Navigator.push(
                     context,
                 MaterialPageRoute(builder: (context) => Adminpage()),
                  );
                },
                child: Text("Admin?"),
              ),

              SizedBox(height: 10),
              Column(children: [googleButton(context)]),
              SizedBox(height: 10),
              TextButton(onPressed: () {

                 







                
              }, child: Text("Create An Account?")),
              SizedBox(height: 330),
            ],
          ),
        ),
      ),
    );
  }
}

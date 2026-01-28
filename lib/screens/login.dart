import 'package:flutter/material.dart';
import 'package:mobile_app_sonoiki_michael_bhu_24_04_05_0134/screens/forget_password.dart';
import 'package:mobile_app_sonoiki_michael_bhu_24_04_05_0134/screens/register.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text('Sign In'),
          foregroundColor: Colors.white,
          backgroundColor: Colors.red,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              Center(
                child: Image.asset(
                  'assets/images/images.png',
                  width: 500,
                  height: 200,
                  fit: BoxFit.contain,
                ),
              ),


              const SizedBox(height: 10),
              Form(
                  child: Column(
                    children: [
                      TextFormField(
                        keyboardType: TextInputType.emailAddress,
                        decoration: InputDecoration(
                            labelText: 'Email',
                            hintText: 'Enter email',
                            prefixIcon: Icon(Icons.email),
                            border: OutlineInputBorder()
                        ),
                        onChanged: (String value) {

                        },
                        validator: (value) {
                          return value!.isEmpty ? 'Please enter email' : null;
                        },
                      ),

                      SizedBox(height: 30),
                      TextFormField(
                        keyboardType: TextInputType.visiblePassword,
                        decoration: InputDecoration(
                            labelText: 'Password',
                            hintText: 'Enter password',
                            prefixIcon: Icon(Icons.password),
                            border: OutlineInputBorder()
                        ),
                        onChanged: (String value) {

                        },
                        validator: (value) {
                          return value!.isEmpty ? 'Please enter password' : null;
                        },
                      ),

                    ],
                  )
              ),

              const SizedBox(height: 15),

              Center(
                child: SizedBox(
                  width: 500,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text("Sign in"),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: InkWell(
                  onTap: (){
                    Navigator.push(
                      context, MaterialPageRoute(
                        builder: (context) => Register()
                    ),);
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Don't have an account? ",
                        style: TextStyle(
                          fontSize: 15
                        ),
                      ),
                      Text(
                        "Register",
                        style: TextStyle(
                          decoration:
                          TextDecoration.underline,
                          color: Colors.deepPurple,
                          fontSize: 15,
                        ),
                      ),
                    ]
                  )
                ),
              ),
              const SizedBox(height: 10),

              Center(
                child: InkWell(
                  onTap: (){
                    Navigator.push(
                      context, MaterialPageRoute(
                        builder: (context) => ForgotPassword()
                    ),);
                  },
                  child: Text(
                    "Forgot Password?",
                    style: TextStyle(
                      color: Colors.deepPurple,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              Center(
                child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                    'assets/images/icons8-twitter-logo-48.png',
                    width: 60,
                    height: 50,
                    fit: BoxFit.contain,
                    ),
                    Image.asset(
                      'assets/images/icons8-linkedin-logo-48.png',
                      width: 60,
                      height: 50,
                      fit: BoxFit.contain,
                    ),
                    Image.asset(
                      'assets/images/icons8-facebook-logo-48.png',
                      width: 60,
                      height: 50,
                      fit: BoxFit.contain,
                    ),
                  ]
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
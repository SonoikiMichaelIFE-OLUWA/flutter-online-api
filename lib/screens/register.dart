import 'package:flutter/material.dart';
import 'package:mobile_app_sonoiki_michael_bhu_24_04_05_0134/screens/login.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register'),
        foregroundColor: Colors.white,
        backgroundColor: Colors.red,
    ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // TOP IMAGE
              Center(
                child: Image.asset(
                  'assets/images/red-rubber-stamp-in-grungy-look-white-background-R26GJ4.jpg',
                  width: 500,
                  height: 150,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 10),

              // TITLE
              Center(
                child: const Text(
                  "Register your account",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Form(
                  child: Column(
                    children: [
                      TextFormField(
                        keyboardType: TextInputType.name,
                        decoration: InputDecoration(
                            labelText: 'Full name',
                            hintText: 'Full name',
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder()
                        ),
                        onChanged: (String value) {

                        },
                        validator: (value) {
                          return value!.isEmpty ? 'Please enter password' : null;
                        },
                      ),

                      SizedBox(height: 30),
                      TextFormField(
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                            labelText: 'Phone number',
                            hintText: 'Phone number',
                            prefixIcon: Icon(Icons.phone),
                            border: OutlineInputBorder()
                        ),
                        onChanged: (String value) {

                        },
                        validator: (value) {
                          return value!.isEmpty ? 'Please enter password' : null;
                        },
                      ),

                      SizedBox(height: 30),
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

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text("Submit"),
                ),
              ),

              const SizedBox(height: 10),

              Row(
                children: [
                  Text(
                    "By clicking Submit, I agree with the ",
                    style: TextStyle(fontSize: 14),
                  ),
                  Text(
                    "Terms of Service ",
                    style: TextStyle(fontSize: 14,
                        decoration: TextDecoration.underline),
                  ),
                  Text(
                    "and",
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),

              Row(
                children: [
                  Text(
                    "Privacy Policy",
                    style: TextStyle(fontSize: 14,
                        decoration: TextDecoration.underline),
                  )
                ],
              ),

              const SizedBox(height: 7),

              Center(
                child: InkWell(
                  onTap: (){
                    Navigator.push(
                      context, MaterialPageRoute(
                        builder: (context) => Login()
                    ),);
                  },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account? ",
                            style: TextStyle(
                                fontSize: 15
                            ),
                          ),
                          Text(
                            "Login",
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
              const SizedBox(height: 15),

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
                // const SizedBox(height: 20),
              )
            ],
          ),
        ),
      ),
    );
  }
}
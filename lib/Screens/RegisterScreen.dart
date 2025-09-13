import 'package:flutter/material.dart';
import 'package:flutter_application_2/Screens/loginScreen.dart';

class RegisterScreen extends StatefulWidget {
  @override
  State<RegisterScreen> createState() {
    return RegisterApp();
  }
}

class RegisterApp extends State<RegisterScreen> {

  final signupkey = GlobalKey<FormState>();
  final TextEditingController _namecontroller = TextEditingController();
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _phonecontroller = TextEditingController();
  final TextEditingController _passwrodcontroller = TextEditingController();
  final TextEditingController _cpasscontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true, // ✅ Ensures body resizes on keyboard open
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(right: 15, left: 15),
          child: ListView( // ✅ ListView makes the screen scrollable
            children: [
              Container(
                margin: EdgeInsets.only(top: 80),
                child: Image.asset("assets/images/freed.png"), // ✅ Removed ../
              ),
              Container(
                child: Form(
                  key:signupkey,
                  child: Column(
                    children: [
                      Container(
                        child: TextFormField(
                          controller:_namecontroller,
                          decoration: InputDecoration(
                            hintText: "Enter name",
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "please enter name";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        child: TextFormField(
                          controller:_emailcontroller,
                          decoration: InputDecoration(
                            hintText: "Enter Email",
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "please enter email";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        child: TextFormField(
                          controller:_phonecontroller,
                          decoration: InputDecoration(
                            hintText: "Enter Phone",
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "please enter number";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        child: TextFormField(
                          controller:_passwrodcontroller,
                          decoration: InputDecoration(
                            hintText: "Enter Password",
                            prefixIcon: Icon(Icons.person),
                            suffixIcon: Icon(Icons.visibility),
                            border: OutlineInputBorder(),
                          ),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "please enter password";
                            }
                            return null;
                          },
                        ),
                      ),
                      SizedBox(height: 20),
                      Container(
                        child: TextFormField(
                          controller:_cpasscontroller,
                          decoration: InputDecoration(
                            hintText: "Enter Conform password",
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "please enter conform password";
                            }
                            return null;
                          },
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(top: 20),
                        height: 45,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if(signupkey.currentState?.validate() ?? true ){

                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("form submitted"),backgroundColor:Colors.green,));
                            }
                            else{
                                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("please fill fields"),backgroundColor:Colors.red,));
                            }
                          },
                        
                          child: Text(
                            "Login",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 15),
                      Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text("Already Have An Account?"),
                            GestureDetector(
                              child: GestureDetector(
                                onTap:(){
                                  Navigator.push(context,MaterialPageRoute(builder:(context) => loginScreen()));
                                },
                                child: Text(
                                  "SignIn",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

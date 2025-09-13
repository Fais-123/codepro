import 'package:flutter/material.dart';

class ResetScreen extends StatefulWidget {
  @override
  State<ResetScreen> createState() {
    return ResetApp();
  }
}

class ResetApp extends State<ResetScreen> {
  final resetkey = GlobalKey<FormState>();
  final TextEditingController _codecontroller = TextEditingController();
  final TextEditingController _passcontroller = TextEditingController();
  final TextEditingController _cpasscontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
        padding: EdgeInsets.only(right: 15, left: 15),
        child: ListView(
          children: [
            Container(
              margin: EdgeInsets.only(top: 200),
              child: Image.asset("../assets/images/freed.png"),
            ),
            Container(
              child: Form(
                  key: resetkey,
                  child: Column(
                    children: [
                      Container(
                        child: TextFormField(
                          controller: _codecontroller,
                          decoration: InputDecoration(
                              hintText: "Enter code",
                              prefixIcon: Icon(Icons.person),
                              border: OutlineInputBorder()),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "please enter verifycode";
                            }
                            return null;
                          },
                        ),
                      ),
                      Container(
                        child: TextFormField(
                          controller: _passcontroller,
                          decoration: InputDecoration(
                              hintText: "Enter new password",
                              prefixIcon: Icon(Icons.person),
                              border: OutlineInputBorder()),
                          validator: (val) {
                            if (val == null || val.isEmpty) {
                              return "please enter password";
                            }
                            return null;
                          },
                        ),
                      ),
                      Container(
                        child: TextFormField(
                          controller: _cpasscontroller,
                          decoration: InputDecoration(
                              hintText: "Enter conform new password",
                              prefixIcon: Icon(Icons.person),
                              border: OutlineInputBorder()),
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
                            if (resetkey.currentState?.validate() ?? true) {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content: Text("reset password successfully"),
                                backgroundColor: Colors.green,
                              ));
                            } else {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content: Text("please fill fields"),
                                backgroundColor: Colors.red,
                              ));
                            }
                          },
                          child: Text(
                            "Reset Password",
                            style: TextStyle(color: Colors.white),
                          ),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10))),
                        ),
                      ),
                    ],
                  )),
            )
          ],
        ),
      )),
    );
  }
}

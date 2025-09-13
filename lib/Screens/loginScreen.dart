import 'package:flutter/material.dart';
import 'package:flutter_application_2/Screens/ForgotScreen.dart';
import 'package:flutter_application_2/Screens/RegisterScreen.dart';

class loginScreen extends StatefulWidget {
  @override
  State<loginScreen> createState() {
    return loginApp();
  }
}

class loginApp extends State<loginScreen> {

  final signinkey = GlobalKey<FormState>();
  final TextEditingController _emailcontroller = TextEditingController();
  final TextEditingController _passwrodcontroller = TextEditingController();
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
                key:signinkey,
                  child: Column(
                children: [

                  Container(
                    child:TextFormField(
                      controller:_emailcontroller,

                      decoration:InputDecoration(

                        hintText:"Enter Email",
                        prefixIcon:Icon(Icons.person),
                        border:OutlineInputBorder()
                      ),
                      validator:(val){

                        if(val == null || val.isEmpty){

                          return "please enter email";
                        }
                        return null;
                      },
                    ),
                  ),
                  SizedBox(height:20,),
                    Container(
                    child:TextFormField(

                      controller:_passwrodcontroller,

                      decoration:InputDecoration(

                        hintText:"Enter Password",
                        prefixIcon:Icon(Icons.person),
                        border:OutlineInputBorder(),
                        suffixIcon:Icon(Icons.visibility)
                        
                      ),
                      validator:(val){

                        if(val == null || val.isEmpty){

                          return "please enter Password";
                        }
                        return null;
                      },
                    ),
                  ),
                  Container(
                    width:double.infinity,
                    margin:EdgeInsets.only(top:10),

                    child:Column(
                      crossAxisAlignment:CrossAxisAlignment.end,
                      children: [
                        GestureDetector(onTap:(){
                          Navigator.push(context,MaterialPageRoute(builder:(context) => ForgotScreen()));
                        }, child: Text("forgot password",style:TextStyle(color:Colors.red,fontWeight:FontWeight.bold),))
                      ],
                    ),
                  ),

                  Container(
                    margin:EdgeInsets.only(top:20),
                    height:45,
                    width:double.infinity,

                    child:ElevatedButton(onPressed:(){

                       if(signinkey.currentState?.validate() ?? true ){

                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("form submitted"),backgroundColor:Colors.green,));
                            }
                            else{
                                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("please fill fields"),backgroundColor:Colors.red,));
                            }
                    }, child:Text("Login",style:TextStyle(color:Colors.white),),style:ElevatedButton.styleFrom(backgroundColor:Colors.red,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(10))),),
                  ),
                  SizedBox(height:15,),

                  Center(


                    child:Row(
                      mainAxisSize:MainAxisSize.min,
                      children: [

                        Text("Dont Have An Account?"),
                        GestureDetector(onTap:(){

                          Navigator.push(context,MaterialPageRoute(builder:(context) => RegisterScreen()));

                          

                        }, child: Text("Signup",style:TextStyle(color:Colors.red,fontWeight:FontWeight.bold),))

                      ],
                    ),
                  )
                



                ],
              )),
            )
          ],
        ),
      )),
    );
  }
}

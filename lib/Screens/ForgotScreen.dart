import 'package:flutter/material.dart';

class ForgotScreen extends StatefulWidget {
  @override
  State<ForgotScreen> createState() {
    return ForgotApp();
  }
}

class ForgotApp extends State<ForgotScreen> {

  final forgotkey = GlobalKey<FormState>();
  final TextEditingController _emailcontroller = TextEditingController();

  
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
                key:forgotkey,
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
                  Container(
                    margin:EdgeInsets.only(top:20),
                    height:45,
                    width:double.infinity,

                    child:ElevatedButton(onPressed:(){

                         if(forgotkey.currentState?.validate() ?? true ){

                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("form submitted"),backgroundColor:Colors.green,));
                            }
                            else{
                                 ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text("please fill fields"),backgroundColor:Colors.red,));
                            }

                      

                    }, child:Text("Forgot Password",style:TextStyle(color:Colors.white),),style:ElevatedButton.styleFrom(backgroundColor:Colors.red,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(10))),),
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

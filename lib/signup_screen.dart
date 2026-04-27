import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {


  final signupkey=GlobalKey<FormState>();
  bool isObscure=true;
  bool isObscure1=true;

  @override
  Widget build(BuildContext context) {
    return Scaffold (appBar: AppBar(
      backgroundColor: Colors.deepOrangeAccent,
      foregroundColor: Colors.black,
      title: Text("WINZ",style: TextStyle
        (fontWeight: FontWeight.bold,fontSize: 30),),
      centerTitle: true,

    ),

        backgroundColor: Colors.black,
        body:Padding(padding: EdgeInsets.all(15),
            child:  SingleChildScrollView(
              child: Column(
                  spacing: 15,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 10,
                      children: [
                        Expanded(
                          child: TextFormField(
                            style: TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(7)),
                              hintText: "First name",hintStyle: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        Expanded(
                          child: TextFormField(
                              style: TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(7)
                                ),
                                hintText: "Last name",
                                hintStyle: TextStyle(color: Colors.white),


                              )
                          ),
                        ),
                      ],
                    ),TextFormField(
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(7)
                        ),
                        hintText: "Email",
                        hintStyle: TextStyle(color: Colors.white),

                        prefixIcon:Icon(Icons.email,color: Colors.white),
                      ),
                    ),
                    TextFormField(
                      style: TextStyle(color: Colors.white),
                      obscureText: isObscure,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius:BorderRadius.circular(7)
                        ),
                        hintText: "enter password",
                        hintStyle: TextStyle(color: Colors.white),

                        prefixIcon: Icon(Icons.security,color: Colors.white),
                        suffixIcon: IconButton(onPressed:(){
                          setState(() {
                            isObscure=!isObscure;
                          });
                        },icon: Icon(isObscure?Icons.visibility:Icons.visibility_off)),
                      ),
                    ),
                    TextFormField(
                      style: TextStyle(color: Colors.white),
                      obscureText: isObscure1,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(borderRadius:BorderRadius.circular(7)
                        ),
                        hintText: "confirm password",
                        hintStyle: TextStyle(color: Colors.white),


                        prefix: Icon(Icons.security,color: Colors.white),
                        suffixIcon: IconButton(onPressed:(){
                          setState(() {
                            isObscure1=!isObscure1;
                          });
                        },icon: Icon(isObscure1?Icons.visibility:Icons.visibility_off)),
                      ),
                    ),

                    SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepOrangeAccent,
                            foregroundColor: Colors.white
                        ),
                            onPressed:(){
                            },child:Text("SIgn up"))),

                    Row(
                        children: [
                          Text("Already have Account?",style: TextStyle(color: Colors.blue)),
                          TextButton(onPressed: (){
                            Navigator.push(context,MaterialPageRoute(builder: (context)=>SignupScreen()));},
                              child: Text("Log In")
                          ),
                        ]
                    ),


                  ]
              ),
            )
        )
    );
  }
}


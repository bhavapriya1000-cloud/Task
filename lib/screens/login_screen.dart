import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final loginKey=GlobalKey<FormState>();
  bool isObscure= true;
  final TextEditingController emailcontroller = TextEditingController();
  final TextEditingController passController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.black,
        title: Text("WINZ",style: TextStyle
          (fontWeight: FontWeight.bold,fontSize: 30),),
        centerTitle: true,

      ),
      backgroundColor: Colors.black,
      body:Padding(padding:EdgeInsets.all(15),
        child:Form(
          key: loginKey,
          child:Column(
            spacing: 15,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              TextFormField(
                style: TextStyle(color: Colors.white),
                validator: (String ?value){
                  if(value!.isEmpty){
                    return"Email cant be empty";
                  }
                },
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(7)
                    ),
                    hintText: "Email",
                    prefixIcon: Icon(Icons.email)
                ),
              ),
              TextFormField(
                style: TextStyle(color: Colors.white),
                validator: (String? value){
                  if(value!.isEmpty){
                    return"Password is required";
                  }
                },
                obscureText: isObscure,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(7)

                  ),
                  hintText: "Password",
                  prefixIcon: Icon(Icons.security),
                  suffixIcon: IconButton(onPressed: (){
                    setState(() {
                      isObscure= !isObscure;
                    });
                  }, icon: Icon(isObscure?Icons.visibility:Icons.visibility_off)),

                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child:TextButton(
                  onPressed: () {},
                  child: Text("Forgot password"),

                ),
              ),
              SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent,
                        foregroundColor: Colors.white,
                      ),
                      onPressed:(){
                        if(loginKey.currentState!.validate()){

                          print("user with email ${emailcontroller.text}, and password:-${passController.text} logged in");
                        }
                      },child:Text("Login",style: TextStyle(fontWeight:FontWeight.bold,fontSize: 20),)))
            ],
          ),
        ),
      ),
    );
  }
}



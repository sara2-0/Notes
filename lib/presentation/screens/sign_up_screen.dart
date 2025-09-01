
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/core/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:note_app/logic/sign_up/cubit.dart';
import 'package:note_app/logic/sign_up/state.dart';
import 'package:note_app/presentation/screens/home_screen.dart';
import 'package:note_app/presentation/screens/login_screen.dart';



class SignUpScreen extends StatefulWidget {
  SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => signupScreenState();
}

class signupScreenState extends State<SignUpScreen> {
  bool isSecure=true;
  TextEditingController emailController= TextEditingController();
  TextEditingController passController= TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context)=>SignUpCubit(FirebaseAuth.instance),
      child: BlocConsumer<SignUpCubit,SignUpStates>(
          listener:(context, state){
            if(state is SignUpSuccessState){
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Your account is created")));
              Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen()));

            }else if(state is SignUpErrorState){
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.em)));
            }
          },
          builder: (context,state){
            return  Scaffold(
              backgroundColor: ColorsManager.lightPurple,
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 32),
                    Center(
                      child: Text("Create new account!",
                        style: TextStyle(
                            fontWeight:FontWeight.bold,
                            fontSize: 24,
                            color: Colors.black
                        ),),
                    ),
                    SizedBox(height: 32),
                    Text("Email",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.black,
                      ),),
                    SizedBox(height: 16),
                    //email
                    TextFormField(
                      controller: emailController,
                      style: TextStyle(
                          color: Colors.black
                      ),
                      decoration: InputDecoration(
                          hintText: "Enter your email",
                          hintStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 16
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          //enabled border at the beginning: before use the form field
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Colors.transparent
                              )
                          ),
                          focusedBorder: OutlineInputBorder(
                            //focused border when use the form field
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Colors.transparent
                              )
                          ),
                          enabledBorder: OutlineInputBorder(
                            //focused border when use the form field
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Colors.transparent
                              )
                          )
                      ),
                    ),
                    SizedBox(height: 16),
                    Text("Password",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black,
                      ),),
                    SizedBox(height: 16),
                    //pass
                    TextFormField(
                      controller: passController,
                      obscureText: isSecure==true? true: false,
                      style: TextStyle(
                          color: Colors.black
                      ),
                      decoration: InputDecoration(
                          suffixIcon: IconButton(
                              onPressed:(){
                                isSecure=!isSecure;
                                setState(() {

                                });
                              },
                              icon:Icon(isSecure==true? Icons.visibility_off_rounded: Icons.visibility,
                                color:Colors.black ,)
                          ),
                          hintText: "Enter your password",
                          hintStyle: TextStyle(
                              color: Colors.black,
                              fontSize: 16
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          //enabled border at the beginning: before use the form field
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Colors.transparent
                              )
                          ),
                          focusedBorder: OutlineInputBorder(
                            //focused border when use the form field
                              borderRadius: BorderRadius.circular(10),
                              borderSide: BorderSide(
                                  color: Colors.transparent
                              )
                          )
                      ),
                    ),
                    SizedBox(height: 60),
                    InkWell(
                      onTap: (){
                        context.read<SignUpCubit>().SignUp(emailController.text, passController.text);
                      },
                      child: Center(
                        child: Container(
                          width: 612,
                          height: 48,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white
                          ),
                          child: Center(
                              child: Text("Sign Up",
                                  style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                      fontSize: 16
                                  )
                              )
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          "You already have an account?",
                          style: TextStyle(color: Colors.black),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => LoginScreen()),
                            );
                          },
                          child: const Text(
                            "Login",
                            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }
      ),
    );
  }
}

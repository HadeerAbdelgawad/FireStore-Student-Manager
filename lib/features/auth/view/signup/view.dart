import 'package:firebase_login/features/auth/controller/auth_cubit.dart';
import 'package:firebase_login/features/auth/view/signup/view.dart';
import 'package:firebase_login/features/screens/home/view/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../login/view.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AuthCubit(),
      child: Scaffold(
        backgroundColor: Colors.white,
        // appBar: AppBar(
        //   backgroundColor: Colors.white,
        //   title: Text("Fire Base Example", textAlign: TextAlign.center,),
        // ),

        body: BlocConsumer<AuthCubit, AuthState>(listener: (contxet, state){
          print("This is $state=========================");

          if(state is SignUpSuccess){
            Navigator.of(context).push(MaterialPageRoute(builder: (contxet)=>LoginPage()),);
          }

        },
          builder: (context, state){
            print("This is $state=========================");

            if(state is SignUpLoading){
              return Center(child:  CircularProgressIndicator(),);
            }
            final cubit= context.read<AuthCubit>();
            return SingleChildScrollView(
              child: Container(
                child: Column(
                  spacing: 12,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Text('Hello User',style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20)),
                    // SizedBox(height: 20,),

                    ClipRRect(
                      borderRadius:BorderRadius.only(bottomLeft: Radius.circular(40)),
                      child: Image.asset('assets/images/auth_img.png',
                        fit:BoxFit.contain ,),),

                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                      ),
                      child:Column(
                        children: [

                          ShaderMask(
                            shaderCallback: (bounds) => LinearGradient(
                              colors: [
                                Color(0xffFFA925),
                                Color(0xffFF7841),
                              ],
                              begin: Alignment.topCenter,
                              end: Alignment.centerRight,
                            ).createShader(bounds),
                            child: Text('Sing Up', style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 30
                            ),),
                          ),

                          SizedBox(height: 20,),
                          TextFormField(
                            controller: cubit.emailControl,
                            decoration: InputDecoration(
                                hintText: 'Email',
                                filled: true,
                                fillColor: Color(0xffF6F7FB),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: Colors.transparent)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color:Color(0xffFF7841) ))
                            ),
                          ),

                          SizedBox(height: 30,),

                          TextFormField(
                            controller: cubit.passwordControl,
                            decoration: InputDecoration(
                                hintText: 'Password',
                                filled: true,
                                fillColor: Color(0xffF6F7FB),
                                border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: Colors.transparent)),
                                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color:Color(0xffFF7841) ))

                            ),
                          ),

                          SizedBox(height:MediaQuery.of(context).size.height*0.2,),

                          GestureDetector(
                            onTap: () {
                              cubit.signUp();
                            },
                            child: Container(
                              width: 317,
                              height: 58,
                              decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xffFF7841),
                                      Color(0xffFFA925),
                                    ],
                                    begin: Alignment.centerLeft,
                                    end: Alignment.centerRight,
                                  ),
                                  borderRadius: BorderRadius.all(Radius.circular(10))
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text('Sign Up', style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 17,
                                      color:Colors.white),
                                    textAlign: TextAlign.center,),
                                ],
                              ),


                            ),
                          ),

                          SizedBox(height: 12,),

                          Row(
                            mainAxisAlignment:MainAxisAlignment.center,
                            children: [
                              Text('Do you have a account? ', style: TextStyle(
                                fontWeight: FontWeight.w500,
                                fontSize: 13,
                              ),
                                textAlign: TextAlign.center,),

                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(builder: (context)=>LoginPage()));

                                },
                                child: Text('Login here', style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 13,
                                  color:Color(0xffFF7841),),
                                  textAlign: TextAlign.center,),
                              ),
                            ],)
                        ],
                      ),
                    )

                  ],
                ),
              ),
            );

          },),
      ),
    );
  }
}


import 'package:firebase_login/features/screens/home/view/homeScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controller/home_cubit.dart';

class AddStudentScreen extends StatelessWidget {
  const AddStudentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(),
      child: Scaffold(
        backgroundColor: Color(0xffF6F7FB),
        appBar: AppBar(
          backgroundColor: Color(0xffF6F7FB),
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Color(0xff2C3E50)),
            onPressed: () => Navigator.pop(context),
          ),
          title: Text(
            'Add Student',
            style: TextStyle(
                color: Color(0xff2C3E50),
                fontWeight: FontWeight.w600,
                fontSize: 20
            ),
          ),
          centerTitle: true,
        ),


        body: BlocConsumer<HomeCubit, HomeState>(listener: (contxet, state){
          print("This is $state=========================");

          if(state is StudentAddSuccess){
              ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                      backgroundColor: Color(0xff4CAF50),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      content:Row(
                        children: [
                          Icon(Icons.check_circle, color: Colors.white),
                          SizedBox(width: 12),
                          Text("Student Added Successfully"),
                        ],
                      )
              ));
          }

        },
          builder: (context, state){
            print("This is $state=========================");

            if(state is HomeLoading){
              return Center(child:  CircularProgressIndicator( color: Color(0xffFF7841),),);
            }

            final cubit= context.read<HomeCubit>();

            return SingleChildScrollView(
              child: SafeArea(
                child: Padding(padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                
                      SizedBox(height: 20,),

                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color(0xffFF7841),
                              Color(0xffFFA925),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.person_add,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),

                      SizedBox(height: 24),

                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            Color(0xffFF7841),
                            Color(0xffFFA925),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ).createShader(bounds),
                        child: Text(
                          'Add New Student',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 28
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      SizedBox(height: 8),

                      Text(
                        'Fill in the student information below',
                        style: TextStyle(
                          color: Color(0xff6B7280),
                          fontSize: 14,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 40),

                      // Name Field
                      Text(
                        'Student Name',
                        style: TextStyle(
                          color: Color(0xff2C3E50),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                
                      TextFormField(
                        controller: cubit.nameControl,
                        decoration: InputDecoration(
                            hintText:  'Enter student name',
                            hintStyle: TextStyle(color: Color(0xff9CA3AF)),
                            filled: true,
                            fillColor: Colors.white,
                            prefixIcon: Icon(Icons.person_outline, color: Color(0xff9CA3AF)),
                            border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide.none),
                            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)),borderSide: BorderSide(color:Color(0xffFF7841) ))
                        ),

                      ),

                      SizedBox(height: 20),

                      Text(
                        'Age',
                        style: TextStyle(
                          color: Color(0xff2C3E50),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                
                      TextFormField(
                        controller: cubit.ageControl,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                            hintText: 'Enter age',
                            filled: true,
                            fillColor: Colors.white,
                          prefixIcon: Icon(Icons.calendar_today_outlined, color: Color(0xff9CA3AF)),

                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Color(0xffFF7841), width: 2)
                          ),
                        ),
                      ),
                
                      SizedBox(height: 20,),
                      Text(
                        'Grade',
                        style: TextStyle(
                          color: Color(0xff2C3E50),
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 8),
                      TextFormField(
                        controller: cubit.gradeControl,
                        decoration: InputDecoration(
                            hintText: 'Enter grade',
                            filled: true,
                            fillColor: Colors.white,
                          prefixIcon: Icon(Icons.school_outlined, color: Color(0xff9CA3AF)),

                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none
                          ),
                          focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(color: Color(0xffFF7841), width: 2)
                          ),
                        ),
                      ),
                
                      // SizedBox(height:MediaQuery.of(context).size.height*0.5,),
                      SizedBox(height: 40),

                      GestureDetector(
                        onTap: () {
                          if(cubit.ageControl.text.isNotEmpty&&
                              cubit.nameControl.text.isNotEmpty&&
                              cubit.gradeControl.text.isNotEmpty){
                            cubit.addStudentToServer();
                            Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Homescreen()));
                          }
                          else {
                            ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Color(0xffEF4444),
                                  behavior: SnackBarBehavior.floating,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),content: Row(
                                  children: [
                                    Icon(Icons.error_outline, color: Colors.white),
                                    SizedBox(width: 12),
                                    Text("Please fill all fields!"),
                                  ],
                                ),
                          ));}

                        },
                        child: Container(
                          height: 56,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xffFF7841),
                                Color(0xffFFA925),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xffFF7841).withOpacity(0.3),
                                blurRadius: 12,
                                offset: Offset(0, 4),
                              )
                            ],

                          ),
                          child: Center(
                            child:
                              Text('Add Student',style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),)
                          ),
                        ),

                      ),

                    ],
                  ),
                ),
              ),
            );

          },),
      ),
    );
  }
}

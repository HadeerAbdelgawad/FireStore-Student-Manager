
import 'package:firebase_login/features/screens/home/view/add_student_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../controller/home_cubit.dart';

class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit()..getStudentFromServer(),
      child: Scaffold(
        backgroundColor: Color(0xffF6F7FB),
        appBar: AppBar(
          leading: SizedBox(),
          backgroundColor: Color(0xffF6F7FB),
          elevation: 0,
          title: Text("Students List",style: TextStyle(
              color: Color(0xff2C3E50),
              fontWeight: FontWeight.w600,
              fontSize: 20
          ), textAlign: TextAlign.center,),
          centerTitle: true,
        ),

        body: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state){
            print("This is $state=========================");

            if(state is HomeLoading){
              return Center(child:  CircularProgressIndicator(
                color: Color(0xffFF7841),
              ),);
            }
            final cubit= context.read<HomeCubit>();

            if(state is GetStudentAddSuccess) {
              if(state.Student.isEmpty){
                return Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.school_outlined,
                      size: 80,
                      color: Color(0xffD1D5DB),
                    ),
                    SizedBox(height: 16),
                    Text(
                      'No Students Yet',
                      style: TextStyle(
                          color: Color(0xff6B7280),
                          fontSize: 18,
                          fontWeight: FontWeight.w500
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      'Add your first student',
                      style: TextStyle(
                        color: Color(0xff9CA3AF),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ));
              }

              return Padding(padding: const EdgeInsets.all(16),
                child: ListView.builder(
                    itemBuilder: (context, index) {
                      final student = state.Student[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Container(
                          // color: Colors.transparent,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 10,
                                offset: Offset(0, 2),
                              )
                            ],
                          ),

                          child: ListTile(
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8
                            ),


                            leading: CircleAvatar(
                              radius: 24,
                              backgroundColor: Color(0xffFFE8DF),
                            child: Icon(Icons.person),),


                            title: Text(student['name'], style: TextStyle(color: Color(0xff2C3E50), fontSize: 16, fontWeight: FontWeight.w600),),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text('Grade ${student['grade']}', style: TextStyle( color: Color(0xff6B7280), fontSize: 14, fontWeight: FontWeight.w400),),
                            ),
                            trailing: Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6
                                ),
                                decoration: BoxDecoration(
                                  color: Color(0xffF3F4F6),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text( '${student['age']} years',style: TextStyle(color: Color(0xff4B5563),fontSize: 12, fontWeight: FontWeight.w500),)),

                          ),
                        ),
                      );
                    },
                    // separatorBuilder: (context, index) => Divider(),
                    itemCount: state.Student.length),
                
              );


            }return Center(child: Text('No State',style: TextStyle(color: Colors.red, fontSize: 16, fontWeight: FontWeight.w500),));

          }

          ,),
        floatingActionButton: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xffFF7841),
                Color(0xffFFA925),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Color(0xffFF7841).withOpacity(0.3),
                blurRadius: 12,
                offset: Offset(0, 4),
              )
            ],
          ),
          child: FloatingActionButton(
              backgroundColor: Colors.transparent,
              elevation: 0,
              onPressed: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => AddStudentScreen())
                );
              },
              child: Icon(Icons.add , color: Colors.white,fontWeight: FontWeight.w600,size: 28,)),
        ),
      ),
    );
  }
}

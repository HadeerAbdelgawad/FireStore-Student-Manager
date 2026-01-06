part of 'home_cubit.dart';

sealed class HomeState {}

final class HomeInitial extends HomeState {}
class HomeLoading extends HomeState {}
class HomeSuccess extends HomeState {}
class StudentAddSuccess extends HomeState {}
class GetStudentAddSuccess extends HomeState {
  List<QueryDocumentSnapshot>Student;
  GetStudentAddSuccess({required this.Student});

}


class HomeFailure extends HomeState {}
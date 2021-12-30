part of 'createproject_bloc.dart';

@immutable
abstract class CreateprojectEvent {}

class AddProjectPressed extends CreateprojectEvent {
  final String projectname;
  final String streakgoal;
  final double priority;
  AddProjectPressed(
      {required this.projectname,
      required this.streakgoal,
      required this.priority});
}

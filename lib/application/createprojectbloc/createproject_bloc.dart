import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'createproject_event.dart';
part 'createproject_state.dart';

class CreateprojectBloc extends Bloc<CreateprojectEvent, CreateprojectState> {
  CreateprojectBloc() : super(CreateprojectState()) {
    on<AddProjectPressed>((event, emit) {});
  }
}

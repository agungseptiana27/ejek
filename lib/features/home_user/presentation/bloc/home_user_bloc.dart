import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'home_user_event.dart';
part 'home_user_state.dart';

class HomeUserBloc extends Bloc<HomeUserEvent, HomeUserState> {
  HomeUserBloc() : super(HomeUserInitial()) {
    on<HomeUserEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}

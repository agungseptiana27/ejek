import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'pesanan_event.dart';
part 'pesanan_state.dart';

class PesananBloc extends Bloc<PesananEvent, PesananState> {
  PesananBloc() : super(PesananInitial()) {
    on<PesananEvent>((event, emit) {
      // TODO: implement event handler
    });
  }
}

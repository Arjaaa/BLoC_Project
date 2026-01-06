import 'package:flutter_bloc/flutter_bloc.dart';
import '../event/calculator_event.dart';
import '../state/calculator_state.dart';

class CalculatorBloc extends Bloc<CalculatorEvent, CalculatorState> {
  CalculatorBloc()
      : super(const CalculatorState(
          angka1: 0,
          angka2: 0,
          hasil: 0,
        )) {

    // input angka
    on<SetAngka1Event>((event, emit) {
      emit(state.copyWith(angka1: event.value));
    });

    on<SetAngka2Event>((event, emit) {
      emit(state.copyWith(angka2: event.value));
    });

    // operasi
    on<AddEvent>((event, emit) {
      emit(state.copyWith(hasil: state.angka1 + state.angka2));
    });

    on<SubtractEvent>((event, emit) {
      emit(state.copyWith(hasil: state.angka1 - state.angka2));
    });

    on<MultiplyEvent>((event, emit) {
      emit(state.copyWith(hasil: state.angka1 * state.angka2));
    });

    on<DivideEvent>((event, emit) {
      if (state.angka2 != 0) {
        emit(state.copyWith(hasil: state.angka1 / state.angka2));
      } else {
        emit(state.copyWith(hasil: double.nan));
      }
    });

    on<ResetEvent>((event, emit) {
      emit(const CalculatorState(
        angka1: 0,
        angka2: 0,
        hasil: 0,
      ));
    });
  }
}

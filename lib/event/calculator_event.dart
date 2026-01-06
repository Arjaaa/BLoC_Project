abstract class CalculatorEvent {}

// operasi
class AddEvent extends CalculatorEvent {}
class SubtractEvent extends CalculatorEvent {}
class MultiplyEvent extends CalculatorEvent {}
class DivideEvent extends CalculatorEvent {}
class ResetEvent extends CalculatorEvent {}

// input
class SetAngka1Event extends CalculatorEvent {
  final double value;
  SetAngka1Event(this.value);
}

class SetAngka2Event extends CalculatorEvent {
  final double value;
  SetAngka2Event(this.value);
}

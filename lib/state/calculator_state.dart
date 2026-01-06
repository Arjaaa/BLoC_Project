class CalculatorState {
  final double angka1;
  final double angka2;
  final double hasil;

  const CalculatorState({
    required this.angka1,
    required this.angka2,
    required this.hasil,
  });

  CalculatorState copyWith ({
    double? angka1,
    double? angka2,
    double? hasil,
  }) {
    return CalculatorState(
      angka1: angka1 ?? this.angka1,
      angka2: angka2 ?? this.angka2,
      hasil: hasil ?? this.hasil,
    );
  }
}
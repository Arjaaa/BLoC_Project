import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../BLoC/calculator_bloc.dart';
import '../event/calculator_event.dart';
import '../state/calculator_state.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController angka1Controller = TextEditingController();
  final TextEditingController angka2Controller = TextEditingController();

  @override
  void dispose() {
    angka1Controller.dispose();
    angka2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<CalculatorBloc, CalculatorState>(
          builder: (context, state) {
            return Column(
              children: [
                // INPUT
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: TextField(
                            controller: angka1Controller,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: "Input angka 1",
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              context.read<CalculatorBloc>().add(
                                    SetAngka1Event(
                                      double.tryParse(value) ?? 0,
                                    ),
                                  );
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: TextField(
                            controller: angka2Controller,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              hintText: "Input angka 2",
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (value) {
                              context.read<CalculatorBloc>().add(
                                    SetAngka2Event(
                                      double.tryParse(value) ?? 0,
                                    ),
                                  );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),


Expanded(
  flex: 2,
  child: Row(
    children: [
      Expanded(
        child: Container(
          margin: const EdgeInsets.all(5),
          child: ElevatedButton(
            onPressed: () {
              context.read<CalculatorBloc>().add(AddEvent());
            },
            child: const Text("+"),
          ),
        ),
      ),
      Expanded(
        child: Container(
          margin: const EdgeInsets.all(5),
          child: ElevatedButton(
            onPressed: () {
              context.read<CalculatorBloc>().add(SubtractEvent());
            },
            child: const Text("-"),
          ),
        ),
      ),
      Expanded(
        child: Container(
          margin: const EdgeInsets.all(5),
          child: ElevatedButton(
            onPressed: () {
              context.read<CalculatorBloc>().add(MultiplyEvent());
            },
            child: const Text("×"),
          ),
        ),
      ),
      Expanded(
        child: Container(
          margin: const EdgeInsets.all(5),
          child: ElevatedButton(
            onPressed: () {
              context.read<CalculatorBloc>().add(DivideEvent());
            },
            child: const Text("÷"),
          ),
        ),
      ),
    ],
  ),
),


                // HASIL
                Expanded(
                  flex: 3,
                  child: Center(
                    child: Text(
                      state.hasil.isNaN
                          ? "HASIL : Error"
                          : "HASIL : ${state.hasil}",
                      style: const TextStyle(
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                // RESET
Expanded(
  child: Center(
    child: SizedBox(
      width: 140, // lebar button (silakan atur)
      height: 45,
      child: ElevatedButton(
        onPressed: () {
          context.read<CalculatorBloc>().add(ResetEvent());
          angka1Controller.clear();
          angka2Controller.clear();
        },
        child: const Text("Reset"),
      ),
    ),
  ),
),
              ],
            );
          },
        ),
      ),
    );
  }
}

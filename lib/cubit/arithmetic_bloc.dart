import 'package:flutter_bloc/flutter_bloc.dart';

class ArithmeticCubit extends Cubit<double> {
  ArithmeticCubit() : super(0);

  double firstNumber = 0;
  double secondNumber = 0;

  void updateFirstNumber(String value) {
    firstNumber = double.tryParse(value) ?? 0;
  }

  void updateSecondNumber(String value) {
    secondNumber = double.tryParse(value) ?? 0;
  }

  void add() {
    emit(firstNumber + secondNumber);
  }

  void subtract() {
    emit(firstNumber - secondNumber);
  }

  void multiply() {
    emit(firstNumber * secondNumber);
  }
}

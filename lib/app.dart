import 'package:arithmetic_bloc/cubit/arithmetic_bloc.dart';
import 'package:arithmetic_bloc/pages/arithmetic_page.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arithmetic Bloc',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5267D8)),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => ArithmeticCubit(),
        child: const ArithmeticPage(),
      ),
    );
  }
}

import 'package:arithmetic_bloc/cubit/arithmetic_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatelessWidget {
  const ArithmeticPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Arithmetic Bloc'), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Simple calculator',
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter two numbers and choose an operation.',
                style: Theme.of(context).textTheme.bodyLarge
                    ?.copyWith(color: colors.onSurfaceVariant),
              ),
              const SizedBox(height: 24),
              TextField(
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'First number',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.looks_one_outlined),
                ),
                onChanged: (value) {
                  context.read<ArithmeticCubit>().updateFirstNumber(value);
                },
              ),
              const SizedBox(height: 16),
              TextField(
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                  signed: true,
                ),
                decoration: const InputDecoration(
                  labelText: 'Second number',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.looks_two_outlined),
                ),
                onChanged: (value) {
                  context.read<ArithmeticCubit>().updateSecondNumber(value);
                },
              ),
              const SizedBox(height: 24),
              Card(
                color: colors.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: BlocBuilder<ArithmeticCubit, double>(
                    builder: (context, result) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'RESULT',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '$result',
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                alignment: WrapAlignment.center,
                children: [
                  FilledButton.icon(
                    onPressed: () => context.read<ArithmeticCubit>().add(),
                    icon: const Icon(Icons.add),
                    label: const Text('Add'),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.read<ArithmeticCubit>().subtract(),
                    icon: const Icon(Icons.remove),
                    label: const Text('Subtract'),
                  ),
                  FilledButton.icon(
                    onPressed: () => context.read<ArithmeticCubit>().multiply(),
                    icon: const Icon(Icons.close),
                    label: const Text('Multiply'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import "../models/task3.dart";

import 'package:material_ui/material_ui.dart';

class Task3Widget extends StatefulWidget {
  const Task3Widget({super.key});

  @override
  State<Task3Widget> createState() => _Task3WidgetState();
}

class _Task3WidgetState extends State<Task3Widget> {
  final TextEditingController a1Controller = TextEditingController(text: '5');
  String result = '';
  void calculateResult() {
    var n = int.tryParse(a1Controller.text) ?? 0;
    final task = Task3(n: n);
    setState(() {
      result = task.calculate();
    });
  }

  @override
  void dispose() {
    // Звільняємо пам'ять після закриття віджета
    a1Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      color: colorScheme.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Завдання №3', style: Theme.of(context).textTheme.headlineSmall),
          const Text('Створити матрицю розміром n x n'),
          TextField(
            controller: a1Controller,
            decoration: const InputDecoration(labelText: 'Введіть n'),
          ),
          ElevatedButton(
            onPressed: calculateResult,
            child: const Text('Обчислити'),
          ),
          const SizedBox(height: 16),
          Text(
            result,
            style: Theme.of(context).textTheme.titleMedium
                ?.copyWith(color: colorScheme.onSurface),
          ),
        ],
      ),
    );
  }
}

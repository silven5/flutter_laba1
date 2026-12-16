import 'package:material_ui/material_ui.dart';

import '../models/task2.dart';

class Task2Widget extends StatefulWidget {
  const Task2Widget({super.key});
  @override
  State<Task2Widget> createState() => _Task2WidgetState();
}

class _Task2WidgetState extends State<Task2Widget> {
  final TextEditingController a1Controller = TextEditingController(text: '');
  String result = '';
  void calculateResult() {
    final task = Task2(a1Controller.text);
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
          Text('Завдання №2', style: Theme.of(context).textTheme.headlineSmall),
          const Text(
            'У одновимірному масиві слів знайти найдовше та найкоротше слово',
          ),
          TextField(
            controller: a1Controller,
            decoration: const InputDecoration(labelText: 'Введіть рядок'),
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

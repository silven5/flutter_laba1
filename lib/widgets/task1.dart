import 'package:material_ui/material_ui.dart';

import '../models/task1.dart';

//! Віджет для завдання №1
class Task1Widget extends StatefulWidget {
  const Task1Widget({super.key});
  // ! Створюємо стан для віджета Task1Widget
  // ! Метод createState створює стан для віджета Task1Widget
  // ! Staate - це об'єкт, який зберігає стан віджета та відповідає за його оновлення
  @override
  State<Task1Widget> createState() => _Task1WidgetState();
}

// !Стан віджета для завдання №1
class _Task1WidgetState extends State<Task1Widget> {
  // !Контролери для зчитування тексту з трьох полів
  final TextEditingController a1Controller = TextEditingController(text: '1');
  final TextEditingController a2Controller = TextEditingController(text: '2');
  final TextEditingController a3Controller = TextEditingController(text: '3');
  String result = '';
  // !Метод calculateResult обчислює результат на основі введених чисел
  void calculateResult() {
    final a1 = double.tryParse(a1Controller.text) ?? 0.0;
    final a2 = double.tryParse(a2Controller.text) ?? 0.0;
    final a3 = double.tryParse(a3Controller.text) ?? 0.0;

    final task = Task1(a1: a1, a2: a2, a3: a3);
    // !Оновлюємо стан віджета, щоб відобразити результат
    setState(() {
      result = task.calculate();
    });
  }

  // !Метод dispose викликається при видаленні віджета з дерева віджетів
  // !Він використовується для звільнення ресурсів, які були виділені для віджета
  @override
  void dispose() {
    // Звільняємо пам'ять після закриття віджета
    a1Controller.dispose();
    a2Controller.dispose();
    a3Controller.dispose();
    super.dispose();
  }

  // !Метод build створює віджет, який відображає інтерфейс користувача для завдання №1
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      color: colorScheme.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Завдання №1', style: Theme.of(context).textTheme.headlineSmall),
          const Text(
            'Задано три числа. Якщо всі вони додатні — знайти їх суму, '
            'від’ємні — добуток; якщо два від’ємних — середнє арифметичне модулів, '
            'два додатних — середнє геометричне модулів.',
          ),
          TextField(
            // !Контролер для зчитування тексту з першого поля
            controller: a1Controller,
            // !Встановлюємо підказку для першого поля
            decoration: const InputDecoration(labelText: 'Введіть a1'),
            // !Встановлюємо тип клавіатури для першого поля
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: a2Controller,
            decoration: const InputDecoration(labelText: 'Введіть a2'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: a3Controller,
            decoration: const InputDecoration(labelText: 'Введіть a3'),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: calculateResult,
            child: const Text('Обчислити'),
          ),
          const SizedBox(height: 16),
          // !Відображаємо результат обчислення
          Text(
            result,
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );
  }
}

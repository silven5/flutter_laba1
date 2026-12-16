import 'package:laba1/widgets/task2.dart';
import 'package:laba1/widgets/task3.dart';
import 'package:material_ui/material_ui.dart';

import 'widgets/header.dart';
import 'widgets/task1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  //!Цей метод build створює віджет MaterialApp,
  //!який є кореневим віджетом додатку.
  //!Він встановлює заголовок, тему та головну сторінку додатку.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Лабораторна робота №1',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  // final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // 1. Зберігаємо номер активного завдання (0 - перше, 1 - друге, 2 - третє)
  int _selectedIndex = 0;
  // 2. Список усіх наших віджетів-завдань
  final List<Widget> _tasks = const [
    Task1Widget(),
    Task2Widget(),
    Task3Widget(),
  ];
  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        titleSpacing: 0,
        title: MyHeader(
          title: 'Лабораторна робота №1',
          name: 'Виконала к.т.н. доцент Федусенко О.В.',
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: Container(
            width: double.infinity,
            color: colorScheme.surfaceContainerHighest,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _buildNavButton('Завдання 1', 0, colorScheme),
                const SizedBox(width: 8),
                _buildNavButton('Завдання 2', 1, colorScheme),
                const SizedBox(width: 8),
                _buildNavButton('Завдання 3', 2, colorScheme),
              ],
            ),
          ),
        ),
      ),
      // 3. Відображаємо лише поточне обране завдання
      body: SingleChildScrollView(child: _tasks[_selectedIndex]),
    );
  }

  // Допоміжний метод для створення кнопок із підсвічуванням активної
  Widget _buildNavButton(String title, int index, ColorScheme colorScheme) {
    // !Перевіряємо, чи є ця кнопка активною
    final isSelected = _selectedIndex == index;
    // !Створюємо кнопку з відповідним стилем та обробником натискання
    return TextButton(
      style: TextButton.styleFrom(
        backgroundColor: isSelected ? colorScheme.primary : Colors.transparent,
        foregroundColor: isSelected
            ? colorScheme.onPrimary
            : colorScheme.onSurfaceVariant,
      ),
      // !Обробник натискання кнопки, який змінює активне завдання
      onPressed: () {
        setState(() {
          _selectedIndex =
              index; // Змінюємо активне завдання та оновлюємо екран
        });
      },
      child: Text(title),
    );
  }
}

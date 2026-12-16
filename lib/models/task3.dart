import 'dart:math';

class Task3 {
  int n;
  Task3({required this.n});
  String calculate() {
    //! Створюємо матрицю розміром n x n
    List<List<double>> matrix = List.generate(
      // !Генеруємо список рядків розміром n
      n,
      // !Генеруємо список стовпців розміром n для кожного рядка
      (i) => List.generate(
        n,
        // !Формула для заповнення матриці
        (j) => (pow(-1, i) * (i + 2 * j)) / 3,
      ),
    );
    // !Форматуємо матрицю у вигляді рядка для відображення
    return matrix
        // !map перетворює кожен рядок на рядок з відформатованими числами, padLeft додає відступи для вирівнювання
        .map((row) => row.map((e) => e.toStringAsFixed(2).padLeft(6)).join(' '))
        .join('\n');
  }
}

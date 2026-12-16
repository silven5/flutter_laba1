class Task1 {
  final double a1;
  final double a2;
  final double a3;
  Task1({required this.a1, required this.a2, required this.a3});
  String calculate() {
    final a = [a1, a2, a3];
    final positive = a.where((element) => element > 0).length;
    final negative = a.where((element) => element < 0).length;
    if (positive == 3) {
      return "Всі числа додатні. Сума: ${a1 + a2 + a3}";
    } else if (negative == 3) {
      return "Всі числа від’ємні. Добуток: ${a1 * a2 * a3}";
    } else if (negative > positive) {
      return "Два від’ємних числа. Середнє арифметичне модулів: ${(a1.abs() + a2.abs() + a3.abs()) / 3}";
    } else {
      return "Два додатних числа. Середнє геометричне модулів: ${(a1.abs() * a2.abs() * a3.abs()) / 3}";
    }
  }
}

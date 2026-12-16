class Task2 {
  // !Список рядків, який буде оброблятися
  List<String> a;
  // !Конструктор класу Task2 приймає рядок, який розділяється на список рядків
  Task2(String aa) : a = aa.split(',');
  // !Метод calculate обчислює максимальну та мінімальну довжину рядків у списку
  String calculate() {
    var a1 = [];
    // !Фільтруємо порожні рядки зі списку
    a1 = a.where((element) => element.isNotEmpty).toList();
    // !Обчислюємо максимальну та мінімальну довжину рядків у списку
    int maxVal = a1
        //!map перетворює кожен рядок на його довжину, reduce знаходить максимальне значення
        .map((e) => e.length)
        .reduce((curr, next) => curr > next ? curr : next);
    int minVal = a1
        .map((e) => e.length)
        .reduce((curr, next) => curr < next ? curr : next);
    return "Максимальна довжина рядка: $maxVal, Мінімальна довжина рядка: $minVal";
  }
}

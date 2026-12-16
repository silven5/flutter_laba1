import 'package:material_ui/material_ui.dart';

class MyHeader extends StatelessWidget {
  // !final -  значення можна присвоїти лише один раз
  final String title;
  final String name;
  // !Конструктор класу MyHeader, який приймає параметри title та name
  const MyHeader({super.key, required this.title, required this.name});
  //! Метод build створює віджет, який відображає заголовок та ім'я
  @override
  Widget build(BuildContext context) {
    // !Отримуємо кольорову схему та тему тексту з контексту
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    // !Повертаємо контейнер з відступами та кольором фону,
    //!який містить заголовок та ім'я
    return Container(
      padding: const EdgeInsets.all(16),
      color: colorScheme.primary,
      // !Віджет Column використовується для вертикального розташування дочірніх віджетів
      child: Column(
        //! Встановлюємо вирівнювання по центру та розтягування дочірніх віджетів
        mainAxisAlignment: MainAxisAlignment.center,
        // !Встановлюємо вирівнювання по горизонталі для дочірніх віджетів
        crossAxisAlignment: CrossAxisAlignment.stretch,
        // !Додаємо дочірні віджети до колонки
        children: [
          // !Віджет Text відображає заголовок з відповідним стилем та кольором
          Text(
            title,
            style: textTheme.headlineMedium?.copyWith(
              color: colorScheme.onPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            style: textTheme.titleMedium?.copyWith(
              color: colorScheme.onPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

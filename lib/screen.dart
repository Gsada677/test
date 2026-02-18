import 'package:flutter/material.dart';


/// ------------------------------
/// Stateless часть (не меняется)
/// ------------------------------
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FeedbackScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class FeedbackScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Обратная связь"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Заголовок (НЕ меняется)
            Text(
              "Обратная связь",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            /// Описание (НЕ меняется)
            Text(
              "Пожалуйста, введите ваше имя и нажмите кнопку отправить.",
              style: TextStyle(fontSize: 16),
            ),

            SizedBox(height: 30),

            /// Stateful часть
            FeedbackForm(),
          ],
        ),
      ),
    );
  }
}

/// ------------------------------
/// Stateful часть (реагирует)
/// ------------------------------
class FeedbackForm extends StatefulWidget {
  @override
  _FeedbackFormState createState() => _FeedbackFormState();
}

class _FeedbackFormState extends State<FeedbackForm> {

  String name = "";
  bool isSent = false;

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        /// Поле ввода
        TextField(
          controller: controller,
          decoration: InputDecoration(
            border: OutlineInputBorder(),
            labelText: "Введите имя",
          ),
          onChanged: (value) {
            name = value;
          },
        ),

        SizedBox(height: 15),

        /// Кнопка
        ElevatedButton(
          onPressed: () {

            /// Проверка на пустое имя
            if (name.trim().isEmpty) {
              return;
            }

            setState(() {
              isSent = true;
            });

            /// Очистка поля
            controller.clear();
          },
          child: Text("Отправить"),
        ),

        SizedBox(height: 20),

        /// Показать только если отправлено
        if (isSent)
          Text(
            "Отправлено! Спасибо, $name",
            style: TextStyle(
              fontSize: 18,
              color: Colors.green, // меняем цвет после отправки
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }
}
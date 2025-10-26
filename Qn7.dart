import 'dart:io';

class Question {
  String question;
  List<String> options;
  int answer;

  Question(this.question, this.options, this.answer);
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    for (var q in questions) {
      print(q.question);
      for (int i = 0; i < q.options.length; i++) {
        print('${i + 1}. ${q.options[i]}');
      }
      stdout.write('Enter your answer (1-${q.options.length}): ');
      int userAnswer = int.parse(stdin.readLineSync()!);
      if (userAnswer == q.answer) {
        score++;
      }
    }
    print('Your final score is $score out of ${questions.length}');
  }
}

void main() {
  List<Question> questions = [
    Question('What is the capital of Bangladesh?', ['Dhaka', 'Chittagong', 'Khulna'], 1),
    Question('Which planet is known as Red Planet?', ['Earth', 'Mars', 'Jupiter'], 2),
    Question('5 + 3 = ?', ['6', '8', '9'], 2),
  ];

  Quiz quiz = Quiz(questions);
  quiz.start();
}

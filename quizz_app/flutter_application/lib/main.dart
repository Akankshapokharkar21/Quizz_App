import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  //const MyApp(Key? key) : super(key: null);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: QuizApp());
  }
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});
  @override
  State createState() => _QuizAppState();
}

class _QuizAppState extends State {
  List<Map> allQuestions = [
    {
      'question': 'Who is the Founder of Microsoft?',
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 2,
    },
    {
      'question': 'Who is the Founder of Apple?',
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 0,
    },
    {
      'question': 'Who is the Founder of Google?',
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 3,
    },
    {
      'question': 'Who is the Founder of openAI',
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 1,
    },
    {
      'question': 'Who is the Founder of SpaceX',
      'options': ["Steve Jobs", "Elon Musk", "Bill Gates", "Lary Page"],
      'correctAnswer': 1,
    },
  ];

  int currentQuestionIndex = 0;
  int selectedAnswerIndex = -1;
  bool isQuestionPage = true;
  int correct=0;

  WidgetStatePropertyAll<Color?> checkAnswer(int answerIndex) {
    if (selectedAnswerIndex != -1) {
      if (answerIndex == allQuestions[currentQuestionIndex]['correctAnswer']) {

        return WidgetStatePropertyAll(const Color.fromARGB(255, 71, 173, 74));
      } else if (selectedAnswerIndex == answerIndex) {
        return WidgetStatePropertyAll(const Color.fromARGB(255, 228, 28, 28));
      } else {
        return WidgetStatePropertyAll(null);
      }
    } else {
      return WidgetStatePropertyAll(null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return quizAppPage();
  }

  Scaffold quizAppPage() {
    if (isQuestionPage == true) {
      return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text(
            "QuizApp",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w700,
              color: Color.fromARGB(255, 246, 245, 249),
            ),
          ),
          backgroundColor: Colors.blue,
        ),
        body: Column(
          children: [
            const SizedBox(height: 10),
            Row(
              children: [
                const SizedBox(width: 120),
                Text(
                  "Question:${currentQuestionIndex + 1}/${allQuestions.length}",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 380,
              child: Text(
                allQuestions[currentQuestionIndex]['question'],
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.purple,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: checkAnswer(0)),
                onPressed: () {
                  if (selectedAnswerIndex == -1) {
                    selectedAnswerIndex = 0;
                    if (selectedAnswerIndex == allQuestions[currentQuestionIndex]['correctAnswer']) {
                             correct++;
                        }
                    setState(() {});
                  }
                },
                child: Text(
                  allQuestions[currentQuestionIndex]['options'][0],
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            const SizedBox(height: 15),

            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: checkAnswer(1)),
                onPressed: () {
                  if (selectedAnswerIndex == -1) {
                    selectedAnswerIndex = 1;
                    if (selectedAnswerIndex == allQuestions[currentQuestionIndex]['correctAnswer']) {
                             correct++;
                        }
                    setState(() {});
                  }
                },
                child: Text(
                  allQuestions[currentQuestionIndex]['options'][1],
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            const SizedBox(height: 15),

            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: checkAnswer(2)),
                onPressed: () {
                  if (selectedAnswerIndex == -1) {
                    selectedAnswerIndex = 2;
                    if (selectedAnswerIndex == allQuestions[currentQuestionIndex]['correctAnswer']) {
                             correct++;
                        }
                    setState(() {});
                  }
                },
                child: Text(
                  allQuestions[currentQuestionIndex]['options'][2],
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
            ),
            const SizedBox(height: 15),

            const SizedBox(height: 20),
            SizedBox(
              height: 50,
              width: 300,
              child: ElevatedButton(
                style: ButtonStyle(backgroundColor: checkAnswer(3)),
                onPressed: () {
                  if (selectedAnswerIndex == -1) {
                    selectedAnswerIndex = 3;
                    if (selectedAnswerIndex == allQuestions[currentQuestionIndex]['correctAnswer']) {
                             correct++;
                        }
                    setState(() {});
                  }
                },
                child: Text(
                  allQuestions[currentQuestionIndex]['options'][3],
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            if (selectedAnswerIndex != -1) {
              if (currentQuestionIndex < allQuestions.length - 1) {
                currentQuestionIndex++;
                selectedAnswerIndex = -1;
              } else {
                isQuestionPage = false;
              }
              setState(() {});
            }
          },
          backgroundColor: Colors.blue,
          child: const Text(
            "Next",
            style: TextStyle(fontSize: 15, color: Colors.orange),
          ),
        ),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: Text("Result Screen", style: TextStyle(fontSize: 30)),
        ),
        body: Center(
          child: Column(
            children: [
              Image.network(
                "data:image/jpeg;base64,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",
                width: 200,
                height: 200,
              ),
              SizedBox(height: 30),
              Text(
                "Congratulaions",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w700),
              ),
               SizedBox(height: 30),
               Text(
                  "You Score $correct/$allQuestions.length",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
                ),

            ],
          ),
        ),
      );
    }
  }
}
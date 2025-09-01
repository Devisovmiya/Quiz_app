import 'package:flutter/material.dart';

import 'package:adv_basics/start_screen.dart';
import 'package:adv_basics/question_screen.dart';
import 'package:adv_basics/data/ques.dart';
import 'package:adv_basics/result_screen.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }
}

class _QuizState extends State<Quiz> {

  final List<String> _selectedAnswer = [];               //to store the selected answer

  var _activeScreen = 'start-screen';                   //identifier for the current screen

//function to switch the screen
  void _switchScreen() {
    setState(() {
      _activeScreen = 'questions-screen';
    });
  }
//fuction to add the user chosen answer to the list
  void _chooseAnswer(String answer) {                        
    _selectedAnswer.add(answer);
                                                                //answer --> get a choosen answer
    if (_selectedAnswer.length == questions.length) {           //check the answer list lenght to question length toavoid error
      setState(() {
        _activeScreen = 'results-screen';
      });
    }
  }
  //function to restart the quiz without losing the previous answers
  void restartQuiz() {
    setState(() {

      _activeScreen = 'questions-screen';
    });
  }

  @override
  Widget build(context) {
    Widget screenWidget = StartScreen(_switchScreen);      //screenwidget will hold the current screen 

    if (_activeScreen == 'questions-screen') {
      screenWidget = QuestionScreen( onSelectAnswer: _chooseAnswer);
    }

    if (_activeScreen == 'results-screen') {
      screenWidget = ResultScreen(
        choosenAnswer: _selectedAnswer,
        onRestart: restartQuiz,
      );
    }

    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 78, 13, 151),
                Color.fromARGB(255, 107, 15, 168),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: screenWidget,           //display the current screen and update when needed
        ),
      ),
    );
  }
}

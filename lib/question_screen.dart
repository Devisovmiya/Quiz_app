import 'package:adv_basics/answer_button.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/data/ques.dart';

import 'package:google_fonts/google_fonts.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen({super.key,
   required this.onSelectAnswer});

  final void Function(String sdanswer) onSelectAnswer; //sdanswe

  @override
  State<QuestionScreen> createState() {
    return _QuestionScreen();
  }
}

class _QuestionScreen extends State<QuestionScreen> {
  var currentQuestionIndex = 0;
  //excuted when the AnswerButton is clicked

  void answerQuestion(String selectedAnswer) {
    widget.onSelectAnswer(selectedAnswer);    //call the function passed from  quiz.dart
    //to move to the next question
    setState(() {
      currentQuestionIndex++;
      
    });
  }

  @override
  Widget build(context) {
    final currentQuestion = questions[currentQuestionIndex];    //to get the current question from the list questions
    return Container(
      margin: EdgeInsets.all(15), //margin
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch, //allignment
          children: [

            //question text from model class
            Text(
              currentQuestion.text,
              style: GoogleFonts.adventPro(
                color: const Color.fromARGB(255, 223, 198, 255),
                fontSize: 25,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),

            //answer button from answer button class
            //... is used to spread the list
            //... --> spread operator (
            //pullout list and made it as individual comma seperated values)
            //mapping & spreading
            ...currentQuestion.getshluffledAnswers().map((answer) {
              return AnswerButton(
                //onTap of this  button AnswerQuestion() is excuted
              answerText: answer,
                onTap:() {
                  answerQuestion(
                    answer,
                  );
 //this will give you answer coressponding to that button
 //// that answer will be passed to answerquestion function and that will be passed to quiz.dart with
 //// the help of onselectanswer function
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}

import 'package:adv_basics/answer_button.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/data/ques.dart';


import 'package:google_fonts/google_fonts.dart';

class QuestionScreen extends StatefulWidget{
 const QuestionScreen({super.key,required this.onSelectAnswer});

  final void Function(String sdanswer) onSelectAnswer;          //sdanswe
  @override
  State<QuestionScreen> createState(){
    return _QuestionScreen();

  }
}
class _QuestionScreen extends State<QuestionScreen>{

  var currentQuestionIndex = 0;
 //excuted when the AnswerButton is clicked

  void answerQuestion(String selectedAnswer){ 
    widget.onSelectAnswer(selectedAnswer);
    setState(() {
             currentQuestionIndex++;
    });
  }
  @override
  Widget build(context) {
    final  currentQuestion = questions[currentQuestionIndex];
    return 
    Container(margin: EdgeInsets.all(15),//margin
      child: SizedBox(
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,         //allignment
          children: [
          Text(currentQuestion.text ,
          style: GoogleFonts.adventPro(color: const Color.fromARGB(255, 56, 5, 77), fontSize: 25, ),
          textAlign: TextAlign.center,
          ),
          SizedBox(height: 30,),
      //pullout list and made it as individual comma seperated values)
      //mapping & spreading
          ...currentQuestion.getshluffledAnswers().map((answer) 
          {
            return AnswerButton(                                //onTap of this this button AnswerQuestion() is excuted
              answer ,
              (){
                answerQuestion(answer);                       //this will give you answer coressponding to that button
              }
              
            );
          }
          ),
        ],
        ),
      ),
    );
  }

}


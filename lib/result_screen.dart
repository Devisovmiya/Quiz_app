import 'package:adv_basics/data/ques.dart';
import 'package:flutter/material.dart';
import 'package:adv_basics/question_summary/question_summary.dart';
import 'package:google_fonts/google_fonts.dart';


class ResultScreen extends StatelessWidget{
const  ResultScreen ({super.key,
required this.choosenAnswer,
required this.onRestart,});//constructor

final void Function() onRestart;

final List<String> choosenAnswer;   //the answer selected by user

//to get the summary data
 List<Map<String,Object>> get summaryData{
        final List<Map<String,Object>> summary = [];

        //to storing question index,question,correctanswer,useranswer
        for(var i=0;i<choosenAnswer.length;i++){
          summary.add({
            'question-index':i,
            'question':questions[i].text,
            'correctAnswer':questions[i].answers[0],
            'userAnswer':choosenAnswer[i],
          },
          );
        }
        return summary;
 }

  @override
  Widget build(BuildContext context) {
   
final totalNumQuestion =questions.length;
final numCorrectAnswer = summaryData.where((data){
  return data['correctAnswer'] == data['userAnswer'];
}
).length;



    return SizedBox(//margin
      child: Container(
        width: double.infinity,
         margin: EdgeInsets.all(35),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
          Align(
            alignment: Alignment.topCenter,

            child: Text('You have answered $numCorrectAnswer  Outof $totalNumQuestion questions correctly' ,
            style:GoogleFonts.firaSans(color: const Color.fromARGB(255, 233, 24, 181),fontSize: 40, ) ,
            textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 20,),
          QuestionSummary(summaryData),
          SizedBox(height: 20,),
          //button
          OutlinedButton.icon(
            onPressed: onRestart,
          style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white),
          icon: Icon(Icons.autorenew_rounded,
          ),
          label: Text('Restart Quiz!',),
          ),
                  ],
                  ),

        ),
        );
        }
  }
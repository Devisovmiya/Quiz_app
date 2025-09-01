import 'package:flutter/material.dart';

class QuestionIdentifier extends StatelessWidget{               //to show the question number with color indication
  const QuestionIdentifier(
    {super.key, 
  required this.isCorrectAnswer,
  required this.questionIndex}
  );

  final int questionIndex;
  final bool isCorrectAnswer;     //to check the answer is correct or not boolean value

  @override
  Widget build(BuildContext context) {

   final int questionNum = questionIndex + 1;   //index start from 0 so add 1 to show question number correctly


   return Container(
    decoration: BoxDecoration(  //using ternary operator
      color: 
      isCorrectAnswer ? 
      const Color.fromARGB(255, 6, 139, 156):
      const Color.fromARGB(255, 252, 88, 76),  //if correct answer show cyan color else red color
      border: Border.all(color: const Color.fromARGB(172, 255, 255, 255),width: 10),
    shape: BoxShape.circle,
    ),
    
    //tostring for convert int to string
    
child: Text(questionNum.toString(),
      style:
  TextStyle(
  fontWeight:FontWeight.bold,
  color:const Color.fromARGB(255, 235, 196, 250))
),
   );

  }
}
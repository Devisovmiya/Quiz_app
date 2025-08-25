import 'package:flutter/material.dart';

class QuestionIdentifier extends StatelessWidget{
  const QuestionIdentifier(
    {super.key, 
  required this.isCorrectAnswer,
  required this.questionIndex}
  );

  final int questionIndex;
  final bool isCorrectAnswer;

  @override
  Widget build(BuildContext context) {
   final int questionNum = questionIndex + 1;
   return Container(
    decoration: BoxDecoration(color: isCorrectAnswer ? Colors.cyan:Colors.red,
    borderRadius:BorderRadius.circular(200),
    ),
child: Text(questionNum.toString(),
      style:
  TextStyle(
  fontWeight:FontWeight.bold,
  color:const Color.fromARGB(255, 91, 34, 114))
),
   );

  }
}
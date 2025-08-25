import 'package:flutter/material.dart';
//import 'package:adv_basics/question_screen.dart';

class AnswerButton extends StatelessWidget{
  const AnswerButton(this.answerText,this.onTap,{super.key});
final String answerText;
final void Function() onTap;

@override
  Widget build(BuildContext context){ 
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),//spacing btwn buttons(justwrap with padding)
      child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 40,vertical: 15 ),
              backgroundColor: const Color.fromARGB(255, 93, 9, 189),
            foregroundColor: Colors.white,
            shape:RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40),
            ),
            ),
           child: Text(answerText),
        
           ),
   );
    
  }
}
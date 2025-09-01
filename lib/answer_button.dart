import 'package:flutter/material.dart';


class AnswerButton extends StatelessWidget{               //answerbutton for each answer
  const AnswerButton({super.key,required this.answerText,required this.onTap});

final String answerText;
final void Function() onTap;

@override
  Widget build(BuildContext context){ 
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8), //spacing btwn buttons(justwrap with padding)
      child: ElevatedButton(
            onPressed: onTap,
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.symmetric(horizontal: 40,vertical: 15 ),     //button size between text and border
              backgroundColor: const Color.fromARGB(171, 93, 9, 189),
            foregroundColor: Colors.white, //text color
            shape:RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40),
            ),
            ),
           child: Text(answerText,
           textAlign: TextAlign.center,)
        
           ),
   );
    
  }
}
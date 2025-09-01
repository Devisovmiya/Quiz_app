import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:adv_basics/question_summary/question_identifier.dart';


class SummaryItem extends StatelessWidget{
 const SummaryItem(this.itemData,{super.key});

  final Map<String,Object> itemData;

  @override
  Widget build(BuildContext context) {
    final isCorrectAnswer =
        itemData['userAnswer'] == itemData['correctAnswer'];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  QuestionIdentifier(
                    isCorrectAnswer: isCorrectAnswer,
                   questionIndex: (itemData['question-index'])as int,
                  ),
                  SizedBox(width: 20,),
            Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  Text(itemData['question'] as String,
                  style: GoogleFonts.archivo(
                    fontSize: 20, 
                    color: Colors.white, ),
                    ),
      
                  SizedBox(height: 5,),
      
                  Text(itemData['userAnswer'] as String,
                  style: GoogleFonts.archivo(
                    fontSize: 10, 
                    color: const Color.fromARGB(255, 221, 163, 4), ),
                    ),
                  SizedBox(height: 5,),
      
                 Text(itemData['correctAnswer'] as String,
                 style: GoogleFonts.archivo(
                  fontSize: 10, 
                  color: const Color.fromARGB(255, 9, 145, 32), ),
                  ),
                
                ],
                ),
              )
            ],),
    );
    
  }
}
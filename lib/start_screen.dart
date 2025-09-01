import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
//import 'package:adv_basics/quiz.dart';

class StartScreen extends StatelessWidget{
const  StartScreen (this.startQuiz,{super.key});
final void Function() startQuiz;
  @override
  Widget build(context){
    return Center(
      child: Column(
      mainAxisSize:MainAxisSize.min,            //insteadofheight
        children:[
          Image.asset('assets/images/quiz-logo.png',
          width: 300,
          color: const Color.fromARGB(139, 250, 250, 250)),
        /*Opacity(
          opacity: 0.5,
          child: Image.asset('assets/images/quiz-logo.png',width: 300,
          ),
        ),*/
        const SizedBox(height: 80,),
        Text('Learn Flutter in fun way!',
        style:GoogleFonts.federant(color: const Color.fromARGB(255, 26, 3, 129), fontSize: 30)
        ),
  
        const SizedBox(height: 30,),
        OutlinedButton.icon
        (onPressed: () {
          startQuiz();
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: Colors.white),
          icon: Icon(Icons.ads_click_rounded,
          ),//styling the outlinedbutton
          label: const Text('Start Quiz',),
        ),
      ]
      ),
    );

  }
}
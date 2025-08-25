class QuizQuestion{
    QuizQuestion(this.text,this.answers);
    
    final String text;
    final List<String> answers;

   List<String> getshluffledAnswers(){
     final shuffledList = List.of(answers);
     shuffledList.shuffle();//utillity constructor for class
     //shuffledList. shuffle();
     return shuffledList;

   }
}
class QuizQuestion{                           //question model class with constructor
    QuizQuestion(this.text,this.answers);
    
    final String text;
    final List<String> answers;       //generic list to hold any type of data

   List<String> getshluffledAnswers(){
     final shuffledList = List.of(answers);     //to create a copy of the original list
     shuffledList.shuffle();//utillity constructor for class
     return shuffledList;

   }
}
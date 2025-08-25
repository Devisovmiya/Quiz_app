import 'package:flutter/material.dart';
import 'package:adv_basics/question_summary/summary_item.dart';

class QuestionSummary extends StatelessWidget{
  const QuestionSummary(this.summaryData,{super.key});
  final List<Map<String,Object>>summaryData;
  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 300,

      child: SingleChildScrollView(               //make this part scrolable
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: summaryData.map(
            (data) 
          {
            return SummaryItem(data);
        },
        ).toList(),                  //map will return iterable object CONVERT into list
        ),
      ),
    );
  }
}
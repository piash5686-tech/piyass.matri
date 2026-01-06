import 'package:flutter/material.dart';

import '../widgets/Tm_app_bar.dart';
import '../widgets/task_count_by_status.dart';
import '../widgets/task_crad.dart';

class NewTaskScreen extends StatefulWidget {
  const NewTaskScreen({super.key});

  @override
  State<NewTaskScreen> createState() => _NewTaskScreenState();
}

class _NewTaskScreenState extends State<NewTaskScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: TMAppbar(),
      body: Column(
        children: [
          SizedBox(
            height: 15,
          ),
          SizedBox(
            height: 90,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              itemBuilder: (context, index) {
                return TaskCountByStatus(
                  title: 'Canclled',
                  count: index + 5,
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  width: 4,
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
            
              itemCount: 8,
                itemBuilder:(context ,index){
                return TaskCrad();
                } ,
                separatorBuilder: (context ,index){
                return SizedBox(height: 4,);
                },
                ),
          )

        ],
      ),
    );
  }
}



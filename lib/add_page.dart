import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit_exp_450/list_cubit.dart';

class AddPage extends StatelessWidget {
  var titleController = TextEditingController();
  var descController = TextEditingController();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add Page')),
      body: Center(child: Padding(
        padding: const EdgeInsets.all(11.0),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: "Title",
                hintText: "Enter your title here..",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(21)
                )
              ),
            ),
            SizedBox(
              height: 11,
            ),
            TextField(
              maxLines: 4,
              controller: descController,
              decoration: InputDecoration(
                alignLabelWithHint: true,
                  labelText: "Title",
                  hintText: "Enter your title here..",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21)
                  )
              ),
            ),
            SizedBox(
              height: 11,
            ),
            Row(
              children: [
                OutlinedButton(onPressed: (){
                  context.read<ListCubit>().addData(map: {
                    "title": titleController.text,
                    "desc": descController.text
                  });
                  Navigator.pop(context);
                }, child: Text('Add')),
                OutlinedButton(onPressed: (){
                  Navigator.pop(context);
                }, child: Text('Cancel')),
              ],
            )
          ],
        ),
      )),
    );
  }
}

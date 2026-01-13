import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit_exp_450/list_cubit.dart';
import 'package:todo_cubit_exp_450/list_state.dart';

import 'add_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: BlocBuilder<ListCubit, ListState>(
        builder: (_, state) {
          return state.mData.isNotEmpty
              ? ListView.builder(
                  itemCount: state.mData.length,
                  itemBuilder: (_, index) {
                    return ListTile(
                      title: Text(state.mData[index]["title"]),
                      subtitle: Text(state.mData[index]["desc"]),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () {
                              context.read<ListCubit>().updateData(
                                updatedMap: {
                                  "title": "Updated Title",
                                  "desc": "Updated Description",
                                },
                                index: index,
                              );
                            },
                            icon: Icon(Icons.edit),
                          ),
                          IconButton(
                            onPressed: () {
                              context.read<ListCubit>().deleteData(
                                index: index,
                              );
                            },
                            icon: Icon(Icons.delete, color: Colors.red),
                          ),
                        ],
                      ),
                    );
                  },
                )
              : Center(child: Text('No data yet!!'));
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(context, MaterialPageRoute(builder: (_) => AddPage()));
        },
        child: Icon(Icons.add),
      ),
    );
  }
}

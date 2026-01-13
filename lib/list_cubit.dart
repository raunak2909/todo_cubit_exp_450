import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_cubit_exp_450/list_state.dart';

class ListCubit extends Cubit<ListState> {
  ListCubit() : super(ListState(mData: []));

  ///events
  void addData({required Map<String, dynamic> map}) {
    List<Map<String, dynamic>> currData = state.mData;
    currData.add(map);
    emit(ListState(mData: currData));
  }

  void updateData({
    required Map<String, dynamic> updatedMap,
    required int index,
  }) {
    List<Map<String, dynamic>> currData = state.mData;
    currData[index] = updatedMap;
    emit(ListState(mData: currData));
  }

  void deleteData({required int index}) {
    List<Map<String, dynamic>> currData = state.mData;
    currData.removeAt(index);
    emit(ListState(mData: currData));
  }
}

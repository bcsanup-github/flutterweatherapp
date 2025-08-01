import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/bloc/task_event.dart';
import 'package:todo_app/bloc/task_state.dart';
import 'package:todo_app/models/task.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  TaskBloc() : super(TaskInitial()) {
    on<LoadInitialTasks>(_onLoadInitialTasks);
    on<AddTask>(_onAddTask);
    on<UpdateTask>(_onUpdateTask);
    on<DeleteTask>(_onDeleteTask);
  }

  void _onLoadInitialTasks(LoadInitialTasks event, Emitter<TaskState> emit) {
    // Static initial tasks
    final initialTasks = [
      Task.create('Complete homework'),
      Task.create('Buy groceries'),
      Task.create('Netflix Subscription'),
      Task.create('Food and dining'),
    ];
    emit(TaskLoaded(tasks: initialTasks));
  }

  void _onAddTask(AddTask event, Emitter<TaskState> emit) {
    final state = this.state;
    if (state is TaskLoaded) {
      emit(TaskLoaded(
        tasks: List.from(state.tasks)..add(event.task),
      ));
    }
  }

  void _onUpdateTask(UpdateTask event, Emitter<TaskState> emit) {
    final state = this.state;
    if (state is TaskLoaded) {
      final updatedTasks = state.tasks.map((task) {
        return task.id == event.task.id ? event.task : task;
      }).toList();
      emit(TaskLoaded(tasks: updatedTasks));
    }
  }

  void _onDeleteTask(DeleteTask event, Emitter<TaskState> emit) {
    final state = this.state;
    if (state is TaskLoaded) {
      final updatedTasks = state.tasks.where((task) => task.id != event.taskId).toList();
      emit(TaskLoaded(tasks: updatedTasks));
    }
  }
}
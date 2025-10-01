import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/mock_data/mock_menu.dart';
import '../../../domain/entities/menu_item.dart';

part 'menu_event.dart';
part 'menu_state.dart';

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  MenuBloc() : super(MenuInitial()) {
    on<LoadMenuEvent>((event, emit) async {
      emit(MenuLoading());
      await Future.delayed(Duration(seconds: 1)); // simulate network delay
      try {
        final List<MenuItem> items = mockMenuItems;
        emit(MenuLoaded(items));
      } catch (e) {
        emit(MenuError("Failed to load menu"));
      }
    });
  }
}
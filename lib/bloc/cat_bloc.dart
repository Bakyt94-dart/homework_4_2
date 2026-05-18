import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_homework_2/api/cat_api_service.dart';
import 'cat_event.dart';
import 'cat_state.dart';

class CatBlock extends Bloc<CatEvent, CatState> {
  final CatApiService catApiService = CatApiService();

  CatBlock() : super(CatInitialState()) {
    on<GetRandomCatImageEvent>((event, emit) async {
      emit(CatLoadingState());
      
      try {
        final String imageUrl = await catApiService.getRandomCatImage();
        emit(CatLoadedState(catImage: imageUrl));
      } catch (e) {
        print(e);
        emit(CatErrorState());
      }
    });
  }
}
abstract class CatState {}

class CatInitialState extends CatState {}

class CatLoadingState extends CatState {}

class CatErrorState extends CatState {}

class CatLoadedState extends CatState {
  final String catImage;
  CatLoadedState({required this.catImage});

}

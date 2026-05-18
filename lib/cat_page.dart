import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_homework_2/bloc/cat_bloc.dart';
import 'package:flutter_homework_2/bloc/cat_event.dart';
import 'package:flutter_homework_2/bloc/cat_state.dart';

class CatPage extends StatefulWidget {
  @override
  _CatPageState createState() => _CatPageState();
}

class _CatPageState extends State<CatPage> {
  final CatBlock catBlock = CatBlock();

  @override
  void initState() {
    super.initState();
    catBlock.add(GetRandomCatImageEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Random Cat Image')),
      body: Center(
        child: BlocBuilder<CatBlock, CatState>(
          bloc: catBlock,
          builder: (context, state) {
            if (state is CatLoadingState) {
              return CircularProgressIndicator();
            } else if (state is CatErrorState) {
              return Text('Ошибка загрузки кота',
                style: TextStyle(color: Colors.red, fontSize: 20),
              );
            } else if (state is CatLoadedState) {
              return Image.network(
                state.catImage,
                fit: BoxFit.cover,
                height: 2046,
                width: 2370,
              );
            }
            return Text('Нажмите на кнопку, чтобы появился котик');
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          catBlock.add(GetRandomCatImageEvent());
        },
        child: Icon(Icons.refresh),
      ),
    );
  }
}
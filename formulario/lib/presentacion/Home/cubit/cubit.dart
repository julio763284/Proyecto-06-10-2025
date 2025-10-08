import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:formulario/presentacion/Home/cubit/cubitstate.dart';
import 'package:formulario/presentacion/Home/models/Agente.dart';


class LogicaHomepage extends Cubit<Estadoshomepage> {
  LogicaHomepage() : super(InicialHomepage());
  void peticiondatos() async {
    Dio diocubit = Dio();
    emit(LoadingHomepage());
    await Future.delayed(Duration(seconds: 2));
    String url = "https://gist.githubusercontent.com/julio763284/6ed121035f47c4cef86435635171e811/raw/63fde16cec92adc157856d0420dab31c77b7ee2c/gistfile1.txt";
    try {
      final respuesta = await diocubit.get(url);
      if (respuesta.statusCode == 200) {
        dynamic datos = jsonDecode(respuesta.data);
        Agente oficial01 = Agente(datos);
        emit(ExitosoHomepage(oficial01.grado, oficial01.nombre, oficial01.placa, oficial01.tiempodeServicio),
        );
      } else {
        emit(Errorhomepage());
      }
    } catch (a) {
      emit(Errorhomepage());
    }
  }
}
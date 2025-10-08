import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:formulario/presentacion/Login/bloc/state.dart';
import 'package:formulario/presentacion/Login/bloc/event.dart';


class Logicaformulario extends Bloc<Eventos, Estadosformulario> {
  Logicaformulario() : super(EstadoInicial()) {
    on<Enviardatos>((event, emit) async {
      emit(EstadoLoading());
      await Future.delayed(Duration(seconds: 3));
      emit(EstadoExitoso());
    });
  }
}
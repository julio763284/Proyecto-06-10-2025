import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formulario/presentacion/Home/cubit/cubit.dart';
import 'package:formulario/presentacion/Home/cubit/cubitstate.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: 0.0,
            bottom: 0.0,
            left: 0.0,
            right: 0.0,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("FondoHomepage02redi.jpg"),
                  fit: BoxFit.cover,
                  opacity: 0.8,
                ),
              ),
            ),
          ),
          Positioned(
            top: 20.0,
            bottom: 20.0,
            left: 20.0,
            right: 20.0,
            child: Container(
              height: 100.0,
              width: 100.0,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30.0),
                color: Color.fromARGB(100, 0, 0, 0),
              ),
              child: Column(
                children: [
                  SizedBox(height: 40.0),
                  Text(
                    "OFICIAL",
                    style: TextStyle(
                      fontStyle: FontStyle.italic,
                      fontSize: 35.0,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 10.0),
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(360.0),
                      image: DecorationImage(
                        image: AssetImage("Reservistaredimensionado.jpg"),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(height: 20.0),
                  BlocBuilder<LogicaHomepage, Estadoshomepage>(
                    builder: (context, state) {
                      if (state is EstadoHomeLoading) {
                        return HomeviewLoading();
                      } else if (state is EstadoHomeExitoso){
                        print(state.grado);
                        print(state.nombre);
                        print(state.placa);
                        print(state.servicio);
                        return HomeviewSuccess(grado: state.grado, nombre: state.nombre, placa: state.placa, servicio : state.servicio);
                      } else if (state is EstadoHomeFailure){
                        return HomeviewFailure();
                      } else{
                        return HomeviewFailure();
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
import "package:flutter/material.dart";
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:formulario/presentacion/Home/Homepage/Home.dart';
import 'package:formulario/presentacion/Login/bloc/bloc.dart';
import 'package:formulario/presentacion/Login/bloc/state.dart';
import 'package:formulario/presentacion/Login/widgets/Initial.dart';
import 'package:formulario/presentacion/Login/widgets/Loading.dart';
import 'package:formulario/presentacion/Login/widgets/failure.dart';


class Login extends StatelessWidget {
  const Login({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => Logicaformulario(),
        child: BlocConsumer<Logicaformulario, Estadosformulario>(
              listener: (context, state) {
                if (state is EstadoExitoso) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
                }
              },
              builder: (context, state) {
                return BlocBuilder<Logicaformulario, Estadosformulario>(
                    builder: (context, state) {
                      if (state is EstadoInicial) {
                      return FormularioInicial();  
                      } else if(state is EstadoLoading){
                      return FormularioCargando();
                      } else if(state is EstadoFallo){
                        return FormularioError();
                      } 
                    },
                  );
              },
            ),
      ),
        );
  }
}

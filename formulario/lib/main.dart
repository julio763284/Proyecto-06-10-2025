import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:formulario/presentacion/Login/Login/Login.dart';

void main(){
  runApp(app());
}

class app extends StatelessWidget {
  const app({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Login(),
      ),
      );
  }
}













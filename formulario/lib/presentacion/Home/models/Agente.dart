import 'package:flutter/material.dart';

class Agente {
  String? grado;
  String? nombre;
  String? placa;
  String? tiempodeServicio;

  Agente(Map json){
  grado = json["grado"];
  nombre = json["nombre"];
  placa = json["placa"];
  tiempodeServicio = json["añosdeservicio"];
  }
}









import 'package:flutter/material.dart';
//PARA ELEMENTOS QUE NO CAMBIAN ESTÁ BIEN EXTENDIDO PERO SI HAY ELEMNTOS QUE CAMBIAN USAR EL STATEFULWIDGET
class DefaultTextField extends StatelessWidget{
  String label;
  IconData icon;
  final Function(String text) onChanged;
  bool obscureText;
  DefaultTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.onChanged,
    this.obscureText = false
  });
  
  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (text){
        onChanged(text);
      },
      obscureText: obscureText,
      decoration: InputDecoration(
        label: Text(label, style: TextStyle(color: Colors.white)),
        prefixIcon: Icon(icon, color: Colors.white),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white
          )
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Colors.white
          )
        ),
      ),
      style: TextStyle(
        color: Colors.white
      ),
    );
  }

}
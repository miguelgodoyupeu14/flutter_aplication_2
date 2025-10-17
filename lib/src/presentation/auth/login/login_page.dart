import 'package:flutter/material.dart';
import '../../widgets/default_text_field.dart';

class LoginPage extends StatelessWidget{
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Image.asset(
              'assets/img/fondito.png',
              width: MediaQuery.of( context).size.width,
              height: MediaQuery.of( context).size.height,
              fit: BoxFit.cover,
              color: Colors.black45,
              colorBlendMode: BlendMode.darken,
            ),
            Container(
              width: MediaQuery.of( context).size.width*0.85,
              height: MediaQuery.of( context).size.height*0.75,
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 255, 255, 0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person,
                    size: 125,
                    color: Colors.white,
                  ),
                  Text(
                    'LOGIN',
                    style: TextStyle(
                      fontSize: 40,
                      color: Colors.white
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 25, right:25),
                    child: DefaultTextField(
                      label: 'Email',
                      icon: Icons.email,
                      onChanged: (text) {
                        // Handle email change
                      },
                    ),  
                  ),
                  Container(
                    margin: EdgeInsets.only(left: 25, right:25),
                    child: DefaultTextField(
                      label: 'Password',
                      icon: Icons.lock,
                      onChanged: (text) {
                        // Handle email change
                      },
                      obscureText: true,
                    ),  
                  ),
                  Container(
                    width: MediaQuery.of( context).size.width,
                    height: 50,
                    margin: EdgeInsets.only(left: 25, right:25, top: 25, bottom: 15),
                    child: ElevatedButton(
                      onPressed: (){}, 
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                      ),
                      child: Text(
                        'INICIAR SESIÓN',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold
                        ),
                      )
                    ),
                  )
                ],
              )
            )
          ]
        ),
      )
    );
  }
}
import "package:flutter/material.dart";
import "package:go_router/go_router.dart";
import "package:tarea/widget/textfiel_login.dart";



class Registrarse extends StatefulWidget {
   const Registrarse({
    super.key,
    
    });
  @override
  State<Registrarse> createState() => _RegistrarseState();

}

class _RegistrarseState extends State<Registrarse> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  
  bool _obscurePassword = true;

  
 
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black26,
      body:SafeArea(
        child:Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            
            
            children: [
              // Espacio superior
              Center(
                child:Text(
                  'Registrate :D',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white70,
                    )
                ),
            ),

            SizedBox(height: 20), 

          // TextFiel del nombre de usuario
            TextfielLogin(
              controller: usernameController,
              keyboardType: TextInputType.text,
              labelText: 'Nombre de Usuario', 
              icon: Icon(Icons.person), 
            ),

            

           //TexFiel del numero de telefono
            SizedBox(height: 20),
            TextfielLogin(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              labelText: 'Número de Teléfono', 
              icon: Icon(Icons.phone), 
            ),  

            //TexFiel del Correo Institucional
            SizedBox(height: 20),
            TextfielLogin(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              labelText: 'Correo Institucional', 
              icon: Icon(Icons.email), 
            ), 

            //TexFiel de contraseña
            SizedBox(height: 20),
            TextfielLogin(
              controller: passwordController,
              keyboardType: TextInputType.text,
              obscureText: _obscurePassword,
              labelText: 'Contraseña', 
              icon: Icon(Icons.password),
              suffixIcon: IconButton(
                icon: Icon(
                  _obscurePassword ? Icons.visibility : Icons.visibility_off
                ),
                onPressed: (){  
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                },
              ),
            ),

        
          
          //PRUEBA
            
           // Botón de inicio de sesión
            SizedBox(height: 40),
            SizedBox(
              width: double.infinity, 
              child: ElevatedButton(
                onPressed: () {
                  // cuando le falta de rellenar los textfields
                  if(usernameController.text.isEmpty ||
                      passwordController.text.isEmpty ||
                      phoneController.text.isEmpty ||
                      emailController.text.isEmpty) {
                    showDialog(
                      context: context,
                      builder:(context){
                        return AlertDialog(
                          title: Text('Opa!'),
                          content: Text('Por favor rellenar todos los campos.'),
                          actions: [
                            TextButton(onPressed: context.pop, child: Text('Aceptar'))
                          ],
                        );
                      }
                      );
                    return;
                    }
                  // cuando la contraseña es menor a 6 caracteres
                  if(passwordController.text.length<6 || !passwordController.text.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>_\-+=]'))) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                        action: SnackBarAction(
                        label: 'Cerrar', 
                        onPressed: (){}),
                        content: Text('La contraseña debe al menos llevar un caracter especial o ser mayor de 6 digitos.') 
                      
                      )
                    );
                    return;
                  }
                   
                  
                  // el correo institucional bien ingresado
                  if(!emailController.text.contains('@unah.hn')){
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: Colors.red,
                        duration: Duration(seconds: 2),
                        action: SnackBarAction(
                        label: 'Cerrar', 
                        onPressed: (){}),
                        content: Text('El correo institucional esta mal ingresado.') 
                      
                      )
                    );
                    return;
                  }
                 
                  context.push('/home');
                  
                },
                child: Text(
                  'Registrarse',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),),
              ),
            ),
            
            ],
            )
        ) 
      )
    );
  }
}
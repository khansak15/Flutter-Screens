import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        primarySwatch: Colors.red, 
      ),
       home: Scaffold(
        appBar: AppBar(
          title: Text('Login'), 
        ),
        body: SingleChildScrollView(
          
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo Image
              Padding(
                padding: const EdgeInsets.only(top: 30.0),
                child: Center(
                  child: Container(
                    width: 100,
                    height: 100,
                    child: Image.asset('assets/images/logo.png')),
                ),
              ),
            
            SizedBox(height: 15),
            //welcome text
            Text(
              'Welcome Back', style: TextStyle(
                fontFamily: 'FontMain',
                fontSize: 28,
                color:Colors.black,
                fontWeight: FontWeight.w900,
                ), 
              ), 
              Text(
                'Sign in to continue', style: TextStyle(
                fontFamily: 'FontMain',
                fontSize: 17,
                color:Colors.grey.shade700,
                fontWeight: FontWeight.w300,
                ), 
              ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical:30),
              child: Form(
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: TextFormField(//takes input from user
                        keyboardType:  TextInputType.emailAddress, //input type
                        decoration: InputDecoration(
                          hintText: 'Email',
                          prefixIcon:  Icon(Icons.email),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        onChanged: (String value){
                                    
                        }, 
                        validator: (value){
                          return value!.isEmpty ? 'Enter Email': null;
                        },
                      ),
                    ),
              
                    SizedBox(height: 15,), 
              
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: TextFormField(//takes input from user
                      
                        keyboardType:  TextInputType.visiblePassword, //input type
                        decoration: InputDecoration(
                          hintText: 'Password',
                          prefixIcon:  Icon(Icons.lock),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(15), // Add rounded corners
                          ),
                        ),
                        onChanged: (String value){
                                    
                        }, 
                        validator: (value){
                          return value!.isEmpty ? 'Enter Password': null;
                        },
                      ),
                    ),

                    SizedBox(height: 20,), 

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 35),
                      child: MaterialButton(
                        minWidth: double.infinity,
                        height: 60,
                        color: Colors.red.shade900,
                        textColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15), // Rounded corners
                          ),
                        onPressed: () {},
                        child: Text('Sign In', style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'FontMain',
                        ),
                        ),
                      ),
                    ),
                    

                    SizedBox(height: 30,), 

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Don't have an account?", 
                          style: TextStyle(
                            fontFamily: 'FontMain',
                            fontSize: 17,
                            color:Colors.grey.shade700,
                            fontWeight: FontWeight.w300,
                          ), 
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                          " Sign up", 
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'FontMain',
                            fontSize: 17,
                            color:Colors.blueAccent,
                          ),
                        ),
                        ),
                      ],
                    ),

                    SizedBox(height: 25,), 

                    TextButton(
                          onPressed: () {},
                          child: Text(
                          "Forgot password?", 
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'FontMain',
                            fontSize: 17,
                            color:Colors.blueAccent,
                          ),
                        ),
                        ),

                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:smart_laundry_2590/screens/login_screen.dart';

class WelcomeScreen extends StatelessWidget{
  const WelcomeScreen({super.key});
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF5FE),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context,constraints){
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset('lib/assets/logo.png', width: 80, height: 80,),
                      const Text('Smart Laundry', 
                        style: TextStyle(
                          fontSize: 24, 
                          fontWeight: FontWeight.w900, 
                          color: Color(0xFF093A9F)
                        )
                      ),

                      const SizedBox(height: 30,), //jeda
                      Image.asset('lib/assets/laundry.png', width: 350),
                      
                      const SizedBox(height: 30,), //jeda
                      const Text('Kelola laundry \nlebih mudah', 
                        style: TextStyle(
                          fontSize: 24, 
                          fontWeight: FontWeight.w900, 
                          color: Color(0xFF093A9F)
                        )
                      ),

                      const SizedBox(height: 20,), //jeda
                      const Text('Transaksi cepat, operasional tertata.', 
                        style: TextStyle(
                          fontSize: 20, 
                          color: Color(0xFF093A9F)
                        )
                      ),

                      const SizedBox(height: 30,), //jeda
                      ElevatedButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen()
                          )
                        ), 
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF093A9F),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(

                          borderRadius:
                          BorderRadius.circular(10),
                          ),

                          padding: const

                          EdgeInsets.symmetric(horizontal: 100, vertical: 15),
                        ),
                        child: const Text('Masuk',
                          style: TextStyle(
                            fontSize: 20
                          ),
                        )
                      ),

                      const SizedBox(height: 30,), //jeda
                      const Text('Untuk Owner dan Staff', 
                        style: TextStyle(
                          fontSize: 14, 
                        )
                      ),
                    ],
                  ),
                ),
              ),
            );
          } 
        ),
      ),
    );
  }
  
}
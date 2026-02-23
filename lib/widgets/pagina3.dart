// --- PANTALLA 3 ---
import 'package:flutter/material.dart';
class TerceraPagina extends StatelessWidget {
  const TerceraPagina({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tercera página", 
          style: TextStyle(color: Color(0xFF4A148C)) // Morado fuerte (Deep Purple)
        ),
        backgroundColor: Colors.grey.shade200, // Gris claro
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.blue.shade200, // Azul claro
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    // Fix: Replaced .withOpacity() with .withAlpha() to avoid deprecation warning
                    // and precision loss. Calculate alpha value (0-255) from opacity (0.0-1.0).
                    color: Colors.black.withAlpha((255 * 0.1).round()), 
                    blurRadius: 10,
                    spreadRadius: 5,
                  )
                ],
              ),
              child: const Center(
                child: Text("Contenedor", style: TextStyle(color: Colors.blueGrey)),
              ),
            ),
            const SizedBox(height: 30),
            TextButton.icon(
              onPressed: () => Navigator.popUntil(context, ModalRoute.withName('/')),
              icon: const Icon(Icons.home),
              label: const Text("Volver al Inicio"),
            ),
          ],
        ),
      ),
    );
  }
}
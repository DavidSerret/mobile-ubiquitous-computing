// =====================================================================
// PART 1 / Flutter Widget Structure
// Objetivo: entender main(), runApp(), MaterialApp, Scaffold y AppBar,
// y mostrar un texto con estilo en el centro de la pantalla.
// =====================================================================

// Importa la librería Material de Flutter. Sin ella no existirían
// widgets como MaterialApp, Scaffold, AppBar, Text ni la clase Colors.
import 'package:flutter/material.dart';

// main() es el punto de entrada: lo primero que ejecuta Dart al arrancar.
void main() {
  // runApp() recibe el widget raíz y lo monta en la pantalla.
  // const: MyApp nunca cambia, así que Flutter puede crearlo una sola
  // vez y reutilizarlo (más eficiente).
  runApp(const MyApp());
}

// MyApp es el widget raíz. Hereda de StatelessWidget porque esta pantalla
// no tiene datos que cambien con el tiempo (no tiene estado).
class MyApp extends StatelessWidget {
  // Constructor. {super.key} pasa la "key" opcional a la clase padre;
  // Flutter usa las keys para identificar widgets al reconstruir.
  // Es const para poder crear MyApp como constante en main().
  const MyApp({super.key});

  // @override: estamos reescribiendo un método heredado de StatelessWidget.
  // Si escribimos mal el nombre del método, el compilador nos avisa.
  @override
  // build() describe la interfaz: devuelve el árbol de widgets a dibujar.
  // context indica dónde está este widget dentro del árbol (tema, tamaño...).
  Widget build(BuildContext context) {
    // MaterialApp configura toda la app con el estilo Material Design
    // (tema, navegación, textos...). Es la raíz visual de la app.
    return MaterialApp(
      // Oculta la etiqueta roja "DEBUG" de la esquina superior derecha.
      debugShowCheckedModeBanner: false,

      // home: la primera pantalla que se muestra.
      // Scaffold da la estructura típica de una pantalla: barra superior,
      // cuerpo, botón flotante, menú lateral...
      home: Scaffold(
        // appBar: la barra de arriba.
        appBar: AppBar(
          // Título de la barra. const porque el texto no cambia nunca.
          title: const Text('My First App'),
          // Color de fondo de la barra.
          backgroundColor: Colors.blue,
        ),

        // body: el contenido principal, debajo del AppBar.
        // Center coloca a su hijo en el centro (horizontal y vertical).
        // const porque todo lo que hay dentro es fijo.
        body: const Center(
          // Center solo admite UN hijo, por eso es child y no children.
          child: Text(
            'Hello Flutter!', // El texto que se muestra.
            // TextStyle define la apariencia del texto.
            style: TextStyle(
              // Tamaño en píxeles lógicos: se adaptan a la densidad de
              // cada pantalla, así se ve igual en móviles distintos.
              fontSize: 25,
              color: Colors.black, // Color del texto.
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================================
// CÓMO EJECUTARLO EN FORMATO MÓVIL DESDE VS CODE
// 1. Guarda el archivo: Ctrl + S.
// 2. Abajo a la derecha, en la barra azul, pulsa el nombre del dispositivo
//    (o Ctrl + Shift + P > "Flutter: Select Device") y elige
//    "Pixel 8 (mobile emulator)". Si está apagado, VS Code lo arranca.
// 3. Pulsa F5 (o Run > Start Debugging). La app se abre en el emulador.
// 4. Pon la ventana del emulador al lado de VS Code: Win + Flecha derecha.
// 5. Cada cambio: guarda con Ctrl + S y se aplica solo (hot reload).
//    Si algo no se actualiza, reinicia con Ctrl + Shift + F5 (hot restart).
// 6. Para parar: Shift + F5.
// Opción ligera si el portátil va lento: elige "Chrome (web)" en el paso 2,
// y en Chrome pulsa F12 y luego Ctrl + Shift + M para ver la app con
// tamaño de móvil (elige "Pixel 7" arriba).
// Por terminal: "flutter emulators launch Pixel_8" y luego "flutter run".
// =====================================================================

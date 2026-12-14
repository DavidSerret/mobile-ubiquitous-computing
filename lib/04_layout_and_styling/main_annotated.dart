// =====================================================================
// PART 2 / Flutter Layout & Styling
// Objetivo: organizar widgets en vertical (Column) y horizontal (Row),
// controlar espacios con Padding y SizedBox, y dar estilo a un avatar,
// textos y una caja redondeada con información.
// =====================================================================

// Librería Material: da todos los widgets visuales y la clase Colors.
import 'package:flutter/material.dart';

// Punto de entrada de la app.
void main() {
  // Monta MyApp como widget raíz. const porque nunca cambia.
  runApp(const MyApp());
}

// Widget raíz. StatelessWidget porque el perfil es fijo: no hay datos
// que cambien mientras la app está abierta.
class MyApp extends StatelessWidget {
  // Constructor const con la key opcional heredada.
  const MyApp({super.key});

  // Reescribimos build(), heredado de StatelessWidget.
  @override
  Widget build(BuildContext context) {
    // build() devuelve el árbol de widgets que Flutter dibuja.
    return MaterialApp(
      // Quita la etiqueta "DEBUG".
      debugShowCheckedModeBanner: false,

      // Pantalla principal con estructura Scaffold.
      home: Scaffold(
        // Barra superior.
        appBar: AppBar(
          title: const Text('My Profile'), // Título de la barra.
          backgroundColor: Colors.blue, // Fondo azul.
          // foregroundColor colorea el contenido de la barra (título e
          // iconos). Blanco para que contraste bien con el azul.
          foregroundColor: Colors.white,
        ),

        // Center centra todo el bloque del perfil en la pantalla.
        // Aquí no es const porque dentro hay un Container con
        // BoxDecoration, que no se puede crear como constante.
        body: Center(
          // Padding añade margen interior alrededor de su hijo, para que
          // el contenido no toque los bordes de la pantalla.
          child: Padding(
            // EdgeInsets.all(20): 20 píxeles lógicos en los cuatro lados.
            padding: const EdgeInsets.all(20),

            // COLUMN EXTERIOR: coloca sus hijos uno debajo de otro
            // (avatar, nombre, carrera, caja de información).
            child: Column(
              // Centra los hijos en el eje principal de la Column, que es
              // el vertical. En una Row el eje principal sería el horizontal.
              mainAxisAlignment: MainAxisAlignment.center,

              // Lista de hijos de la Column exterior. Es children (plural)
              // porque Column puede tener muchos hijos, a diferencia de
              // Center o Padding, que solo tienen un child.
              children: [
                // CircleAvatar: círculo típico para fotos de perfil.
                const CircleAvatar(
                  radius: 45, // Radio de 45, o sea, 90 de diámetro.
                  backgroundColor: Colors.blue, // Fondo del círculo.
                  // Icono dentro del círculo, en lugar de una foto.
                  child: Icon(
                    Icons.person, // Icono de persona (iconos de Material).
                    size: 55, // Tamaño del icono.
                    color: Colors.white, // Blanco para contrastar.
                  ),
                ),

                // SizedBox vacía usada como separador. height porque en una
                // Column los elementos van en vertical: el hueco es vertical.
                const SizedBox(height: 20),

                // Nombre del perfil.
                const Text(
                  'Adib Baihaqi',
                  style: TextStyle(
                    fontSize: 26, // Grande: es el dato más importante.
                    fontWeight: FontWeight.bold, // Negrita para destacar.
                    color: Colors.black,
                  ),
                ),

                // Hueco pequeño: nombre y carrera van juntos visualmente.
                const SizedBox(height: 8),

                // Carrera: más pequeña y en gris porque es información
                // secundaria (jerarquía visual).
                const Text(
                  'Software Engineering',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                // Hueco grande para separar la cabecera de la caja de datos.
                const SizedBox(height: 30),

                // Container: caja que permite dar tamaño, relleno, color y
                // forma a su contenido.
                Container(
                  // double.infinity: ocupa todo el ancho disponible.
                  width: double.infinity,
                  // Relleno interior para que los datos no toquen el borde.
                  padding: const EdgeInsets.all(20),

                  // BoxDecoration define el aspecto de la caja.
                  decoration: BoxDecoration(
                    // Azul muy claro. shade50 es el tono más suave de la
                    // paleta azul de Material.
                    color: Colors.blue.shade50,
                    // Esquinas redondeadas con radio 15.
                    borderRadius: BorderRadius.circular(15),
                  ),

                  // COLUMN INTERIOR: apila las filas de información.
                  // Es const porque todo lo que contiene es fijo.
                  child: const Column(
                    // Lista de hijos de la Column interior: las filas
                    // y los huecos entre ellas.
                    children: [
                      // ROW: coloca sus hijos uno al lado del otro.
                      Row(
                        // Cada Row tiene su PROPIA lista children porque
                        // agrupa su icono y su texto en una sola línea.
                        children: [
                          Icon(
                            Icons.school, // Icono de graduación.
                            color: Colors.blue,
                          ),
                          // width porque en una Row el hueco es horizontal
                          // (separa el icono del texto a su derecha).
                          SizedBox(width: 15),
                          Text('Student ID: 123456'),
                        ],
                      ),

                      // Hueco vertical entre filas (estamos en una Column).
                      SizedBox(height: 20),

                      Row(
                        children: [
                          Icon(
                            Icons.favorite, // Corazón: algo que te gusta.
                            color: Colors.blue,
                          ),
                          SizedBox(width: 15),
                          Text('Hobby: Running'),
                        ],
                      ),

                      SizedBox(height: 20),

                      Row(
                        children: [
                          Icon(
                            Icons.location_on, // Chincheta de mapa.
                            color: Colors.blue,
                          ),
                          SizedBox(width: 15),
                          Text('Location: Kuala Lumpur'),
                        ],
                      ),
                    ], // Fin de los hijos de la Column interior.
                  ),
                ),
              ], // Fin de los hijos de la Column exterior.
            ),
          ),
        ),
      ),
    );
  }
}

// =====================================================================
// CÓMO EJECUTARLO EN FORMATO MÓVIL DESDE VS CODE
// 1. Guarda: Ctrl + S.
// 2. Abajo a la derecha (barra azul) elige "Pixel 8 (mobile emulator)",
//    o Ctrl + Shift + P > "Flutter: Select Device".
// 3. F5 para ejecutar. Pon el emulador al lado: Win + Flecha derecha.
// 4. Cambios: Ctrl + S (hot reload). Si no cambia: Ctrl + Shift + F5.
// 5. Parar: Shift + F5.
// Opción ligera: "Chrome (web)" y en Chrome F12 + Ctrl + Shift + M.
// =====================================================================

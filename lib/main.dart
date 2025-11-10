import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Budget App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        // Color de fondo general
        scaffoldBackgroundColor: const Color(0xFFF7F8FA), 
      ),
      home: DashboardPage(),
    );
  }
}

class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // Padding lateral solo para el SingleChildScrollView
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // El header ahora contiene su propio padding interno y superior (para el notch)
            _buildHeader(), 
            const SizedBox(height: 20),
            _buildBudgetCard(),
            const SizedBox(height: 20),
            _buildTabSection(), // NUEVA SECCIÓN DE PESTAÑAS
            const SizedBox(height: 20),
            _buildCategoriesSection(),
          ],
        ),
      ),
    );
  }

  // 🧩 Encabezado completo dentro de una Tarjeta (Altura reducida)
  Widget _buildHeader() {
    return Container(
      // Padding interno del recuadro
      padding: const EdgeInsets.fromLTRB(16, 30, 16, 12), 
      margin: const EdgeInsets.only(bottom: 8), // Pequeño margen debajo de la tarjeta
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 10,
            spreadRadius: 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Imagen + nombre
          Row(
            children: [
              // 1. Contenedor exterior para el borde y el color de fondo
              Container(
                // AJUSTE CLAVE: Cuadrado redondeado
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  borderRadius: BorderRadius.circular(10), 
                ),
                padding: const EdgeInsets.all(2),
                // 2. El widget de imagen interior
                child: ClipRRect( // Usamos ClipRRect para aplicar el borde redondeado a la imagen
                  borderRadius: BorderRadius.circular(8), // Bordes un poco más pequeños para la imagen interna
                  child: const CircleAvatar( // Mantenemos CircleAvatar pero lo usamos como un cuadrado forzado
                    radius: 20,
                    // Nota: 'assets/images/yo.png' debe existir en tu proyecto para que la imagen cargue
                    backgroundImage: AssetImage('assets/images/Foto_perfil.PNG'), 
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Store Name',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 121, 4, 171),
                ),
              ),
            ],
          ),

          // Íconos de notificación y menú
          Row(
            children: [
              _buildIconBox(
                icon: Icons.notifications_none,
                hasDot: true,
              ),
              const SizedBox(width: 8),
              _buildIconBox(icon: Icons.more_vert),
            ],
          ),
        ],
      ),
    );
  }

  // 🔔 Recuadro con borde para íconos
  Widget _buildIconBox({required IconData icon, bool hasDot = false}) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blue.shade100, width: 1.5),
          ),
          child: Icon(icon, color: Colors.blueAccent, size: 22),
        ),
        if (hasDot)
          Positioned(
            right: 6,
            top: 6,
            child: Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
            ),
          ),
      ],
    );
  }

  // 💳 Tarjeta principal del presupuesto
  Widget _buildBudgetCard() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.blueAccent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Your budget',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 10),
            const Text(
              '\$ 2.868.000,00',
              style: TextStyle(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            // Las llamadas a _buildInfoCard siguen igual
            _buildInfoCard(Icons.arrow_upward, 'Incomes', '\$ 700.000,00', Colors.green),
            const SizedBox(height: 10),
            _buildInfoCard(Icons.arrow_downward, 'Spending', '\$ 90.000,00', Colors.red),
          ],
        ),
      ),
    );
  }

  // 💰 Tarjetas internas con borde y botón circular (Formato ajustado y compacto)
  Widget _buildInfoCard(IconData icon, String label, String amount, Color color) {
    return Container(
      // Se mantiene el padding interno de la tarjeta.
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        // Fondo de la fila más claro
        color: const Color(0xFF2874B8), // Un azul más claro que el 700
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.blue.shade300, width: 1.5),
      ),
      child: Row(
        // Elementos en la fila: [Icono] [Texto Label] [Espacio Expandido] [Monto + Fecha] [Icono Flecha]
        children: [
          // 1. Icono con fondo cuadrado redondeado (Izquierda)
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              // De BoxShape.circle a cuadrado redondeado
              borderRadius: BorderRadius.circular(10), 
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(width: 10),
          
          // 2. Texto Label (Izquierda)
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500)),

          // 3. Espacio Expandido para empujar los siguientes elementos a la derecha
          const Spacer(), 

          // 4. Monto y Fecha apilados verticalmente (Derecha, antes de la flecha)
          Column(
            crossAxisAlignment: CrossAxisAlignment.end, // Alinea el texto a la derecha
            children: [
              Text(
                amount,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              // Texto de fecha
              const Text(
                'From January 1 to January 31',
                style: TextStyle(color: Colors.white60, fontSize: 10), // Fuente más pequeña para ahorrar espacio
              ),
            ],
          ),
          
          const SizedBox(width: 10), // Espacio entre Monto/Fecha y flecha
          
          // 5. Icono Flecha (Derecha) - AJUSTE CLAVE AQUÍ
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              // ¡CAMBIO CLAVE: Cambiar BoxShape.circle a BorderRadius!
              borderRadius: BorderRadius.circular(10), 
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.white),
          ),
        ],
      ),
    );
  }

  // 📝 NUEVA SECCIÓN: Pestañas de Categorías y Transacciones Recientes
  Widget _buildTabSection() {
    // Simulamos la barra de navegación con un Row de dos botones
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // Pestaña 'Categories' (Seleccionada)
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade300,
                  blurRadius: 10,
                  spreadRadius: -2,
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'Categories',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 15),
        // Pestaña 'Recent transaction' (No seleccionada)
        Expanded(
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.transparent,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: Text(
                'Recent transaction',
                style: TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade500,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }


  // 🍕 Sección de categorías (Ahora solo la lista de elementos y View All)
  Widget _buildCategoriesSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ENCABEZADO: VIEW ALL ABAJO DE LAS PESTAÑAS
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: const [
            Text('View All', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500)),
          ],
        ),
        const SizedBox(height: 15),
        
        // LISTA DE CATEGORÍAS
        _buildCategoryTile(
          title: 'Food & Drink', 
          subtitle: '+ \$ 2250 Today', 
          amount: '\$ 391.254,01', 
          percent: '1.8%', 
          isPositive: true,
          // Simulación de ícono/imagen (Pizza)
          iconWidget: const Text('🍕', style: TextStyle(fontSize: 30)),
        ),
        _buildCategoryTile(
          title: 'Electronics', 
          subtitle: '+ \$ 2250 Today', 
          amount: '\$ 3.176.254,01', 
          percent: '43.6%', 
          isPositive: true,
          // Simulación de ícono/imagen (Laptop)
          iconWidget: const Text('💻', style: TextStyle(fontSize: 30)),
        ),
        _buildCategoryTile(
          title: 'Health', 
          subtitle: '+ \$ 110 Today', 
          amount: '\$ 38,01', 
          percent: '25.8%', 
          isPositive: false,
          // Simulación de ícono/imagen (Píldora)
          iconWidget: const Text('💊', style: TextStyle(fontSize: 30)),
        ),
      ],
    );
  }

  // 🏷️ Tarjeta de categoría con todos los ajustes
  Widget _buildCategoryTile({
    required String title,
    required String subtitle,
    required String amount,
    required String percent,
    required bool isPositive,
    required Widget iconWidget,
  }) {
    Color color = isPositive ? Colors.green : Colors.red;
    IconData arrowIcon = isPositive ? Icons.arrow_upward : Icons.arrow_downward;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            spreadRadius: 1,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          // 1. Icono dentro de un Container cuadrado redondeado
          Container(
            width: 50, // Tamaño fijo del cuadrado
            height: 50,
            decoration: BoxDecoration(
              color: Colors.grey.shade100, // Fondo muy claro
              borderRadius: BorderRadius.circular(10), // Bordes redondeados
            ),
            child: Center(child: iconWidget), // El widget del icono/emoji
          ),

          const SizedBox(width: 16),
          
          // 2. Título y Monto
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                // Subtítulo (ej. + $ 2250 Today)
                Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                const SizedBox(height: 4),
                // Monto
                Text(amount, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),
          
          // 3. Porcentaje dentro de un Container con Flecha
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), 
            decoration: BoxDecoration(
              color: color.withOpacity(0.15), // Fondo de color con baja opacidad
              borderRadius: BorderRadius.circular(8), 
            ),
            child: Row( // Usamos Row para la flecha y el porcentaje
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icono de flecha
                Icon(arrowIcon, color: color, size: 14), 
                const SizedBox(width: 4),
                // Texto del porcentaje
                Text(
                  '$percent', 
                  style: TextStyle(
                    color: color, 
                    fontWeight: FontWeight.bold,
                    fontSize: 14
                  )
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
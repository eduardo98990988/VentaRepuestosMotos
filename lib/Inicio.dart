import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

// MODELO DE PRODUCTO
class Producto {
  final String nombre;
  final String precio;
  final String imagenUrl;
  final String descripcion;

  Producto({
    required this.nombre,
    required this.precio,
    required this.imagenUrl,
    required this.descripcion,
  });
}

// LISTA GLOBAL DE PRODUCTOS
final List<Producto> productos = [
  Producto(
    nombre: 'Aceite MOTUL',
    precio: 'S/45',
    imagenUrl:
        'data:image/jpeg;base64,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',
    descripcion: 'Aceite 100% sintético de alto rendimiento para motos.',
  ),
  Producto(
    nombre: 'Filtro de Aire',
    precio: 'S/25',
    imagenUrl:
        'data:image/jpeg;base64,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',
    descripcion: 'Filtro de aire para mantener el motor limpio y eficiente.',
  ),
  Producto(
    nombre: 'Pastillas Delanteras',
    precio: 'S/50',
    imagenUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRK-VnbQ5Hqs3jAiOsDOPNKQSsmziBFjv2iMA&s',
    descripcion:
        'Pastillas de freno de alto rendimiento para frenos delanteros.',
  ),
  Producto(
    nombre: 'Cable de Embrague',
    precio: 'S/20',
    imagenUrl:
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHDoPadwsgbnBuYbBifnuqg-0KgE2HyWg6NxU2ETiWgBVLTX_c4F3hxhLaEOe4vRmPHKc&usqp=CAU',
    descripcion:
        'Cable resistente para el sistema de embrague de motocicletas.',
  ),
];

// PANTALLA PRINCIPAL
class InicioPage extends StatefulWidget {
  const InicioPage({super.key});

  @override
  State<InicioPage> createState() => _InicioPageState();
}

class _InicioPageState extends State<InicioPage> {
  int currentIndex = 0;

  final List<Widget> _screens = const [
    HomeScreen(),
    SearchScreen(),
    UbicacionScreen(),
    SobreNosotrosScreen(),
  ];

  void onTabTapped(int index) {
    setState(() {
      currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTabTapped,
        backgroundColor: const Color(0xFF112134),
        selectedItemColor: Colors.red,
        unselectedItemColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.location_on), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.business), label: ''),
        ],
      ),
    );
  }
}

// PANTALLA DE INICIO
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          SizedBox(
            height: 180,
            child: PageView(
              children: const [
                Image(
                  image: NetworkImage(
                      'https://no-cache.hubspot.com/cta/default/44708988/interactive-157299093079.png'),
                  fit: BoxFit.cover,
                ),
                Image(
                  image: NetworkImage('https://i.imgur.com/2nCt3Sbl.jpg'),
                  fit: BoxFit.cover,
                ),
              ],
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 80,
                  color: const Color(0xFF112134),
                  child: Column(
                    children: const [
                      SizedBox(height: 10),
                      Text(
                        'CATEGORIA',
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 10),
                      CircleAvatar(
                          backgroundImage: NetworkImage(
                              'data:image/jpeg;base64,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'),
                          radius: 25),
                      SizedBox(height: 10),
                      CircleAvatar(
                          backgroundImage: NetworkImage(
                              'data:image/jpeg;base64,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'),
                          radius: 25),
                      SizedBox(height: 10),
                      CircleAvatar(
                          backgroundImage: NetworkImage(
                              'https://mthelmets.com/657-home_default/thunder-4-sv-solid.jpg'),
                          radius: 25),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: GridView.count(
                      crossAxisCount: 2,
                      childAspectRatio: 3 / 4,
                      children: productos
                          .map((producto) => productoWidget(context, producto))
                          .toList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget productoWidget(BuildContext context, Producto producto) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetalleProductoPage(producto: producto),
          ),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.network(producto.imagenUrl, width: 80, height: 80),
          const SizedBox(height: 5),
          Text(producto.nombre, textAlign: TextAlign.center),
          Text(producto.precio,
              style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}

// DETALLE PRODUCTO
class DetalleProductoPage extends StatelessWidget {
  final Producto producto;

  const DetalleProductoPage({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(producto.nombre)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Image.network(producto.imagenUrl, height: 180),
            const SizedBox(height: 20),
            Text(producto.precio,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(producto.descripcion, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

// PANTALLA UBICACIÓN
class UbicacionScreen extends StatelessWidget {
  const UbicacionScreen({super.key});

  void abrirMapa(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'No se pudo abrir $url';
    }
  }

  final List<Map<String, String>> talleres = const [
    {
      'nombre': 'MATURI MOTOS',
      'direccion': 'Jirón Cusco 917, Huancayo 12001',
      'url': 'https://maps.app.goo.gl/pZrgHwUkCX6HA2K87',
    },
    {
      'nombre': 'KTM HUANCAYO-TITÁN RACING',
      'direccion': 'Jr. 2 de Mayo 825, 12000',
      'url': 'https://maps.app.goo.gl/hvUTgacr2dpgiuZr9',
    },
    {
      'nombre': 'MECÁNICA DE MOTOS J & C',
      'direccion': 'Jr. Arequipa 860, 12602',
      'url': 'https://maps.app.goo.gl/dQ9p2H9tTEJnhD5d6',
    },
    {
      'nombre': 'MECÁNICA DE MOTOS ARECHE',
      'direccion': 'Av. Jacinto Ibarra, H 12002',
      'url': 'https://maps.app.goo.gl/VT7ob6DWWJvL58fc8',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Image.network(
            '',
            height: 200,
            fit: BoxFit.cover,
          ),
          Container(
            padding: const EdgeInsets.all(12),
            child: const Text(
              'Explora el mapa y descubre talleres mecánicos cercanos para darle el mejor cuidado a tu moto.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: talleres.length,
              itemBuilder: (context, index) {
                final taller = talleres[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.location_on, color: Colors.red),
                    title: Text(
                      taller['nombre']!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(taller['direccion']!),
                    trailing: ElevatedButton.icon(
                      onPressed: () => abrirMapa(taller['url']!),
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text("LOCALIZAR"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF112134),
                        foregroundColor: Colors.white,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// PANTALLA SOBRE NOSOTROS
class SobreNosotrosScreen extends StatelessWidget {
  const SobreNosotrosScreen({super.key});

  void _abrirRedSocial(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void abrirMapa(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  final List<Map<String, String>> talleres = const [
    {
      'nombre': 'MATURI MOTOS',
      'direccion': 'Jirón Cusco 917, Huancayo 12001',
      'url': 'https://maps.app.goo.gl/pZrgHwUkCX6HA2K87',
    },
    {
      'nombre': 'KTM HUANCAYO-TITÁN RACING',
      'direccion': 'Jr. 2 de Mayo 825, 12000',
      'url': 'https://maps.app.goo.gl/hvUTgacr2dpgiuZr9',
    },
    {
      'nombre': 'MECÁNICA DE MOTOS J & C',
      'direccion': 'Jr. Arequipa 860, 12602',
      'url': 'https://maps.app.goo.gl/dQ9p2H9tTEJnhD5d6',
    },
    {
      'nombre': 'MECÁNICA DE MOTOS ARECHE',
      'direccion': 'Av. Jacinto Ibarra, H 12002',
      'url': 'https://maps.app.goo.gl/VT7ob6DWWJvL58fc8',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset(
                'assets/banner.png',
                fit: BoxFit.cover,
              ),
              const SizedBox(height: 10),

              // Título
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.indigo[900],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'MATURI MOTOS',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Redes sociales
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.facebook, color: Colors.blue),
                    iconSize: 30,
                    onPressed: () =>
                        _abrirRedSocial('https://facebook.com/tu_pagina'),
                  ),
                  IconButton(
                    icon: const Icon(Icons.camera_alt, color: Colors.purple),
                    iconSize: 30,
                    onPressed: () =>
                        _abrirRedSocial('https://instagram.com/tu_perfil'),
                  ),
                ],
              ),
              const SizedBox(height: 5),

              // Horarios
              const Text(
                'Nuestro Horario de Atención',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.calendar_month, size: 18),
                  SizedBox(width: 5),
                  Text('Días: Lunes a Viernes'),
                ],
              ),
              const SizedBox(height: 5),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.access_time, size: 18),
                  SizedBox(width: 5),
                  Text('Hora de Apertura: 8:30 a.m.'),
                ],
              ),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.access_time_filled, size: 18),
                  SizedBox(width: 5),
                  Text('Hora de Cierre: 6:00 p.m.'),
                ],
              ),
              const SizedBox(height: 20),

              // Servicios
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.indigo[900],
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Servicios: diagnóstico computarizado, reparación de motor, sistemas de frenos, transmisión, electrónica y afinamiento general. '
                  'Garantizamos precisión, calidad y repuestos originales.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // Lista de talleres
              ListView.builder(
                itemCount: talleres.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final taller = talleres[index];
                  return Card(
                    margin:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      leading: const Icon(Icons.location_on, color: Colors.red),
                      title: Text(
                        taller['nombre']!,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(taller['direccion']!),
                      trailing: ElevatedButton.icon(
                        onPressed: () => abrirMapa(taller['url']!),
                        icon: const Icon(Icons.arrow_forward),
                        label: const Text("LOCALIZAR"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF112134),
                          foregroundColor: Colors.white,
                        ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});
  @override
  Widget build(BuildContext context) => const Center(child: Text('Search'));
}

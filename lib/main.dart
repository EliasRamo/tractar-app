import 'package:flutter/material.dart';

void main() => runApp(const NavigationBarApp());

class NavigationBarApp extends StatelessWidget {
  const NavigationBarApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    debugShowCheckedModeBanner: false,
    themeMode: ThemeMode.dark,
    darkTheme: ThemeData(
      brightness: Brightness.dark,
      colorSchemeSeed: Colors.blue,
      useMaterial3: true,
    ),
   home: const NavigationExample(),
);
  }
}

class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int currentPageIndex = 0;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: const Color.fromARGB(255, 32, 136, 233),
        selectedIndex: currentPageIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.home),
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.local_shipping),
            icon: Icon(Icons.local_shipping_outlined),
            label: 'Vehículos',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.route),
            icon: Icon(Icons.route_outlined),
            label: 'Viajes')

        ],
      ),


          floatingActionButton: currentPageIndex == 1
          ? FloatingActionButton.extended(onPressed: () {
            // ignore: avoid_print
            print('Agregar vehículo');
            },
            icon: const Icon(Icons.add),
            label: const Text('Agregar vehículo'),
            ):


            currentPageIndex == 2
            ? FloatingActionButton.extended(onPressed: () {
              // ignore: avoid_print
              print('Agregar viaje');
            },
            icon: const Icon(Icons.add), 
            label: const Text('Agregar viaje'),
            ):null,
      
      
      body: <Widget>[
        /// Home page
        Card(
          shadowColor: Colors.transparent,
          margin: const EdgeInsets.all(8.0),
          child: Align(
            alignment: const Alignment(0, -0.4),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Bienvenido a Tractar', style: theme.textTheme.titleLarge),
                Text('Software para la organizacion de viajes', style: theme.textTheme.bodySmall),
                Text('de vehiculos de carga pesada', style: theme.textTheme.bodySmall),
                const SizedBox(height: 20),
                Icon(Icons.local_shipping,size: 80,color: theme.colorScheme.primary),
                const SizedBox(height: 30),
                const SizedBox(width: 250,
                child: TextField(
                  obscureText: false, decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'usuario', hintText: 'Ingrese su usuario',
                  )
                ),
                ),
                const SizedBox(height: 20),
                const SizedBox(width: 250,
                child: TextField(
                  obscureText: true, decoration: InputDecoration(
                    border: OutlineInputBorder(), labelText: 'contraseña', hintText: 'Ingrese su contraseña',
                  )
                ),
                ),
                const SizedBox(height: 20),
                Text('Crear cuenta', style: theme.textTheme.bodySmall),
                
                Text('¿Olvidó su contraseña?', style: theme.textTheme.bodySmall),                             
              ],

            ),
          ),
        ),

        /// vehiculos page
        Padding(padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Align(
              alignment: AlignmentGeometry.topRight,
              child: SizedBox(
                width: 250,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Buscar vehiculo',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              )
            ),
        const SizedBox(height:20),

        Card(
          child: ListTile(
            leading: const Icon(Icons.local_shipping, size: 40),
            title: const Text('Freightliner modelo 2017'),
            subtitle: const Text('Placa: ABC 123'),
          ),
        ),
        const Divider(height: 40, thickness: 1,),

        Card(
          child: ListTile(
            leading: const Icon(Icons.local_shipping, size: 40),
            title: const Text('Kenworth modelo 2007'),
            subtitle: const Text('Placa: XYZ 789'),
          ),
        ),
      ],
        ),
        ),
      




        /// viajes page
        Padding(padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Align(
              alignment: AlignmentGeometry.topRight,
              child: SizedBox(
                width: 250,
                child: TextField(
                  decoration: InputDecoration(
                    hintText: 'Buscar viaje',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              )
            ),


            const SizedBox(height: 20),


            Card(
              child: Padding(padding: const EdgeInsets.all(12.0),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('Fecha:25/02/2026',
                  style: theme.textTheme.titleMedium,
                  ),

                  const Divider(),
                  const Text('De: Patio Mamonal'),
                  const Text('Hasta: Sociedad Portuaria'),
                  const SizedBox(height: 25),
                ],                
              ),
              
              const Positioned(top: 0, right: 0,
              child: Icon(Icons.edit, size: 18
              ),
              ),


              const Positioned(top: 35, right: 0,
              child: Text('ABC 123'
              ),
              ),


              const Positioned(bottom: 0, right: 0,
              child: Row(
                children: [
                  Icon(Icons.visibility, size: 18),
                  SizedBox(width: 8),
                  Icon(Icons.lock, size: 18),
                ],
              ),
              ),
                ],
              ),
              ),
            ),

            const Divider(height: 40, thickness: 1,),

            Card(
              child: Padding(padding: const EdgeInsets.all(12.0),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('Fecha:24/02/2026',
                  style: theme.textTheme.titleMedium,
                  ),

                  const Divider(),
                  const Text('De: Mexichen'),
                  const Text('Hasta: Contecar'),
                  const SizedBox(height: 25),
                ],                
              ),
              
              const Positioned(top: 0, right: 0,
              child: Icon(Icons.edit, size: 18
              ),
              ),

              const Positioned(top: 35, right: 0,
              child: Text('XYZ 789'
              ),
              ),

              const Positioned(bottom: 0, right: 0,
              child: Row(
                children: [
                  Icon(Icons.visibility_off, size: 18),
                  SizedBox(width: 8),
                  Icon(Icons.lock_open, size: 18),
                ],
              ),
              ),
                ],
              ),
              ),
            ),


            const Divider(height: 40, thickness: 1,),


            Card(
              child: Padding(padding: const EdgeInsets.all(12.0),
              child: Stack(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text('Fecha:24/02/2026',
                  style: theme.textTheme.titleMedium,
                  ),

                  const Divider(),
                  const Text('De: zf candelaria'),
                  const Text('Hasta: simaritima'),
                  const SizedBox(height: 25),
                ],                
              ),
              
              const Positioned(top: 0, right: 0,
              child: Icon(Icons.edit, size: 18
              ),
              ),

              const Positioned(top: 35, right: 0,
              child: Text('ABC 123'
              ),
              ),

              const Positioned(bottom: 0, right: 0,
              child: Row(
                children: [
                  Icon(Icons.visibility, size: 18),
                  SizedBox(width: 8),
                  Icon(Icons.lock_open, size: 18),
                ],
              ),
              ),
                ],
              ),
              ),
            ),
          ]
        ))
      ][currentPageIndex],
    );
  }
}
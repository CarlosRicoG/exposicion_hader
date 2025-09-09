import 'package:flutter/material.dart';

class TallerAnimaciones extends StatefulWidget {
  const TallerAnimaciones({super.key});

  @override
  State<TallerAnimaciones> createState() => _TallerAnimacionesState();
}

class _TallerAnimacionesState extends State<TallerAnimaciones>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  // Animaciones para la caja azul
  late Animation<double> sizeAnimation;
  late Animation<Color?> colorAnimation;

  // Control menú abierto/cerrado
  bool menuOpen = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    // Staggered animation: primero tamaño (0-0.5), luego color (0.5-1.0)
    sizeAnimation = Tween<double>(begin: 100, end: 200).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeInOut),
      ),
    );

    colorAnimation =
        ColorTween(begin: Colors.blue, end: Colors.red).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeInOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Lista de opciones para el menú
  final List<String> opciones = [
    "Opción 1",
    "Opción 2",
    "Opción 3",
    "Opción 4",
    "Opción 5",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Taller Animaciones Flutter')),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            menuOpen = !menuOpen;
          });
          if (menuOpen) {
            _controller.forward();
          } else {
            _controller.reverse();
          }
        },
        child: AnimatedIcon(
          icon: AnimatedIcons.menu_close,
          progress: _controller,
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Caja azul animada
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  width: sizeAnimation.value,
                  height: sizeAnimation.value,
                  color: colorAnimation.value,
                  child: const Center(
                    child: Text(
                      'Animar',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),

            // Menú escalonado
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: opciones.length,
                itemBuilder: (context, index) {
                  final start = 0.1 * index;
                  final end = start + 0.5;

                  // Cada opción aparece con retraso y animación
                  final animation = CurvedAnimation(
                    parent: _controller,
                    curve: Interval(start, end, curve: Curves.easeOut),
                  );

                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(1, 0), // desde la derecha
                        end: Offset.zero,
                      ).animate(animation),
                      child: ListTile(
                        title: Text(opciones[index]),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
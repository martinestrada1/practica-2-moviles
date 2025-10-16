import 'package:flutter/material.dart';

class CustomButtonRow extends StatelessWidget {
  const CustomButtonRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: const Text('Ver Detalles'),
          ),
        ),
        const Spacer(),
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: const Text('Exportar'),
          ),
        ),
        const Spacer(),
        Expanded(
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            onPressed: () {},
            child: const Text('Actualizar'),
          ),
        ),
      ],
    );
  }
}
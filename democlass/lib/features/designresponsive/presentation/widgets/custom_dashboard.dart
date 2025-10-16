import 'package:flutter/material.dart';
import 'custom_stat_card.dart';
import 'custom_button_row.dart';

class CustomDashboard extends StatelessWidget {
  const CustomDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isSmallScreen = constraints.maxWidth < 600;

        if (isSmallScreen) {

          return Column(
            children: [
              const Text(
                'Dashboard de Estadísticas',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 20),
              const CustomStatCard(
                title: 'Ventas Totales',
                value: '\$12,450',
                color: Colors.blue,
              ),
              const SizedBox(height: 10),
              const CustomStatCard(
                title: 'Usuarios Activos',
                value: '1,234',
                color: Colors.green,
              ),
              const SizedBox(height: 10),
              const CustomStatCard(
                title: 'Tasa de Conversión',
                value: '24.5%',
                color: Colors.orange,
              ),
              const SizedBox(height: 20),
              const CustomButtonRow(),
            ],
          );
        } else {

          return Column(
            children: [
              const Text(
                'Dashboard de Estadísticas',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: Row(
                  children: [
                    const Flexible(
                      flex: 5,
                      child: CustomStatCard(
                        title: 'Ventas Totales',
                        value: '\$12,450',
                        color: Colors.blue,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      flex: 3,
                      child: CustomStatCard(
                        title: 'Usuarios Activos',
                        value: '1,234',
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Flexible(
                      flex: 2,
                      child: CustomStatCard(
                        title: 'Tasa de Conversión',
                        value: '24.5%',
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const CustomButtonRow(),
            ],
          );
        }
      },
    );
  }
}
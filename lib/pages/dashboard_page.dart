

import 'package:material_ui/material_ui.dart';

import 'arithmetic_page.dart';
import 'circle_area_page.dart';
import 'simple_interest_page.dart';
import 'student_detail_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
          children: [
            dashboardCard(
              context,
              'Arithmetic',
              Icons.calculate,
              const ArithmeticPage(),
            ),
            dashboardCard(
              context,
              'Area of Circle',
              Icons.circle_outlined,
              const CircleAreaPage(),
            ),
            dashboardCard(
              context,
              'Simple Interest',
              Icons.currency_rupee,
              const SimpleInterestPage(),
            ),
            dashboardCard(
              context,
              'Student Details',
              Icons.person,
              const StudentDetailPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard(
    BuildContext context,
    String title,
    IconData icon,
    Widget page,
  ) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => page,
            ),
          );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 45, color: Colors.deepPurple),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

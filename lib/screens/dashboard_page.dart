import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import '../utils/helpers.dart';
import '../data/inventory_store.dart';

class DashboardPage extends StatelessWidget {
  final String userEmail;
  const DashboardPage({super.key, required this.userEmail});

  @override
  Widget build(BuildContext context) {
    final displayName = displayNameFromEmail(userEmail);
    final items = InventoryStore.instance.all();
    final lowStockItems = items.where((e) => e.stock <= 3).toList();
    final lowStock = lowStockItems.length;

    final Map<String, int> categoryCount = {};
    for (final item in items) {
      categoryCount[item.category] = (categoryCount[item.category] ?? 0) + 1;
    }

    final chartData = categoryCount.entries
        .map((e) => _ChartData(e.key, e.value))
        .toList();

    return SafeArea(
      minimum: const EdgeInsets.all(16),
      child: ListView(
        children: [
          // Logo
          Center(child: Image.asset('assets/logo/logo_bl.png', height: 56)),
          const SizedBox(height: 12),

          // Greeting
          Text(
            'Hi, $displayName 👋',
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text('Welcome to Dashboard'),
          const SizedBox(height: 16),

          // STOCK ALERT BOX
          if (lowStock > 0)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    // ignore: deprecated_member_use
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'STOCK ALERT',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.inventory_2_outlined,
                          size: 40, color: Colors.white),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '$lowStock',
                              style: const TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                for (final item in lowStockItems.take(2))
                                  Text(
                                    '${item.stock} ${item.name}',
                                    style:
                                        const TextStyle(color: Colors.white),
                                  ),
                                if (lowStockItems.length > 2)
                                  const Text(
                                    '...and more',
                                    style: TextStyle(color: Colors.white70),
                                  ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          const SizedBox(height: 16),

          // Total Items Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text('Total Items: ${items.length}'),
            ),
          ),
          const SizedBox(height: 12),

          // Chart
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: SfCircularChart(
                title: ChartTitle(text: "Items by Category"),
                legend: const Legend(
                  isVisible: true,
                  overflowMode: LegendItemOverflowMode.wrap,
                ),
                series: <CircularSeries>[
                  PieSeries<_ChartData, String>(
                    dataSource: chartData,
                    xValueMapper: (_ChartData data, _) => data.category,
                    yValueMapper: (_ChartData data, _) => data.count,
                    dataLabelMapper: (_ChartData data, _) =>
                        "${data.category} (${data.count})",
                    dataLabelSettings: const DataLabelSettings(isVisible: true),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartData {
  final String category;
  final int count;
  _ChartData(this.category, this.count);
}

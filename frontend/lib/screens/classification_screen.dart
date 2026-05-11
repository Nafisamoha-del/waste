import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';

class ClassificationScreen extends StatelessWidget {
  const ClassificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: const Text('Classification', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: TabButton(label: 'Overview', isActive: true)),
                const SizedBox(width: 12),
                Expanded(child: TabButton(label: 'Details', isActive: false)),
              ],
            ),
            const SizedBox(height: 24),
            const Text('Waste Distribution', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const Text('Total Items: 9,900', style: TextStyle(color: Colors.grey, fontSize: 12)),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: SizedBox(
                    height: 200,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        PieChart(
                          PieChartData(
                            sectionsSpace: 0,
                            centerSpaceRadius: 60,
                            sections: [
                              PieChartSectionData(color: Colors.blue, value: 42.5, radius: 20, showTitle: false),
                              PieChartSectionData(color: Colors.purple, value: 29.3, radius: 20, showTitle: false),
                              PieChartSectionData(color: Colors.cyan, value: 18.6, radius: 20, showTitle: false),
                              PieChartSectionData(color: Colors.grey, value: 9.6, radius: 20, showTitle: false),
                            ],
                          ),
                        ),
                        const Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('9,900', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                            Text('Total', style: TextStyle(fontSize: 12, color: Colors.grey)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      LegendItem(label: 'Plastic', value: '4,210 (42.5%)', color: Colors.blue),
                      LegendItem(label: 'Paper', value: '2,900 (29.3%)', color: Colors.purple),
                      LegendItem(label: 'Glass', value: '1,840 (18.6%)', color: Colors.cyan),
                      LegendItem(label: 'Metal', value: '950 (9.6%)', color: Colors.grey),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const Text('Recent Classifications', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ClassificationItem(label: 'Plastic Bottle', confidence: '99.8%', time: '14:22:05', icon: Icons.local_drink),
            ClassificationItem(label: 'Aluminum Can', confidence: '94.2%', time: '14:21:58', icon: Icons.view_comfortable),
            ClassificationItem(label: 'Cardboard', confidence: '88.5%', time: '14:20:12', icon: Icons.inventory_2),
          ],
        ),
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  final String label;
  final bool isActive;

  const TabButton({super.key, required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.primaryColor : Colors.transparent,
        border: Border.all(color: isActive ? AppTheme.primaryColor : Colors.grey.shade300),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Text(
          label,
          style: TextStyle(color: isActive ? Colors.white : Colors.grey, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class LegendItem extends StatelessWidget {
  final String label;
  final String value;
  final Color color;

  const LegendItem({super.key, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(Icons.circle, color: color, size: 8),
          const SizedBox(width: 8),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(child: Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold), overflow: TextOverflow.ellipsis)),
                const SizedBox(width: 8),
                Flexible(child: Text(value, style: const TextStyle(fontSize: 10, color: Colors.grey), overflow: TextOverflow.ellipsis)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ClassificationItem extends StatelessWidget {
  final String label;
  final String confidence;
  final String time;
  final IconData icon;

  const ClassificationItem({super.key, required this.label, required this.confidence, required this.time, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: AppTheme.primaryColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('PET Plastic', style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(confidence, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
              Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

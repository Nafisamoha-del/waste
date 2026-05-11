import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';

class ClassificationScreen extends StatefulWidget {
  const ClassificationScreen({super.key});

  @override
  State<ClassificationScreen> createState() => _ClassificationScreenState();
}

class _ClassificationScreenState extends State<ClassificationScreen> {
  int _selectedTab = 0; // 0 for Overview, 1 for Details

  void _showClassificationDetails(String label, String confidence, String time) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(label),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(Icons.analytics, size: 64, color: AppTheme.primaryColor),
            ),
            const SizedBox(height: 24),
            DetailRow(label: 'Confidence', value: confidence, percentage: 'High', color: Colors.green),
            DetailRow(label: 'Timestamp', value: time, percentage: 'Today', color: Colors.blue),
            const DetailRow(label: 'Material', value: 'PET Plastic', percentage: 'Recyclable', color: Colors.orange),
            const SizedBox(height: 16),
            const Text('Recommendations:', style: TextStyle(fontWeight: FontWeight.bold)),
            const Text('• Dispose in the blue bin\n• Ensure the bottle is empty\n• Remove the cap'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: const Text('Classification', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(icon: const Icon(Icons.filter_list), onPressed: () {}),
        ],
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Search Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.withOpacity(0.1)),
              ),
              child: const TextField(
                decoration: InputDecoration(
                  icon: Icon(Icons.search, color: Colors.grey),
                  hintText: 'Search categories...',
                  border: InputBorder.none,
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: TabButton(
                    label: 'Overview',
                    isActive: _selectedTab == 0,
                    onTap: () => setState(() => _selectedTab = 0),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TabButton(
                    label: 'Details',
                    isActive: _selectedTab == 1,
                    onTap: () => setState(() => _selectedTab = 1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _selectedTab == 0 ? _buildOverview() : _buildDetails(),
          ],
        ),
      ),
    );
  }

  Widget _buildOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
            const Expanded(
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
        ClassificationItem(
          label: 'Plastic Bottle',
          confidence: '99.8%',
          time: '14:22:05',
          icon: Icons.local_drink,
          onTap: () => _showClassificationDetails('Plastic Bottle', '99.8%', '14:22:05'),
        ),
        ClassificationItem(
          label: 'Aluminum Can',
          confidence: '94.2%',
          time: '14:21:58',
          icon: Icons.view_comfortable,
          onTap: () => _showClassificationDetails('Aluminum Can', '94.2%', '14:21:58'),
        ),
        ClassificationItem(
          label: 'Cardboard',
          confidence: '88.5%',
          time: '14:20:12',
          icon: Icons.inventory_2,
          onTap: () => _showClassificationDetails('Cardboard', '88.5%', '14:20:12'),
        ),
      ],
    );
  }

  Widget _buildDetails() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Monthly Analysis', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Container(
          height: 150,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(16),
          ),
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(show: false),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    const FlSpot(0, 3),
                    const FlSpot(2, 5),
                    const FlSpot(4, 4),
                    const FlSpot(6, 7),
                    const FlSpot(8, 6),
                    const FlSpot(10, 8),
                  ],
                  isCurved: true,
                  color: AppTheme.primaryColor,
                  barWidth: 3,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: true, color: AppTheme.primaryColor.withOpacity(0.1)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text('Category Breakdown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        const DetailRow(label: 'Recyclable', value: '7,450', percentage: '75.2%', color: Colors.green),
        const DetailRow(label: 'Non-Recyclable', value: '2,450', percentage: '24.8%', color: Colors.orange),
      ],
    );
  }
}

class DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final String percentage;
  final Color color;

  const DetailRow({super.key, required this.label, required this.value, required this.percentage, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(width: 12, height: 12, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
              const SizedBox(width: 12),
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(percentage, style: const TextStyle(color: Colors.grey, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}

class TabButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final VoidCallback onTap;

  const TabButton({super.key, required this.label, required this.isActive, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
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
    final textColor = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;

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
                Flexible(child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textColor), overflow: TextOverflow.ellipsis)),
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
  final VoidCallback? onTap;

  const ClassificationItem({
    super.key,
    required this.label,
    required this.confidence,
    required this.time,
    required this.icon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isDark ? [] : [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: isDark ? Colors.white10 : Colors.grey.shade100, borderRadius: BorderRadius.circular(8)),
              child: Icon(icon, color: AppTheme.primaryColor),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
                  const Text('PET Plastic', style: TextStyle(color: Colors.grey, fontSize: 12)),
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
      ),
    );
  }
}

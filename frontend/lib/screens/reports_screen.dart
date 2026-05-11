import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme/app_theme.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  int _selectedTab = 0; // 0 for Overview, 1 for History
  String _selectedRange = 'Last 7 Days';

  void _showRangeSelector() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Time Range'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _rangeOption('Last 24 Hours'),
            _rangeOption('Last 7 Days'),
            _rangeOption('Last 30 Days'),
            _rangeOption('Custom Range'),
          ],
        ),
      ),
    );
  }

  Widget _rangeOption(String range) {
    return ListTile(
      title: Text(range),
      trailing: _selectedRange == range ? const Icon(Icons.check, color: AppTheme.primaryColor) : null,
      onTap: () {
        setState(() => _selectedRange = range);
        Navigator.pop(context);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: const Text('Reports', style: TextStyle(fontWeight: FontWeight.bold)),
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
                    label: 'History',
                    isActive: _selectedTab == 1,
                    onTap: () => setState(() => _selectedTab = 1),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _selectedTab == 0 ? _buildOverview() : _buildHistory(),
          ],
        ),
      ),
    );
  }

  Widget _buildOverview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            InkWell(
              onTap: _showRangeSelector,
              borderRadius: BorderRadius.circular(8),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text(_selectedRange, style: const TextStyle(fontSize: 12)),
                    const Icon(Icons.keyboard_arrow_down, size: 14, color: Colors.grey),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Row(
          children: [
            Expanded(child: ReportStat(label: 'Detections', value: '89,420', trend: '+15.3%')),
            Expanded(child: ReportStat(label: 'Accuracy', value: '98.4%', trend: '+0.4%')),
            Expanded(child: ReportStat(label: 'Avg Confidence', value: '94.2%', trend: '+1.1%')),
          ],
        ),
        const SizedBox(height: 30),
        const Text('Trend Overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const Text('Detections over time', style: TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 20),
        Container(
          height: 200,
          padding: const EdgeInsets.only(top: 20, right: 20),
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: false),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (value, meta) {
                  const titles = ['May 18', 'May 20', 'May 22', 'May 24'];
                  if (value.toInt() % 3 == 0 && value.toInt() < titles.length * 3) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(titles[value.toInt() ~/ 3], style: const TextStyle(fontSize: 10, color: Colors.grey)),
                    );
                  }
                  return const Text('');
                })),
                leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: true, getTitlesWidget: (value, meta) {
                  if (value % 10000 == 0) return Text('${value.toInt() ~/ 1000}K', style: const TextStyle(fontSize: 10, color: Colors.grey));
                  return const Text('');
                }, reservedSize: 30)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [
                    const FlSpot(0, 5000),
                    const FlSpot(2, 15000),
                    const FlSpot(4, 12000),
                    const FlSpot(6, 18000),
                    const FlSpot(8, 14000),
                    const FlSpot(10, 16000),
                  ],
                  isCurved: true,
                  color: AppTheme.primaryColor,
                  barWidth: 3,
                  isStrokeCapRound: true,
                  dotData: const FlDotData(show: false),
                  belowBarData: BarAreaData(show: true, color: AppTheme.primaryColor.withOpacity(0.1)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 30),
        const Text('Top Waste Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        const CategoryProgress(label: 'Plastic', count: '4,210', percentage: 0.425, color: Colors.blue),
        const CategoryProgress(label: 'Paper', count: '2,900', percentage: 0.293, color: Colors.purple),
        const CategoryProgress(label: 'Glass', count: '1,840', percentage: 0.186, color: Colors.cyan),
        const CategoryProgress(label: 'Metal', count: '950', percentage: 0.096, color: Colors.grey),
      ],
    );
  }

  void _showEventDetails(String title, String subtitle, String time) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(subtitle, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(Icons.access_time, size: 16, color: Colors.grey),
                const SizedBox(width: 8),
                Text(time, style: const TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 8),
            const Row(
              children: [
                Icon(Icons.check_circle_outline, size: 16, color: Colors.green),
                SizedBox(width: 8),
                Text('Status: Completed', style: TextStyle(color: Colors.green)),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: AppTheme.primaryColor, foregroundColor: Colors.white),
            child: const Text('View Full Report'),
          ),
        ],
      ),
    );
  }

  Widget _buildHistory() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recent Events', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildHistoryItem('Daily Export Generated', 'Automatic system backup completed', '2 hours ago', Icons.description_outlined),
        _buildHistoryItem('Monthly Goal Reached', '95% recycling target achieved', 'Yesterday', Icons.emoji_events_outlined),
        _buildHistoryItem('Maintenance Completed', 'Computer Vision model updated to v2.4', '2 days ago', Icons.build_circle_outlined),
        _buildHistoryItem('Alert: High Metal Volume', 'Increased metal detection in Sector B', '3 days ago', Icons.warning_amber_rounded),
      ],
    );
  }

  Widget _buildHistoryItem(String title, String subtitle, String time, IconData icon) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: () => _showEventDetails(title, subtitle, time),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isDark ? [] : [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: AppTheme.primaryColor.withOpacity(0.1), shape: BoxShape.circle),
              child: Icon(icon, color: AppTheme.primaryColor, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            Text(time, style: const TextStyle(color: Colors.grey, fontSize: 10)),
          ],
        ),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isActive ? AppTheme.primaryColor : Colors.transparent,
          border: Border.all(color: isActive ? AppTheme.primaryColor : (isDark ? Colors.grey.shade700 : Colors.grey.shade300)),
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

class CategoryProgress extends StatelessWidget {
  final String label;
  final String count;
  final double percentage;
  final Color color;

  const CategoryProgress({
    super.key,
    required this.label,
    required this.count,
    required this.percentage,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
              Text(count, style: const TextStyle(color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: percentage,
            backgroundColor: color.withOpacity(0.1),
            color: color,
            borderRadius: BorderRadius.circular(4),
            minHeight: 8,
          ),
        ],
      ),
    );
  }
}

class ReportStat extends StatelessWidget {
  final String label;
  final String value;
  final String trend;

  const ReportStat({super.key, required this.label, required this.value, required this.trend});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(trend, style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 12)),
      ],
    );
  }
}

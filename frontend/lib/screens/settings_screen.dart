import 'package:provider/provider.dart';
import '../theme/theme_provider.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  void _showInfo(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Close')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.indigo,
                  child: const Text('JD', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Admin User', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const Text('admin@wastevision.ai', style: TextStyle(color: Colors.grey, fontSize: 14)),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: Colors.cyan.withOpacity(0.2), borderRadius: BorderRadius.circular(4)),
                      child: const Text('Administrator', style: TextStyle(color: Colors.cyan, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 32),
            const SectionHeader(title: 'Account'),
            SettingsItem(
              icon: Icons.person_outline,
              title: 'Profile Information',
              onTap: () => _showInfo('Profile', 'Name: Admin User\nEmail: admin@wastevision.ai\nRole: Administrator'),
            ),
            SettingsItem(
              icon: Icons.lock_outline,
              title: 'Change Password',
              onTap: () => _showInfo('Security', 'Password reset feature will be available in the next update.'),
            ),
            SettingsItem(
              icon: Icons.notifications_none,
              title: 'Notifications',
              onTap: () => _showInfo('Notifications', 'All notifications are currently enabled.'),
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'Preferences'),
            SettingsItem(
              icon: Icons.dark_mode_outlined,
              title: 'Appearance',
              trailing: Switch(
                value: isDark,
                onChanged: (v) => themeProvider.toggleTheme(v),
                activeColor: Colors.cyan,
              ),
            ),
            SettingsItem(
              icon: Icons.language,
              title: 'Language',
              trailingText: 'English',
              onTap: () => _showInfo('Language', 'Supported languages: English, Somali, Arabic.'),
            ),
            const SizedBox(height: 24),
            const SectionHeader(title: 'System'),
            SettingsItem(
              icon: Icons.info_outline,
              title: 'About WasteVision AI',
              trailingText: 'v2.4.0',
              onTap: () => _showInfo('About', 'WasteVision AI is an intelligent waste management system powered by Computer Vision.'),
            ),
            SettingsItem(
              icon: Icons.privacy_tip,
              title: 'Privacy Policy',
              onTap: () => _showInfo('Privacy', 'Your data is secured and never shared with third parties.'),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(title, style: const TextStyle(color: Colors.grey, fontSize: 14, fontWeight: FontWeight.bold)),
    );
  }
}

class SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final String? trailingText;
  final VoidCallback? onTap;

  const SettingsItem({
    super.key,
    required this.icon,
    required this.title,
    this.trailing,
    this.trailingText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black;
    
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            Icon(icon, color: color.withOpacity(0.7), size: 22),
            const SizedBox(width: 16),
            Expanded(child: Text(title, style: const TextStyle(fontSize: 16), overflow: TextOverflow.ellipsis)),
            if (trailingText != null) ...[
              Flexible(child: Text(trailingText!, style: const TextStyle(color: Colors.grey), overflow: TextOverflow.ellipsis)),
              const SizedBox(width: 8),
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ] else if (trailing != null) ...[
              trailing!,
            ] else ...[
              const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            ],
          ],
        ),
      ),
    );
  }
}

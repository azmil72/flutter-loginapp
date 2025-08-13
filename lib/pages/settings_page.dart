import 'package:flutter/material.dart';
import '../widgets/theme_service.dart';
import '../services/local_data_service.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late ThemeService _themeService;

  @override
  void initState() {
    super.initState();
    _themeService = ThemeService();
    _themeService.loadTheme();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.palette),
                  title: Text('Appearance'),
                  subtitle: Text('Customize the app appearance'),
                ),
                const Divider(height: 1),
                ListenableBuilder(
                  listenable: _themeService,
                  builder: (context, _) {
                    return Column(
                      children: [
                        RadioListTile<ThemeMode>(
                          title: const Text('Light Theme'),
                          value: ThemeMode.light,
                          groupValue: _themeService.themeMode,
                          onChanged: (value) {
                            if (value != null) {
                              _themeService.setThemeMode(value);
                            }
                          },
                        ),
                        RadioListTile<ThemeMode>(
                          title: const Text('Dark Theme'),
                          value: ThemeMode.dark,
                          groupValue: _themeService.themeMode,
                          onChanged: (value) {
                            if (value != null) {
                              _themeService.setThemeMode(value);
                            }
                          },
                        ),
                        RadioListTile<ThemeMode>(
                          title: const Text('System Default'),
                          value: ThemeMode.system,
                          groupValue: _themeService.themeMode,
                          onChanged: (value) {
                            if (value != null) {
                              _themeService.setThemeMode(value);
                            }
                          },
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.storage),
                  title: Text('Data Management'),
                  subtitle: Text('Manage app data and cache'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.refresh),
                  title: const Text('Refresh Data'),
                  subtitle: const Text('Reload all items from cache'),
                  onTap: () async {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => const AlertDialog(
                        content: Row(
                          children: [
                            CircularProgressIndicator(),
                            SizedBox(width: 16),
                            Text('Refreshing data...'),
                          ],
                        ),
                      ),
                    );
                    
                    await Future.delayed(const Duration(seconds: 2));
                    
                    if (mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Data refreshed successfully!')),
                      );
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.clear_all),
                  title: const Text('Clear Cache'),
                  subtitle: const Text('Remove all cached data'),
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Clear Cache'),
                        content: const Text('Are you sure you want to clear all cached data? This will remove all items and you\'ll need to reload them.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () async {
                              Navigator.pop(context);
                              await LocalDataService.clearCache();
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text('Cache cleared successfully!')),
                                );
                              }
                            },
                            child: const Text('Clear'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                const ListTile(
                  leading: Icon(Icons.info),
                  title: Text('About'),
                  subtitle: Text('App information and version'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.apps),
                  title: const Text('App Version'),
                  subtitle: const Text('1.0.0'),
                  onTap: () {
                    showAboutDialog(
                      context: context,
                      applicationName: 'Login App',
                      applicationVersion: '1.0.0',
                      applicationIcon: const Icon(Icons.apps, size: 48),
                      children: const [
                        Text('A Flutter demo application with local authentication and data management.'),
                      ],
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.bug_report),
                  title: const Text('Report Issue'),
                  subtitle: const Text('Send feedback or report bugs'),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Feedback feature coming soon!')),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
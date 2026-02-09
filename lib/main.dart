import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void setThemeMode(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = _themeMode == ThemeMode.dark;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo',
      themeMode: _themeMode,

      theme: ThemeData(
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[200],
      ),

      darkTheme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
      ),

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Demo'),
        ),
        body: Center(
          child: SizedBox(
            width: 340,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 22),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white : Colors.blueGrey[100],
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: const [
                      Icon(Icons.phone_iphone, size: 42, color: Colors.black54),
                      SizedBox(height: 12),
                      Text(
                        'Mobile App Development\nTesting',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Demonstrating theme switching with\nsmooth animations',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 13, color: Colors.black54),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 18),

                AnimatedContainer(
                  duration: const Duration(milliseconds: 500),
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.grey[850] : Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Theme Settings',
                        style: TextStyle(
                          fontSize: 16,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 14),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.wb_sunny,
                            size: 28,
                            color: isDark ? Colors.white30 : Colors.orange,
                          ),
                          const SizedBox(width: 14),

                          Row(
                            children: [
                              Text(
                                isDark ? 'ON' : 'OFF',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: isDark ? Colors.blueAccent : Colors.grey,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Switch(
                                value: isDark,
                                onChanged: (val) {
                                  setThemeMode(val ? ThemeMode.dark : ThemeMode.light);
                                },
                              ),
                            ],
                          ),

                          const SizedBox(width: 14),
                          Icon(
                            Icons.nightlight_round,
                            size: 28,
                            color: isDark ? Colors.amber : Colors.black26,
                          ),
                        ],
                      ),

                      const SizedBox(height: 6),
                      Text(
                        isDark ? 'Dark Mode' : 'Light Mode',
                        style: TextStyle(
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => setThemeMode(ThemeMode.light),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark ? Colors.grey[800] : Colors.blue,
                                foregroundColor: isDark ? Colors.blue[200] : Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text('Light'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => setThemeMode(ThemeMode.dark),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isDark ? Colors.blue : Colors.grey[300],
                                foregroundColor: isDark ? Colors.white : Colors.blueGrey[700],
                                padding: const EdgeInsets.symmetric(vertical: 14),
                              ),
                              child: const Text('Dark'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

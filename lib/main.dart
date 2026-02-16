import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Inclass 04',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterWidget(),
    );
  }
}

class CounterWidget extends StatefulWidget {
  const CounterWidget({super.key});

  @override
  State<CounterWidget> createState() => _CounterWidgetState();
}

class _CounterWidgetState extends State<CounterWidget> {
  static const int minCounter = 0;
  static const int maxCounter = 100;

  int _counter = 0;

  Color get counterColor {
    if (_counter == 0) return Colors.red;
    if (_counter > 50) return Colors.green;
    return Colors.black;
  }

  int _incrementBy = 1;
  final TextEditingController _incController = TextEditingController(text: '1');
  String? _incError;

  final List<int> _history = [];

  bool _shown50 = false;
  bool _shown100 = false;

  @override
  void dispose() {
    _incController.dispose();
    super.dispose();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(milliseconds: 900)),
    );
  }

  void _pushHistory(int prev) => _history.add(prev);

  void _validateAndSetIncrement(String raw) {
    final s = raw.trim();
    if (s.isEmpty) {
      setState(() {
        _incError = 'Enter a number';
        _incrementBy = 1;
      });
      return;
    }

    final v = int.tryParse(s);
    if (v == null) {
      setState(() {
        _incError = 'Must be an integer';
        _incrementBy = 1;
      });
      return;
    }

    if (v <= 0) {
      setState(() {
        _incError = 'Must be > 0';
        _incrementBy = 1;
      });
      return;
    }

    setState(() {
      _incError = null;
      _incrementBy = v;
    });
  }

  Future<void> _showCongrats(int target) async {
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('🎉 Congrats!'),
        content: Text('You reached $target!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  void _checkTargets() {
    if (_counter == 50 && !_shown50) {
      _shown50 = true;
      _showCongrats(50);
    }
    if (_counter == 100 && !_shown100) {
      _shown100 = true;
      _showCongrats(100);
    }
  }

  void _setCounter(int newValue, {required bool saveHistory}) {
    final clamped = newValue.clamp(minCounter, maxCounter);

    if (newValue > maxCounter) _snack('Maximum limit reached!');

    if (clamped == _counter) return;

    setState(() {
      if (saveHistory) _pushHistory(_counter);
      _counter = clamped;
    });

    _checkTargets();
  }

  void _increment() => _setCounter(_counter + _incrementBy, saveHistory: true);

  void _decrement() {
    if (_counter == 0) {
      _snack('Already at 0');
      return;
    }
    _setCounter(_counter - 1, saveHistory: true);
  }

  void _reset() {
    if (_counter == 0) return;
    _setCounter(0, saveHistory: true);
  }

  void _undo() {
    if (_history.isEmpty) {
      _snack('Nothing to undo');
      return;
    }
    final prev = _history.removeLast();
    setState(() => _counter = prev);
    _checkTargets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inclass 04 - Counter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                border: Border.all(color: counterColor, width: 2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '$_counter',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 54,
                  fontWeight: FontWeight.bold,
                  color: counterColor,
                ),
              ),
            ),

            const SizedBox(height: 14),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _incController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Custom increment',
                      hintText: '1',
                      errorText: _incError,
                      border: const OutlineInputBorder(),
                    ),
                    onChanged: _validateAndSetIncrement,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  '+$_incrementBy',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: counterColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton.icon(
                  onPressed: _increment,
                  icon: const Icon(Icons.add),
                  label: const Text('Increment'),
                ),
                ElevatedButton.icon(
                  onPressed: _decrement,
                  icon: const Icon(Icons.remove),
                  label: const Text('Decrement'),
                ),
                OutlinedButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
                OutlinedButton.icon(
                  onPressed: _undo,
                  icon: const Icon(Icons.undo),
                  label: const Text('Undo'),
                ),
              ],
            ),

            const SizedBox(height: 14),

            Slider(
              min: minCounter.toDouble(),
              max: maxCounter.toDouble(),
              value: _counter.toDouble(),
              onChanged: (v) => _setCounter(v.toInt(), saveHistory: true),
            ),

            const SizedBox(height: 10),

            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'History (previous values):',
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
            const SizedBox(height: 6),
            Expanded(
              child: _history.isEmpty
                  ? const Center(child: Text('No history yet.'))
                  : ListView.builder(
                      itemCount: _history.length,
                      itemBuilder: (context, index) {
                        final value = _history[_history.length - 1 - index];
                        return ListTile(
                          leading: const Icon(Icons.history),
                          title: Text('Previous: $value'),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const CounterImageToggleApp());
}

class CounterImageToggleApp extends StatelessWidget {
  const CounterImageToggleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const HomePage();
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _counter = 0;
  int _step = 1;
  bool _isDark = false;
  bool _isFirstImage = true;

  final List<int> _history = [];

  void _saveHistory() {
    _history.add(_counter);
    if (_history.length > 5) {
      _history.removeAt(0);
    }
  }

  void _switchWallpaper() {
    _isFirstImage = !_isFirstImage;
  }

  void _increment() {
    _saveHistory();
    setState(() {
      _counter += _step;
      _switchWallpaper();
    });
  }

  void _decrement() {
    if (_counter == 0) return;
    _saveHistory();
    setState(() {
      _counter -= _step;
      if (_counter < 0) _counter = 0;
      _switchWallpaper();
    });
  }

  void _reset() {
    if (_counter == 0) return;
    _saveHistory();
    setState(() {
      _counter = 0;
      _switchWallpaper();
    });
  }

  void _undo() {
    if (_history.isEmpty) return;
    setState(() {
      _counter = _history.removeLast();
      _switchWallpaper();
    });
  }

  void _setStep(int value) {
    setState(() {
      _step = value;
      _switchWallpaper();
    });
  }

  void _toggleTheme() {
    setState(() {
      _isDark = !_isDark;
      _switchWallpaper();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('CW1 Counter & Toggle'),
        ),
        body: Stack(
          children: [
            // WALLPAPER WITH SMOOTH FADE
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 600),
              transitionBuilder: (child, animation) =>
                  FadeTransition(opacity: animation, child: child),
              child: Image.asset(
                _isFirstImage
                    ? 'assets/images/akaza.jpeg'
                    : 'assets/images/wallpaper.jpg',
                key: ValueKey<bool>(_isFirstImage),
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
            ),

            // CONTENT ON TOP
            Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Counter: $_counter',
                      style: const TextStyle(
                        fontSize: 28,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Current Step: $_step',
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: () => _setStep(1),
                          child: const Text('+1'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () => _setStep(5),
                          child: const Text('+5'),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () => _setStep(10),
                          child: const Text('+10'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: _counter == 0 ? null : _decrement,
                          child: const Text('Decrement'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _increment,
                          child: const Text('Increment'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                          onPressed: _counter == 0 ? null : _reset,
                          child: const Text('Reset'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: _history.isEmpty ? null : _undo,
                          child: const Text('Undo'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // THIS IS NOW THE LIGHT/DARK MODE BUTTON
                    ElevatedButton(
                      onPressed: _toggleTheme,
                      child: Text(
                        _isDark ? 'Switch to Light Mode' : 'Switch to Dark Mode',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

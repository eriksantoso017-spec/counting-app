import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String counterKey = 'infinite_counter_value';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Color(0xFF010101),
      statusBarIconBrightness: Brightness.light,
    ),
  );
  runApp(const CounterApp());
}

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter',
      theme: ThemeData(
        primarySwatch: Colors.grey,
        scaffoldBackgroundColor: const Color(0xFF010101),
        fontFamily: 'OneUI6',
      ),
      home: const CounterScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  BigInt _counter = BigInt.zero;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCounter();
  }

  Future<void> _loadCounter() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final value = prefs.getString(counterKey);
      if (value != null) {
        setState(() {
          _counter = BigInt.parse(value);
          _isLoading = false;
        });
      } else {
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading counter: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _saveCounter() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(counterKey, _counter.toString());
    } catch (e) {
      debugPrint('Error saving counter: $e');
    }
  }

  Future<void> _handleCount() async {
    // Haptic feedback
    HapticFeedback.mediumImpact();
    
    setState(() {
      _counter = _counter + BigInt.one;
    });
    await _saveCounter();
  }

  Future<void> _handleDecrease() async {
    // Prevent counter from going below 0
    if (_counter <= BigInt.zero) {
      return;
    }
    
    // Haptic feedback
    HapticFeedback.mediumImpact();
    
    setState(() {
      _counter = _counter - BigInt.one;
    });
    await _saveCounter();
  }

  Future<void> _handleReset() async {
    // Stronger haptic feedback for reset
    HapticFeedback.heavyImpact();
    
    setState(() {
      _counter = BigInt.zero;
    });
    await _saveCounter();
  }

  String _formatNumber(BigInt num) {
    return num.toString().replaceAllMapped(
      RegExp(r'(\d)(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]},',
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        backgroundColor: Color(0xFF010101),
        body: Center(
          child: CircularProgressIndicator(
            color: Colors.white,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFF010101),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            children: [
              const SizedBox(height: 60),
              // Counter Display
              Expanded(
                child: Center(
                  child: Text(
                    _formatNumber(_counter),
                    style: const TextStyle(
                      fontSize: 96,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      letterSpacing: -2,
                      fontFamily: 'OneUI6',
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              // Buttons Container
              Padding(
                padding: const EdgeInsets.only(bottom: 40),
                child: Column(
                  children: [
                    // Main Buttons Row
                    Row(
                      children: [
                        Expanded(
                          child: _PillButton(
                            text: 'Kurangi',
                            onPressed: _handleDecrease,
                            isEnabled: _counter > BigInt.zero,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _PillButton(
                            text: 'Hitung',
                            onPressed: _handleCount,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Reset Button
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      child: _ResetButton(
                        text: 'Reset',
                        onPressed: _handleReset,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isEnabled;

  const _PillButton({
    required this.text,
    required this.onPressed,
    this.isEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isEnabled ? onPressed : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFd39bf4),
        disabledBackgroundColor: const Color(0xFF6b4d7a),
        padding: const EdgeInsets.symmetric(vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
        ),
        elevation: 2,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          letterSpacing: 1,
          fontFamily: 'OneUI6',
        ),
      ),
    );
  }
}

class _ResetButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const _ResetButton({
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: const Color(0xFF010101),
        side: const BorderSide(
          color: Color(0xFF0b0b0b),
          width: 2,
        ),
        padding: const EdgeInsets.symmetric(vertical: 20),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        elevation: 2,
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: Color(0xFF656565),
          letterSpacing: 1,
          fontFamily: 'OneUI6',
        ),
      ),
    );
  }
}


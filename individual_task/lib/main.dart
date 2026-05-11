import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: BeautyServiceScreen(),
  ));
}

class BeautyServiceScreen extends StatefulWidget {
  const BeautyServiceScreen({super.key});

  @override
  State<BeautyServiceScreen> createState() => _BeautyServiceScreenState();
}

class _BeautyServiceScreenState extends State<BeautyServiceScreen> {
  // Стан нашого вікна
  bool _isBooked = false;

  void _toggleBooking() {
    setState(() {
      _isBooked = !_isBooked; // Змінюємо булеве значення на протилежне
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Послуги краси'),
        backgroundColor: Colors.pink.shade50,
      ),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 500), // Плавна зміна кольору
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: _isBooked ? Colors.green.shade50 : Colors.blue.shade50,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: _isBooked ? Colors.green : Colors.blue),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _isBooked ? Icons.check_circle : Icons.calendar_today,
                size: 80,
                color: _isBooked ? Colors.green : Colors.blue,
              ),
              const SizedBox(height: 20),
              Text(
                _isBooked ? 'Ви записані на візит!' : 'Манікюр: є вільні місця',
                key: const Key('statusText'),
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _toggleBooking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _isBooked ? Colors.red.shade100 : Colors.blue.shade100,
                  foregroundColor: Colors.black87,
                ),
                child: Text(_isBooked ? 'Скасувати запис' : 'Записатись зараз'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
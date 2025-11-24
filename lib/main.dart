import 'package:flutter/material.dart';
import 'trip.dart';
import 'trip_summary_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Trip Fuel & Cost Planner',
      home: TripInputPage(),
    );
  }
}

// Page 1: user enters trip data

class TripInputPage extends StatefulWidget {
  const TripInputPage({super.key});

  @override
  State<TripInputPage> createState() => _TripInputPageState();
}

class _TripInputPageState extends State<TripInputPage> {
  // Text field controllers
  final TextEditingController _distanceController = TextEditingController();
  final TextEditingController _efficiencyController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  String _message = 'Enter trip details and press SHOW SUMMARY.';

  Color _bgColor = Colors.white;
  String _selectedColor = 'White';

  @override
  void dispose() {
    _distanceController.dispose();
    _efficiencyController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  // Validate input and navigate to summary page
  void _goToSummary() {
    final distance = double.tryParse(_distanceController.text.trim());
    final efficiency = double.tryParse(_efficiencyController.text.trim());
    final price = double.tryParse(_priceController.text.trim());

    if (distance == null ||
        distance <= 0 ||
        efficiency == null ||
        efficiency <= 0 ||
        price == null ||
        price <= 0) {
      setState(() {
        _message = 'Please enter valid positive numbers in all fields.';
      });
      return;
    }

    final trip = Trip(
      distanceKm: distance,
      kmPerLiter: efficiency,
      pricePerLiter: price,
    );

    setState(() {
      _message = 'Trip data accepted. Showing summary...';
    });

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const TripSummaryPage(),
        settings: RouteSettings(arguments: trip),
      ),
    );
  }

  void _showColorPicker() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Select page color'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildColorOption('White', Colors.white),
              _buildColorOption('Light Blue', Colors.lightBlue.shade100),
              _buildColorOption('Blue', Colors.blue.shade200),
              _buildColorOption('Light Red', Colors.red.shade100),
              _buildColorOption('Red', Colors.red.shade200),
              _buildColorOption('Light Green', Colors.green.shade100),
              _buildColorOption('Green', Colors.green.shade300),
              _buildColorOption('Light Purple', Colors.purple.shade100),
              _buildColorOption('Purple', Colors.purple.shade300),
            ],
          ),
        );
      },
    );
  }

  Widget _buildColorOption(String label, Color color) {
    final bool isSelected = _selectedColor == label;

    return ListTile(
      leading: CircleAvatar(backgroundColor: color),
      title: Text(label),
      trailing: isSelected ? const Icon(Icons.check) : null,
      onTap: () {
        setState(() {
          _selectedColor = label;
          _bgColor = color;
        });
        Navigator.of(context).pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      appBar: AppBar(
        title: const Text('Trip Fuel & Cost Planner'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.palette),
            tooltip: 'Change page color',
            onPressed: _showColorPicker,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Trip Distance (km)',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: 320,
                height: 50,
                child: TextField(
                  controller: _distanceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'e.g., 250',
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Fuel Efficiency (km per liter)',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: 320,
                height: 50,
                child: TextField(
                  controller: _efficiencyController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'e.g., 15',
                  ),
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'Fuel Price per Liter',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: 320,
                height: 50,
                child: TextField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'e.g., 1.5',
                  ),
                ),
              ),

              const SizedBox(height: 24),

              SizedBox(
                width: 320,
                height: 48,
                child: ElevatedButton(
                  onPressed: _goToSummary,
                  child: const Text(
                    'SHOW SUMMARY',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text(
                _message,
                style: const TextStyle(fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

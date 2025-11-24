import 'package:flutter/material.dart';
import 'trip.dart';

class TripSummaryPage extends StatelessWidget {
  const TripSummaryPage({super.key});

  String _format(double v) => v.toStringAsFixed(2);

  @override
  Widget build(BuildContext context) {
    final Trip trip =
        ModalRoute.of(context)!.settings.arguments as Trip;

    final double fuelNeeded = trip.distanceKm / trip.kmPerLiter;
    final double totalCost = fuelNeeded * trip.pricePerLiter;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trip Summary'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Trip Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Distance: ${_format(trip.distanceKm)} km'),
              Text('Efficiency: ${_format(trip.kmPerLiter)} km/L'),
              Text('Fuel Price: ${_format(trip.pricePerLiter)} per liter'),

              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 8),
              const Text(
                'Calculated Results',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text('Fuel Needed: ${_format(fuelNeeded)} liters'),
              Text('Total Fuel Cost: ${_format(totalCost)}'),

              const SizedBox(height: 24),
              SizedBox(
                width: 320,
                height: 48,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: const Text(
                    'EDIT TRIP',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

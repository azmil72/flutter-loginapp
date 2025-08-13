import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import '../widgets/map_widget.dart';

class ItemDetailPage extends StatelessWidget {
  final String title;
  final LatLng pickupLocation;
  final LatLng deliveryLocation;

  const ItemDetailPage({
    super.key,
    required this.title,
    required this.pickupLocation,
    required this.deliveryLocation,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        children: [
          // Peta
          SizedBox(
            height: 300,
            child: MapWidget(
              pickupLocation: pickupLocation,
              deliveryLocation: deliveryLocation,
            ),
          ),

          // Deskripsi lokasi dengan ikon
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.green),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Pickup: (${pickupLocation.latitude}, ${pickupLocation.longitude})',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.red),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Delivery: (${deliveryLocation.latitude}, ${deliveryLocation.longitude})',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: const [
                    Icon(Icons.local_shipping, color: Colors.grey),
                    SizedBox(width: 8),
                    Text(
                      'Kendaraan dalam perjalanan',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Spacer(),

          // Tombol aksi
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Order diterima!')),
                      );
                    },
                    icon: const Icon(Icons.check_circle_outline),
                    label: const Text('Terima Order'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

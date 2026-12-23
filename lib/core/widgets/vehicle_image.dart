import 'package:flutter/material.dart';

/// Our own picture of a vehicle type (the same artwork the rider app shows).
/// A type without a picture falls back to [fallbackIcon].
class VehicleImage extends StatelessWidget {
  final String vehicleId;
  final double width;
  final IconData fallbackIcon;

  const VehicleImage({
    super.key,
    required this.vehicleId,
    this.width = 110,
    this.fallbackIcon = Icons.directions_car_rounded,
  });

  /// The id the picture files are named after; null when there is none.
  static String? assetKey(String? id) {
    final t = (id ?? '').trim().toLowerCase();
    if (t == 'motor' || t == 'bike' || t == 'scooter') return 'motorcycle';
    const known = {
      'car', 'taxi', 'suv', 'vip', 'airport', 'women', 'van', 'microbus',
      'motorcycle', 'water_tanker', 'moving_truck', 'car_wash', 'other',
    };
    return known.contains(t) ? t : null;
  }

  @override
  Widget build(BuildContext context) {
    final key = assetKey(vehicleId);
    final icon = Icon(fallbackIcon, size: width * 0.45, color: Colors.black54);
    if (key == null) return SizedBox(width: width, height: width * 0.5, child: Center(child: icon));
    return SizedBox(
      width: width,
      height: width * 0.5,
      child: Image.asset(
        'assets/images/vehicles/$key.png',
        fit: BoxFit.contain,
        cacheWidth: (width * 3).round(),
        errorBuilder: (_, _, _) => Center(child: icon),
      ),
    );
  }
}

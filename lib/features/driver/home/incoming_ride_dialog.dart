import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/widgets/fare_with_promo.dart';
import '../../../../core/widgets/vehicle_image.dart';
import '../onboarding/car_info/driver_vehicle_catalog.dart';
import '../../../../l10n/app_localizations.dart';
import '../../driver/home/rides/model/ride_model.dart';

class IncomingRideDialog extends StatefulWidget {
  final DriverRideModel ride;
  final VoidCallback onAccept;
  final VoidCallback onReject;

  const IncomingRideDialog({
    super.key,
    required this.ride,
    required this.onAccept,
    required this.onReject,
  });

  @override
  State<IncomingRideDialog> createState() => IncomingRideDialogState();
}

/// How long the driver has to accept an offer (the server waits the same time per wave).
const int kOfferSeconds = 40;

class IncomingRideDialogState extends State<IncomingRideDialog>
    with SingleTickerProviderStateMixin {
  static const _green = Color(0xFF16A34A);

  int _countdown = kOfferSeconds;
  Timer? _timer;
  Timer? _ringTimer;
  // Drives the big ring smoothly over the whole offer time.
  late AnimationController _arc;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();

    _arc = AnimationController(
      vsync: this,
      duration: const Duration(seconds: kOfferSeconds),
    )..forward();

    HapticFeedback.heavyImpact();
    _ringTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      SystemSound.play(SystemSoundType.alert);
      HapticFeedback.heavyImpact();
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_submitting) return;
      if (_countdown == 0) {
        t.cancel();
        widget.onReject();
      } else {
        setState(() => _countdown--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ringTimer?.cancel();
    _arc.dispose();
    super.dispose();
  }

  String _fmtScheduled(DateTime d) {
    final h = d.hour.toString().padLeft(2, '0');
    final m = d.minute.toString().padLeft(2, '0');
    return '${d.day}/${d.month} · $h:$m';
  }

  Color get _ringColor => _countdown <= 5
      ? const Color(0xFFEF4444)
      : _countdown <= 15
      ? const Color(0xFFF59E0B)
      : const Color(0xFF22C55E);

  /// The vehicle the rider asked for, named in the app's language.
  String? _vehicleName(bool isArabic) {
    final id =
        VehicleImage.assetKey(widget.ride.vehicleType) ??
        widget.ride.vehicleType;
    if (id == null || id.isEmpty) return null;
    if (id == 'women') return isArabic ? 'رحلة نسائية' : 'Women ride';
    for (final t in [
      ...DriverVehicleCatalog.types,
      ...DriverVehicleCatalog.fallback,
    ]) {
      if (t.id == id) return isArabic ? t.labelAr : t.labelEn;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final ride = widget.ride;
    final eta = ride.etaMinutes;
    final vehicleName = _vehicleName(isArabic);
    final maxH = MediaQuery.of(context).size.height * 0.92;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.fromLTRB(10, 24, 10, 14),
      alignment: Alignment.bottomCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: maxH),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF111111), Color(0xFF1F1F1F)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(32),
            boxShadow: const [BoxShadow(color: Colors.black45, blurRadius: 36)],
          ),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Title and the vehicle that was asked for
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        t.incomingRideTitle,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if (vehicleName != null)
                      Container(
                        padding: const EdgeInsets.fromLTRB(10, 4, 12, 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            VehicleImage(
                              vehicleId: ride.vehicleType ?? 'car',
                              width: 44,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              vehicleName,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 18),

                // The big countdown ring
                SizedBox(
                  width: 176,
                  height: 176,
                  child: AnimatedBuilder(
                    animation: _arc,
                    builder: (_, _) => CustomPaint(
                      painter: _CountdownRingPainter(
                        progress: 1 - _arc.value,
                        color: _ringColor,
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$_countdown',
                              style: TextStyle(
                                color: _countdown <= 5
                                    ? const Color(0xFFFCA5A5)
                                    : Colors.white,
                                fontSize: 64,
                                height: 1,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              t.incomingSecondsUnit,
                              style: const TextStyle(
                                color: Colors.white60,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // The price, as large as the countdown
                FareWithPromo(
                  ride: ride,
                  compact: true,
                  alignment: CrossAxisAlignment.center,
                  fareStyle: const TextStyle(
                    color: Colors.white,
                    fontSize: 44,
                    height: 1.05,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _pill(
                      Icons.straighten_rounded,
                      ride.estimatedDistanceKm != null
                          ? t.distanceKmUnit(
                              ride.estimatedDistanceKm!.toStringAsFixed(1),
                            )
                          : '—',
                    ),
                    if (eta != null)
                      _pill(
                        Icons.navigation_rounded,
                        t.incomingReachPickup(eta),
                      ),
                    if (ride.paymentMethod != null)
                      _pill(
                        ride.paymentMethod == 'sham_cash'
                            ? Icons.phone_android_rounded
                            : Icons.payments_rounded,
                        ride.paymentMethod == 'sham_cash' ? t.shamCash : t.cash,
                      ),
                  ],
                ),
                if (ride.scheduledAt != null) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.event_rounded,
                          color: Colors.white70,
                          size: 16,
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            t.incomingScheduledPickup(
                              _fmtScheduled(ride.scheduledAt!.toLocal()),
                            ),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),

                // Where from, where to
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.07),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      _locRow(
                        _green,
                        t.ridePickupLabel,
                        ride.pickupAddress ??
                            '${ride.pickupLat.toStringAsFixed(4)}, ${ride.pickupLng.toStringAsFixed(4)}',
                      ),
                      for (var i = 0; i < ride.waypoints.length; i++) ...[
                        _link(),
                        _locRow(
                          const Color(0xFFF59E0B),
                          '${t.multiStopLabel} ${i + 1}',
                          ride.waypoints[i].address ??
                              '${ride.waypoints[i].lat.toStringAsFixed(4)}, ${ride.waypoints[i].lng.toStringAsFixed(4)}',
                        ),
                      ],
                      _link(),
                      _locRow(
                        const Color(0xFFEF4444),
                        t.rideDropoffLabel,
                        ride.dropoffAddress ??
                            '${ride.dropoffLat.toStringAsFixed(4)}, ${ride.dropoffLng.toStringAsFixed(4)}',
                        square: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),

                // Decline (small) and accept (big)
                Row(
                  children: [
                    SizedBox(
                      width: 64,
                      height: 64,
                      child: Semantics(
                        button: true,
                        label: t.incomingRideDecline,
                        child: OutlinedButton(
                          onPressed: _submitting ? null : widget.onReject,
                          style: OutlinedButton.styleFrom(
                            padding: EdgeInsets.zero,
                            side: BorderSide(
                              color: Colors.white.withValues(alpha: 0.25),
                              width: 1.5,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: const Icon(
                            Icons.close_rounded,
                            color: Colors.white70,
                            size: 28,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 64,
                        child: ElevatedButton(
                          onPressed: _submitting
                              ? null
                              : () {
                                  _timer?.cancel();
                                  _arc.stop();
                                  setState(() => _submitting = true);
                                  widget.onAccept();
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _green,
                            disabledBackgroundColor: _green,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                          ),
                          child: _submitting
                              ? const SizedBox(
                                  width: 26,
                                  height: 26,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 3,
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.check_rounded,
                                      color: Colors.white,
                                      size: 26,
                                    ),
                                    const SizedBox(width: 8),
                                    Flexible(
                                      child: FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          t.incomingRideAccept,
                                          maxLines: 1,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w900,
                                            fontSize: 18,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _pill(IconData icon, String text) => ConstrainedBox(
    constraints: BoxConstraints(
      maxWidth: MediaQuery.of(context).size.width - 76,
    ),
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white70, size: 15),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    ),
  );

  Widget _link() => Align(
    alignment: AlignmentDirectional.centerStart,
    child: Container(
      margin: const EdgeInsetsDirectional.only(start: 5, top: 3, bottom: 3),
      width: 2,
      height: 14,
      color: Colors.white24,
    ),
  );

  Widget _locRow(Color c, String title, String sub, {bool square = false}) =>
      Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              color: c,
              shape: square ? BoxShape.rectangle : BoxShape.circle,
              borderRadius: square ? BorderRadius.circular(3) : null,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white54,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
                Text(
                  sub,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      );
}

/// A ring that empties clockwise as the offer runs out.
class _CountdownRingPainter extends CustomPainter {
  final double progress; // 1 = full, 0 = empty
  final Color color;

  _CountdownRingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 12.0;
    final rect = Offset.zero & size;
    final arcRect = rect.deflate(stroke / 2 + 2);

    canvas.drawCircle(
      rect.center,
      arcRect.width / 2,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = Colors.white.withValues(alpha: 0.1),
    );

    final sweep = 2 * math.pi * progress.clamp(0.0, 1.0);
    if (sweep <= 0) return;

    // soft glow under the arc
    canvas.drawArc(
      arcRect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke + 8
        ..strokeCap = StrokeCap.round
        ..color = color.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8),
    );
    canvas.drawArc(
      arcRect,
      -math.pi / 2,
      sweep,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..strokeCap = StrokeCap.round
        ..color = color,
    );
  }

  @override
  bool shouldRepaint(_CountdownRingPainter old) =>
      old.progress != progress || old.color != color;
}

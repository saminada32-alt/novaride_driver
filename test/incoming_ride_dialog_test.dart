import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:novaride_driver/features/driver/home/incoming_ride_dialog.dart';
import 'package:novaride_driver/features/driver/home/rides/model/ride_model.dart';
import 'package:novaride_driver/l10n/app_localizations.dart';

DriverRideModel _ride({bool crowded = false}) => DriverRideModel(
      id: 1,
      status: DriverRideStatus.searching,
      pickupLat: 33.5,
      pickupLng: 36.2,
      dropoffLat: 33.6,
      dropoffLng: 36.3,
      pickupAddress: crowded
          ? 'ساحة الأمويين، بجانب المبنى القديم لوزارة التعليم العالي والبحث العلمي، دمشق'
          : 'ساحة الأمويين',
      dropoffAddress: crowded
          ? 'المزة - شارع الفرن - بناء الياسمين الطابق الثالث - قرب مدرسة الأمل الخاصة'
          : 'المزة',
      estimatedFare: 123456,
      originalFare: crowded ? 150000 : null,
      discountAmount: crowded ? 26544 : null,
      promoCode: crowded ? 'NOVA20' : null,
      estimatedDistanceKm: 12.3,
      etaMinutes: 8,
      paymentMethod: 'sham_cash',
      vehicleType: crowded ? 'airport' : 'taxi',
      scheduledAt: crowded ? DateTime(2026, 12, 25, 9, 30) : null,
      waypoints: crowded
          ? const [
              DriverWaypoint(lat: 1, lng: 1, address: 'محطة أولى طويلة الاسم جداً جداً جداً'),
              DriverWaypoint(lat: 2, lng: 2, address: 'محطة ثانية'),
              DriverWaypoint(lat: 3, lng: 3, address: 'محطة ثالثة'),
            ]
          : const [],
    );

Widget _host(Widget child, {Locale locale = const Locale('ar'), double scale = 1}) =>
    MaterialApp(
      locale: locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (c, w) => MediaQuery(
        data: MediaQuery.of(c).copyWith(textScaler: TextScaler.linear(scale)),
        child: w!,
      ),
      home: Scaffold(body: child),
    );

void main() {
  // iPhone SE (3rd gen) is 375x667; the older 5s/SE1 is 320x568. Test the
  // smaller one, and an even shorter window, with big system text.
  for (final size in const [Size(320, 568), Size(360, 420)]) {
    for (final locale in const [Locale('ar'), Locale('en')]) {
      testWidgets('no overflow at $size ${locale.languageCode}, big text, busy ride',
          (tester) async {
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        var accepted = 0;
        await tester.pumpWidget(_host(
          IncomingRideDialog(ride: _ride(crowded: true), onAccept: () => accepted++, onReject: () {}),
          locale: locale,
          scale: 1.3,
        ));
        await tester.pump(const Duration(milliseconds: 600));
        expect(tester.takeException(), isNull);

        // The accept button must be reachable by scrolling.
        final accept = find.text(
          AppLocalizations.of(tester.element(find.byType(IncomingRideDialog)))!.incomingRideAccept,
        );
        await tester.ensureVisible(accept);
        await tester.pump();
        await tester.tap(accept);
        await tester.pump();
        expect(accepted, 1);
        expect(tester.takeException(), isNull);
        // Ends the periodic timers the dialog owns.
        await tester.pumpWidget(const SizedBox());
      });
    }
  }

  testWidgets('counts down and rejects by itself at 0', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    var rejected = 0;
    await tester.pumpWidget(_host(
      IncomingRideDialog(ride: _ride(), onAccept: () {}, onReject: () => rejected++),
    ));
    expect(find.text('$kOfferSeconds'), findsOneWidget);
    await tester.pump(const Duration(seconds: 10));
    expect(find.text('${kOfferSeconds - 10}'), findsOneWidget);
    await tester.pump(const Duration(seconds: kOfferSeconds - 10));
    expect(find.text('0'), findsOneWidget);
    expect(rejected, 0);
    await tester.pump(const Duration(seconds: 1));
    expect(rejected, 1);
    await tester.pumpWidget(const SizedBox());
  });
}

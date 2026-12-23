// ———————————————————————————————————————————————
//  CAR INFO SCREEN (MERGED + ENHANCED VERSION)
// ———————————————————————————————————————————————
// ملف: car_info_screen.dart (معدل)
import '../../../../core/widgets/vehicle_image.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/utils/plate_format.dart';
import 'package:novaride_driver/features/driver/navigation/driver_onboarding_router.dart';
import 'package:novaride_driver/features/driver/onboarding/documents/documents_screen.dart';
import 'package:provider/provider.dart';
import 'package:dropdown_search/dropdown_search.dart';
import '../../../../core/services/app_controller.dart';
import '../../../../l10n/app_localizations.dart';
import '../car_info/provider/car_provider.dart';
import '../car_info/driver_vehicle_catalog.dart';
import '../../../../features/auth/providers/auth_provider.dart';

class CarInfoScreen extends StatefulWidget {
  const CarInfoScreen({super.key});

  @override
  State<CarInfoScreen> createState() => _CarInfoScreenState();
}

class _CarInfoScreenState extends State<CarInfoScreen> {
  final plateController = TextEditingController();
  final otherBrandController = TextEditingController();
  final customVehicleTypeController = TextEditingController();
  final yearController = TextEditingController();

  /// "Other" picked in a dropdown: the driver types the value instead. Tracked here, not by
  /// comparing the brand to "Other", because the typed text replaces that value.
  bool _otherBrand = false;
  bool _manualYear = false;

  final Map<String, List<String>> carData = {
    "Toyota": ["Corolla", "Camry", "Yaris"],
    "Hyundai": ["Elantra", "Accent"],
    "Kia": ["Rio", "Cerato", "Picanto"],
    "Nissan": ["Sunny", "Altima"],
    "Honda": ["Civic"],
    "Chevrolet": ["Aveo", "Optra"],
    "Ford": ["Focus"],
    "BMW": ["3 Series"],
    "Mercedes": ["C-Class", "E-Class"],
    "Audi": ["A4"],
    "Other": [],
  };

  List<String> get brands => carData.keys.toList();

  final List<String> years = List.generate(
    30,
    (i) => (DateTime.now().year - i).toString(),
  );

  Map<String, Color> colorMap = {};
  final List<String> passengerOptions = List.generate(
    20,
    (i) => (i + 2).toString(),
  );

  late CarProvider carProvider;
  List<DriverVehicleType> _vehicleTypes = DriverVehicleCatalog.fallback;

  @override
  void initState() {
    super.initState();
    unawaited(DriverOnboardingRouter.saveStep(DriverOnboardingStep.carInfo));
    DriverVehicleCatalog.ensureLoaded().then((_) {
      if (mounted) setState(() => _vehicleTypes = DriverVehicleCatalog.types);
    });
  }

  // إعادة تعيين الحقول عند تغيير نوع المركبة
  void resetFields(String type) {
    plateController.clear();
    otherBrandController.clear();
    customVehicleTypeController.clear();
    yearController.clear();
    _otherBrand = false;
    _manualYear = false;
    carProvider.reset();
    carProvider.setVehicleType(type);
  }

  Widget buildVehicleOption(String value, String label, IconData icon) {
    final selected = carProvider.car.vehicleType == value;
    final hasPicture = VehicleImage.assetKey(value) != null;
    return GestureDetector(
      onTap: () => resetFields(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF6F6F6) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: selected ? const Color(0xFF111111) : Colors.grey.shade300,
            width: selected ? 2 : 1.2,
          ),
        ),
        child: Row(
          children: [
            // Our picture of the vehicle, the same one riders see.
            hasPicture
                ? VehicleImage(vehicleId: value, width: 104)
                : SizedBox(
                    width: 104,
                    height: 52,
                    child: Icon(icon, size: 30, color: Colors.black54),
                  ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                ),
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? const Color(0xFF111111) : Colors.transparent,
                border: Border.all(
                  color: selected ? const Color(0xFF111111) : Colors.grey.shade400,
                  width: 1.5,
                ),
              ),
              child: selected
                  ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  /// "Other" is stored as an English key; show it in the app's language.
  String _label(String item, AppLocalizations local) => item == 'Other' ? local.other : item;

  /// Select a brand: "Other" opens a text field, anything else is the brand itself.
  void _pickBrand(String? val) {
    if (val == 'Other') {
      setState(() => _otherBrand = true);
      final typed = otherBrandController.text.trim();
      carProvider.setBrand(typed.isEmpty ? null : typed);
    } else {
      setState(() => _otherBrand = false);
      carProvider.setBrand(val);
    }
  }

  /// A typed year, or null when it is not a plausible manufacture year.
  String? _validYear(String raw) {
    final y = int.tryParse(raw.trim());
    if (y == null || y < 1950 || y > DateTime.now().year + 1) return null;
    return y.toString();
  }

  // نجمة حمراء للحقول المطلوبة
  Widget requiredLabel(String text) {
    return Row(
      children: [
        Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
        const Text(' *', style: TextStyle(color: Colors.red)),
      ],
    );
  }

  InputDecoration inputDecoration({String? hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontWeight: FontWeight.bold),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.grey),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.green, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    final controller = context.watch<AppController>();
    final isArabic = controller.isArabic;

    carProvider = context.watch<CarProvider>();

    colorMap = {
      local.white: Colors.white,
      local.black: Colors.black,
      local.green: Colors.green,
      local.blue: Colors.blue,
      local.red: Colors.red,
      local.yellow: Colors.yellow,
      local.grey: Colors.grey,
      local.orange: Colors.orange,
      local.purple: Colors.purple,
      local.brown: Colors.brown,
    };

    bool isValid() {
      final c = carProvider.car;
      if (c.vehicleType == null) return false;

      // فان / مكرو
      if (c.vehicleType == "van" || c.vehicleType == "microbus") {
        return c.passengerCount != null &&
            (c.vehicleType == "microbus"
                ? (c.plateNumber?.trim().isNotEmpty ?? false)
                : SyrianPlate.isValid(c.plateNumber)) &&
            c.year != null &&
            c.color != null;
      }

      // دراجة
      if (c.vehicleType == "motorcycle") {
        return (c.plateNumber?.isNotEmpty ?? false) &&
            c.brand != null &&
            c.color != null &&
            c.passengerCount != null;
      }

      // صهريج ماء
      if (c.vehicleType == "water_tanker") {
        return SyrianPlate.isValid(c.plateNumber) &&
            c.year != null &&
            c.color != null &&
            (c.tankerCapacity != null && c.tankerCapacity! > 0);
      }

      // نقل عفش
      if (c.vehicleType == "moving_truck") {
        return SyrianPlate.isValid(c.plateNumber) &&
            c.year != null &&
            c.color != null &&
            (c.cargoVolume != null && c.cargoVolume! > 0);
      }

      // غسيل سيارات (خدمة) - نطلب فقط رقم اللوحة واللون والسنة أو حقل خدمة
      if (c.vehicleType == "car_wash") {
        return SyrianPlate.isValid(c.plateNumber) &&
            c.year != null &&
            c.color != null &&
            (c.hasPressureWasher != null);
      }

      // نوع آخر (كتابة يدوية)
      if (c.vehicleType == "other") {
        return (c.customVehicleType?.trim().isNotEmpty ?? false) &&
            SyrianPlate.isValid(c.plateNumber) &&
            c.year != null &&
            c.color != null;
      }

      // سيارات عادية (جيب / VIP / تكسي كمان)
      return c.brand != null &&
          (c.brand != "Other" || (c.brand?.isNotEmpty ?? false)) &&
          (SyrianPlate.usesFreeText(c.vehicleType)
              ? (c.plateNumber?.trim().isNotEmpty ?? false)
              : SyrianPlate.isValid(c.plateNumber)) &&
          c.year != null &&
          c.color != null;
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.directions_car, color: Colors.green),
            SizedBox(width: 8),
            Text(
              "NovaRide",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              controller.changeLanguage(isArabic ? 'en' : 'ar');
            },
            child: Text(
              isArabic ? "EN" : "AR",
              style: const TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Text(
              local.vehicleInfoTitle,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),

            // أنواع المركبات من السيرفر (مع fallback محلي)
            ..._vehicleTypes.map((t) {
              final label = isArabic ? t.labelAr : t.labelEn;
              return buildVehicleOption(t.id, label, t.icon);
            }),
            buildVehicleOption('other', local.other, Icons.edit_outlined),

            const SizedBox(height: 30),

            if (carProvider.car.vehicleType != null) ...[
              if (carProvider.car.vehicleType == 'other') ...[
                requiredLabel(local.enterCustomVehicleType),
                const SizedBox(height: 6),
                TextField(
                  controller: customVehicleTypeController,
                  decoration: inputDecoration(hint: local.enterCustomVehicleType),
                  onChanged: carProvider.setCustomVehicleType,
                ),
                const SizedBox(height: 25),
              ],
              // رقم اللوحة
              requiredLabel(
                carProvider.car.vehicleType == "motorcycle"
                    ? local.motorcyclePlateNumber
                    : local.licensePlate,
              ),
              const SizedBox(height: 6),
              TextField(
                controller: plateController,
                // New Syrian plate (NN-NNNNN): digits only. Motorcycles, taxis
                // and microbuses keep free text.
                keyboardType:
                    SyrianPlate.usesFreeText(carProvider.car.vehicleType)
                    ? TextInputType.text
                    : TextInputType.number,
                textDirection:
                    SyrianPlate.usesFreeText(carProvider.car.vehicleType)
                    ? null
                    : TextDirection.ltr,
                inputFormatters:
                    SyrianPlate.usesFreeText(carProvider.car.vehicleType)
                    ? null
                    : [SyrianPlateFormatter()],
                decoration: inputDecoration(
                  hint: SyrianPlate.usesFreeText(carProvider.car.vehicleType)
                      ? local.enterMotorPlate
                      : local.plateNewFormatHint,
                ),
                onChanged: (val) => carProvider.setPlateNumber(val),
              ),
              const SizedBox(height: 25),

              // السيارة (كما كانت)
              if (const {'car', 'suv', 'taxi', 'vip', 'airport'}
                      .contains(carProvider.car.vehicleType) ||
                  carProvider.car.vehicleType == "wheelchair_accessible" ||
                  carProvider.car.vehicleType == "other") ...[
                requiredLabel(local.manufacturer),
                const SizedBox(height: 6),
                DropdownSearch<String>(
                  items: brands,
                  itemAsString: (b) => _label(b, local),
                  selectedItem: _otherBrand ? 'Other' : carProvider.car.brand,
                  popupProps: PopupProps.dialog(showSearchBox: true),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: inputDecoration(),
                  ),
                  onChanged: _pickBrand,
                ),
                const SizedBox(height: 15),
                if (_otherBrand) ...[
                  requiredLabel(local.enterOtherBrand),
                  const SizedBox(height: 6),
                  TextField(
                    controller: otherBrandController,
                    decoration: inputDecoration(hint: local.enterOtherBrand),
                    onChanged: (val) =>
                        carProvider.setBrand(val.trim().isEmpty ? null : val.trim()),
                  ),
                  const SizedBox(height: 15),
                ],
              ],

              // اللون لجميع المركبات
              requiredLabel(local.vehicleColor),
              const SizedBox(height: 6),
              DropdownSearch<String>(
                items: colorMap.keys.toList(),
                selectedItem: carProvider.car.color,
                popupProps: const PopupProps.dialog(showSearchBox: true),
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: inputDecoration(),
                ),
                onChanged: (val) => carProvider.setColor(val),
              ),
              const SizedBox(height: 25),

              // الفان والمكرو
              if (carProvider.car.vehicleType == "van" ||
                  carProvider.car.vehicleType == "microbus") ...[
                requiredLabel(local.passengerCount),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  initialValue: carProvider.car.passengerCount,
                  items: passengerOptions
                      .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                      .toList(),
                  onChanged: (val) => carProvider.setPassengerCount(val),
                  decoration: inputDecoration(hint: local.selectPassengerHint),
                ),
                const SizedBox(height: 25),
              ],

              // الدراجة
              if (carProvider.car.vehicleType == "motorcycle") ...[
                requiredLabel(local.motorcycleBrand),
                const SizedBox(height: 6),
                DropdownSearch<String>(
                  items: const ["Honda", "Yamaha", "Kawasaki", "Suzuki", "Other"],
                  itemAsString: (b) => _label(b, local),
                  selectedItem: _otherBrand ? 'Other' : carProvider.car.brand,
                  popupProps: PopupProps.dialog(showSearchBox: true),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: inputDecoration(),
                  ),
                  onChanged: _pickBrand,
                ),
                const SizedBox(height: 15),
                if (_otherBrand) ...[
                  requiredLabel(local.enterOtherBrand),
                  const SizedBox(height: 6),
                  TextField(
                    controller: otherBrandController,
                    decoration: inputDecoration(hint: local.enterOtherBrand),
                    onChanged: (val) =>
                        carProvider.setBrand(val.trim().isEmpty ? null : val.trim()),
                  ),
                  const SizedBox(height: 15),
                ],
                requiredLabel(local.motorcycleEngineSize),
                const SizedBox(height: 6),
                DropdownSearch<String>(
                  items: ["125", "150", "250", "500", "1000"],
                  selectedItem: carProvider.car.passengerCount,
                  popupProps: const PopupProps.dialog(showSearchBox: true),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: inputDecoration(),
                  ),
                  onChanged: (val) => carProvider.setPassengerCount(val),
                ),
                const SizedBox(height: 25),
              ],

              // صهريج ماء
              if (carProvider.car.vehicleType == "water_tanker") ...[
                requiredLabel(local.tankerCapacity),
                const SizedBox(height: 6),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: inputDecoration(hint: local.enterTankerCapacity),
                  onChanged: (val) =>
                      carProvider.setTankerCapacity(int.tryParse(val)),
                ),
                const SizedBox(height: 15),
              ],

              // نقل عفش
              if (carProvider.car.vehicleType == "moving_truck") ...[
                requiredLabel(local.cargoVolume),
                const SizedBox(height: 6),
                TextField(
                  keyboardType: TextInputType.number,
                  decoration: inputDecoration(hint: local.enterCargoVolume),
                  onChanged: (val) =>
                      carProvider.setCargoVolume(int.tryParse(val)),
                ),
                const SizedBox(height: 15),
              ],

              // غسيل سيارات
              if (carProvider.car.vehicleType == "car_wash") ...[
                requiredLabel(local.carWashHasPressureWasher),
                const SizedBox(height: 6),
                DropdownSearch<String>(
                  items: [local.yes, local.no],
                  selectedItem: carProvider.car.hasPressureWasher == true
                      ? local.yes
                      : local.no,
                  popupProps: const PopupProps.dialog(showSearchBox: true),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: inputDecoration(),
                  ),
                  onChanged: (val) =>
                      carProvider.setHasPressureWasher(val == local.yes),
                ),
                const SizedBox(height: 15),
              ],

              // السنة للسيارات والفان والصهريج ونقل العفش وغسيل السيارات ونوع آخر
              if (carProvider.car.vehicleType != "motorcycle") ...[
                requiredLabel(local.vehicleYear),
                const SizedBox(height: 6),
                DropdownSearch<String>(
                  // Older cars are not in the list: "Other" lets the driver type the year.
                  items: [...years, 'Other'],
                  itemAsString: (y) => _label(y, local),
                  selectedItem: _manualYear ? 'Other' : carProvider.car.year,
                  popupProps: const PopupProps.menu(showSearchBox: true),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    dropdownSearchDecoration: inputDecoration(),
                  ),
                  onChanged: (val) {
                    if (val == 'Other') {
                      setState(() => _manualYear = true);
                      carProvider.setYear(_validYear(yearController.text));
                    } else {
                      setState(() => _manualYear = false);
                      carProvider.setYear(val);
                    }
                  },
                ),
                if (_manualYear) ...[
                  const SizedBox(height: 15),
                  TextField(
                    controller: yearController,
                    keyboardType: TextInputType.number,
                    maxLength: 4,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: inputDecoration(hint: local.vehicleYear).copyWith(
                      counterText: '',
                      errorText: yearController.text.isNotEmpty &&
                              _validYear(yearController.text) == null
                          ? local.yearInvalid
                          : null,
                    ),
                    onChanged: (val) => carProvider.setYear(_validYear(val)),
                  ),
                ],
                const SizedBox(height: 40),
              ],

              // أزرار العودة والتالي (كما كانت)
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.black),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        local.back,
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isValid()
                            ? Colors.black
                            : const Color.fromARGB(255, 1, 0, 0),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),

                      onPressed: isValid()
                          ? () async {
                              final token = context.read<AuthProvider>().token;
                              if (token == null) return;

                              final ok = await carProvider.submitCarInfo(token);

                              if (!mounted) return;

                              if (ok) {
                                unawaited(
                                  DriverOnboardingRouter.saveStep(
                                    DriverOnboardingStep.documents,
                                  ),
                                );
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const DocumentsScreen(),
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      carProvider.errorMessage ??
                                          AppLocalizations.of(context)!.actionFailed,
                                    ),
                                    backgroundColor: Colors.red.shade600,
                                    behavior: SnackBarBehavior.floating,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                );
                              }
                            }
                          : null,
                      child: carProvider.loading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : Text(
                              local.next,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

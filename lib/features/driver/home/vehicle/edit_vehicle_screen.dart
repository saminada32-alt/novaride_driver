import 'package:flutter/material.dart';
import '../../../../core/utils/plate_format.dart';
import 'package:provider/provider.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../auth/providers/auth_provider.dart';
import 'provider/vehicle_provider.dart';

class EditVehicleScreen extends StatefulWidget {
  const EditVehicleScreen({super.key});

  @override
  State<EditVehicleScreen> createState() => _EditVehicleScreenState();
}

class _EditVehicleScreenState extends State<EditVehicleScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _brand;
  late TextEditingController _year;
  late TextEditingController _plate;
  String _originalPlate = '';
  bool get _freePlate => SyrianPlate.usesFreeText(
    context.read<VehicleProvider>().vehicle?.type,
  );
  late TextEditingController _color;

  @override
  void initState() {
    super.initState();
    final v = context.read<VehicleProvider>().vehicle;
    _brand = TextEditingController(text: v?.brand ?? '');
    _year = TextEditingController(text: v?.year ?? '');
    _originalPlate = (v?.plateNumber ?? '').trim();
    _plate = TextEditingController(text: v?.plateNumber ?? '');
    _color = TextEditingController(text: v?.color ?? '');
  }

  @override
  void dispose() {
    _brand.dispose();
    _year.dispose();
    _plate.dispose();
    _color.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final t = AppLocalizations.of(context)!;
    final token = context.read<AuthProvider>().token;
    final provider = context.read<VehicleProvider>();
    if (token == null) return;

    final ok = await provider.updateVehicle(
      token: token,
      brand: _brand.text.trim(),
      year: _year.text.trim(),
      plate: _freePlate ? _plate.text.trim() : SyrianPlate.normalize(_plate.text),
      color: _color.text.trim(),
    );

    if (!mounted) return;

    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(t.vehicleUpdated),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.saveError ?? t.actionFailed),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final provider = context.watch<VehicleProvider>();

    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: Text(t.editVehicle),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: const TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _field(_brand, t.brandLabel, Icons.branding_watermark),
              const SizedBox(height: 14),
              _field(
                _year,
                t.yearLabel,
                Icons.calendar_today,
                type: TextInputType.number,
                validator: (v) {
                  final trimmed = v?.trim() ?? '';
                  if (trimmed.isEmpty) return t.fieldRequired;
                  final year = int.tryParse(trimmed);
                  if (year == null ||
                      year < 1950 ||
                      year > DateTime.now().year + 1) {
                    return t.yearInvalid;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 14),
              _field(
                _plate,
                t.plateLabel,
                Icons.numbers,
                type: _freePlate ? TextInputType.text : TextInputType.number,
                validator: (v) {
                  final text = v?.trim() ?? '';
                  if (text.isEmpty) return t.fieldRequired;
                  // Motorcycles, taxis and microbuses have no fixed plate format.
                  if (_freePlate) return null;
                  // An unchanged plate is accepted as is (older vehicles keep their old plate).
                  if (text == _originalPlate) return null;
                  return SyrianPlate.isValid(text) ? null : t.plateInvalid;
                },
              ),
              const SizedBox(height: 14),
              _field(_color, t.colorLabel, Icons.color_lens),
              const SizedBox(height: 32),

              SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  onPressed: provider.isSaving ? null : _save,
                  child: provider.isSaving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          t.save,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    TextInputType type = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    final t = AppLocalizations.of(context)!;
    return TextFormField(
      controller: ctrl,
      keyboardType: type,
      validator: validator ??
          (v) => (v == null || v.trim().isEmpty) ? t.fieldRequired : null,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.green),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Colors.green, width: 2),
        ),
      ),
    );
  }
}

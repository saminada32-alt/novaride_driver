import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:novaride_driver/features/auth/providers/auth_provider.dart';
import 'package:novaride_driver/features/driver/navigation/driver_onboarding_router.dart';
import '../../../../l10n/app_localizations.dart';
import '../car_info/car_info_screen.dart';
import 'package:provider/provider.dart';
import '../../../../core/services/app_controller.dart';
import '../personal_info/provider/driver_provider.dart';
import '../personal_info/model/driver_info_model.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  @override
  void initState() {
    super.initState();
    unawaited(
      DriverOnboardingRouter.saveStep(DriverOnboardingStep.personalInfo),
    );
  }

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController(); // ✅ جديد
  final idController = TextEditingController();

  final birthController = TextEditingController();
  DateTime? selectedBirthDate;

  String? nameError;
  String? lastNameError; // ✅ جديد
  String? idError;
  String? ageError;

  int get age {
    if (selectedBirthDate == null) return 0;
    final today = DateTime.now();
    int age = today.year - selectedBirthDate!.year;
    if (today.month < selectedBirthDate!.month ||
        (today.month == selectedBirthDate!.month &&
            today.day < selectedBirthDate!.day)) {
      age--;
    }
    return age;
  }

  bool get isUnderAge => selectedBirthDate != null && age < 18;

  bool get isValid {
    if (selectedBirthDate == null) return false;
    if (isUnderAge) return false;

    if (firstNameController.text.trim().length < 3) return false;
    if (lastNameController.text.trim().length < 3) return false; // ✅ جديد
    if (idController.text.trim().length < 6) return false;

    return true;
  }

  Widget buildProgressBar() {
    return Row(
      children: List.generate(4, (index) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            height: 6,
            decoration: BoxDecoration(
              color: index == 0 ? Colors.green : Colors.green.withOpacity(.2),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        );
      }),
    );
  }

  Widget requiredLabel(String text, bool isArabic) {
    return Align(
      alignment: isArabic ? Alignment.centerRight : Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            text,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 4),
          const Text("*", style: TextStyle(color: Colors.red, fontSize: 16)),
        ],
      ),
    );
  }

  InputDecoration inputDecoration({required IconData icon, String? hint}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.green),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.black),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.green, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  Future<void> pickDate(AppLocalizations local) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        selectedBirthDate = picked;
        birthController.text = _formatBirth(picked);
        ageError = age < 18 ? local.ageError : null;
      });
    }
  }

  String _formatBirth(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';

  /// Typed entry (DD/MM/YYYY, digits only): valid only for a real date between 1920 and today.
  DateTime? _parseBirth(String text) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.length != 8) return null;
    final day = int.parse(digits.substring(0, 2));
    final month = int.parse(digits.substring(2, 4));
    final year = int.parse(digits.substring(4, 8));
    if (year < 1920 || month < 1 || month > 12 || day < 1) return null;
    final d = DateTime(year, month, day);
    // DateTime rolls 31/02 over to March: reject anything that changed.
    if (d.year != year || d.month != month || d.day != day) return null;
    if (d.isAfter(DateTime.now())) return null;
    return d;
  }

  void _onBirthTyped(String text, AppLocalizations local) {
    final digits = text.replaceAll(RegExp(r'[^0-9]'), '');
    final parsed = _parseBirth(text);
    setState(() {
      selectedBirthDate = parsed;
      if (digits.length < 8) {
        ageError = null; // still typing
      } else if (parsed == null) {
        ageError = local.birthDateInvalid;
      } else {
        ageError = age < 18 ? local.ageError : null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final local = AppLocalizations.of(context)!;
    final controller = context.watch<AppController>();
    final provider = context.watch<DriverProvider>();
    final isArabic = controller.isArabic;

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
              final newLang = controller.isArabic ? 'en' : 'ar';
              controller.changeLanguage(newLang);
            },
            child: Text(
              controller.isArabic ? "EN" : "AR",
              style: const TextStyle(color: Colors.black54),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                if (provider.errorMessage != null)
                  Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.red),
                    ),
                    child: Text(
                      provider.errorMessage!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),

                buildProgressBar(),
                const SizedBox(height: 30),

                Text(
                  local.personalInfoTitle,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: isArabic ? TextAlign.right : TextAlign.left,
                ),

                const SizedBox(height: 20),

                Text(
                  local.personalInfoSubtitle,
                  style: TextStyle(color: Colors.grey[600]),
                  textAlign: isArabic ? TextAlign.right : TextAlign.left,
                ),

                const SizedBox(height: 30),

                /// FIRST NAME
                requiredLabel(local.firstName, isArabic),
                const SizedBox(height: 6),
                TextField(
                  controller: firstNameController,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'[a-zA-Z\u0600-\u06FF\s]'),
                    ),
                  ],
                  decoration: inputDecoration(
                    icon: Icons.person_outline,
                    hint: local.firstNameHint,
                  ),
                  onChanged: (_) {
                    setState(() {
                      nameError = firstNameController.text.trim().length < 3
                          ? local.nameError
                          : null;
                    });
                  },
                ),
                if (nameError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      nameError!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),

                const SizedBox(height: 20),

                /// LAST NAME (جديد)
                requiredLabel(local.lastName, isArabic),
                const SizedBox(height: 6),
                TextField(
                  controller: lastNameController,
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(
                      RegExp(r'[a-zA-Z\u0600-\u06FF\s]'),
                    ),
                  ],
                  decoration: inputDecoration(
                    icon: Icons.person_outline,
                    hint: local.lastNameHint,
                  ),
                  onChanged: (_) {
                    setState(() {
                      lastNameError = lastNameController.text.trim().length < 3
                          ? local.nameError
                          : null;
                    });
                  },
                ),
                if (lastNameError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      lastNameError!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),

                requiredLabel(local.birthDate, isArabic),
                const SizedBox(height: 6),
                TextField(
                  controller: birthController,
                  keyboardType: TextInputType.number,
                  textDirection: TextDirection.ltr,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(8),
                    _BirthDateFormatter(),
                  ],
                  decoration: inputDecoration(
                    icon: Icons.calendar_month_rounded,
                    hint: local.birthDateHint,
                  ).copyWith(
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.edit_calendar_outlined),
                      onPressed: () => pickDate(local),
                    ),
                  ),
                  onChanged: (v) => _onBirthTyped(v, local),
                ),

                if (ageError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      ageError!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),

                const SizedBox(height: 20),

                requiredLabel(local.idNumber, isArabic),
                const SizedBox(height: 6),
                TextField(
                  controller: idController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: inputDecoration(
                    icon: Icons.credit_card_outlined,
                    hint: local.idHint,
                  ),
                  onChanged: (_) {
                    setState(() {
                      idError = idController.text.trim().length < 6
                          ? local.idError
                          : null;
                    });
                  },
                ),
                if (idError != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Text(
                      idError!,
                      style: const TextStyle(color: Colors.red),
                    ),
                  ),

                const SizedBox(height: 40),

                SizedBox(
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isValid ? Colors.black : Colors.grey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),

                    onPressed: isValid && !provider.isLoading
                        ? () async {
                            final token = context.read<AuthProvider>().token;
                            if (token == null) return;

                            final driver = DriverInfoModel(
                              firstName: firstNameController.text.trim(),
                              lastName: lastNameController.text.trim(),
                              idNumber: idController.text.trim(),
                              birthDate: selectedBirthDate!,
                            );

                            final ok = await provider.registerDriver(
                              driver,
                              token,
                            );

                            if (ok && mounted) {
                              unawaited(
                                DriverOnboardingRouter.saveStep(
                                  DriverOnboardingStep.carInfo,
                                ),
                              );
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const CarInfoScreen(),
                                ),
                              );
                            }
                          }
                        : null,

                    child: Text(
                      provider.isLoading ? local.loading : local.next,

                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (provider.isLoading)
            Container(
              color: Colors.black.withOpacity(.2),
              child: const Center(
                child: CircularProgressIndicator(color: Colors.green),
              ),
            ),
        ],
      ),
    );
  }
}

/// Shows digits as DD/MM/YYYY while typing (the field only ever holds digits + slashes).
class _BirthDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    final b = StringBuffer();
    for (var i = 0; i < digits.length && i < 8; i++) {
      if (i == 2 || i == 4) b.write('/');
      b.write(digits[i]);
    }
    final text = b.toString();
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}

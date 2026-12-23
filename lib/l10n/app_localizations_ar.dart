// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'نوفا رايد';

  @override
  String get genericLoadError => 'تعذّر تحميل البيانات. تحقّق من الاتصال وحاول مجدداً.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get splashTitle => 'مرحبًا بك في نوفا رايد';

  @override
  String get loginTitle => 'تسجيل الدخول إلى حسابك';

  @override
  String get loginSubtitle => 'أدخل رقم الهاتف للمتابعة';

  @override
  String get phoneHint => 'رقم الهاتف';

  @override
  String get loginButton => 'إرسال رمز التحقق';

  @override
  String get accountNotRegistered => 'هذا الرقم غير مسجل. أنشئ حساباً جديداً للمتابعة.';

  @override
  String get accountNotRegisteredTitle => 'غير مسجل';

  @override
  String otpSubtitle(Object phone) {
    return 'لقد أرسلنا الرمز إلى $phone';
  }

  @override
  String get otpDeliveryHint => 'قد يستغرق وصول الرسالة 10–30 ثانية. إذا لم تصل، اضغط إعادة إرسال.';

  @override
  String get confirm => 'تأكيد';

  @override
  String get resend => 'إعادة إرسال الرمز';

  @override
  String get personalInfoTitle => 'المعلومات الشخصية وتفاصيل السيارة';

  @override
  String get vehicleInfoTitle => 'معلومات السيارة';

  @override
  String get documentUploadTitle => 'رفع المستندات';

  @override
  String get driverVerificationTitle => 'التحقق من السائق';

  @override
  String get homeTitle => 'الرئيسية';

  @override
  String get earningsTitle => 'الأرباح';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get tripsTitle => 'الرحلات';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get welcomeTitle => 'مرحبًا بك ';

  @override
  String get welcomeSubtitle => 'انضم لآلاف السائقين وابدأ تحقيق الدخل اليوم.';

  @override
  String get personalInfoSubtitle => 'سيتم عرض اسمك الأول وتفاصيل سيارتك فقط للمسافرين أثناء الحجز';

  @override
  String get fullNameHint => 'الاسم الكامل';

  @override
  String get emailHint => 'البريد الإلكتروني';

  @override
  String get dobHint => 'تاريخ الميلاد';

  @override
  String get genderHint => 'الجنس';

  @override
  String get nextButton => 'التالي';

  @override
  String get selectGender => 'اختر الجنس';

  @override
  String get loading => 'جار التحميل...';

  @override
  String get continueButton => 'استمرار';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get passwordHint => 'كلمة المرور';

  @override
  String get confirmPasswordHint => 'تأكيد كلمة المرور';

  @override
  String get fastEarnings => 'متابعة أرباح فورية';

  @override
  String get safeTrips => 'رحلات آمنة ومؤكدة';

  @override
  String get support247 => 'دعم فني 24/7';

  @override
  String get startButton => 'ابدأ الآن';

  @override
  String get otpTitle => 'أدخل رمز التحقق';

  @override
  String get verifyButton => 'تأكيد';

  @override
  String get resendCode => 'إعادة إرسال الرمز';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get register => 'إنشاء حساب';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get dateOfBirth => 'تاريخ الميلاد';

  @override
  String get password => 'كلمة المرور';

  @override
  String get confirmPassword => 'تأكيد كلمة المرور';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get optional => 'اختياري';

  @override
  String get createAccount => 'إنشاء حساب';

  @override
  String get driverOffersText => 'بعد أن تصبح سائقاً، سنقوم بإرسال عروض وتحديثات متعلقة بخدماتنا.';

  @override
  String get termsAgreement => 'أوافق على شروط الخدمة وسياسة الخصوصية.';

  @override
  String get legalDisclaimer => 'بالتسجيل، أنت توافق على الالتزام بالقوانين السورية والمحلية وتقديم خدمات قانونية فقط عبر منصة NovaRide.';

  @override
  String get marketingText => 'انضم إلى نوفا رايد اليوم وابدأ رحلتك نحو تحقيق دخل مستدام من خلال قيادة سيارتك الخاصة. مع نوفا رايد، يمكنك الاستمتاع بمرونة العمل، وكسب المزيد من المال، والانضمام إلى مجتمع سائقين متنامي يشاركك نفس الهدف.';

  @override
  String get legalText => 'من خلال التسجيل، أنت توافق على الالتزام بالقوانين السورية والمحلية وتقديم خدمات قانونية فقط عبر منصة نوفا رايد.';

  @override
  String get nameRequired => 'يرجى إدخال الاسم الكامل';

  @override
  String get invalidEmail => 'البريد الإلكتروني غير صالح';

  @override
  String get phoneRequired => 'يرجى إدخال رقم الهاتف';

  @override
  String get invalidPhone => 'الرقم يجب أن يكون 9 أو 10 أرقام';

  @override
  String get termsTitle => 'شروط الخدمة';

  @override
  String get licenseCountry => 'بلد الترخيص';

  @override
  String get licenseNumberHint => 'رقم الترخيص';

  @override
  String get licenseCountryHint => 'اختر بلد الترخيص';

  @override
  String get licenseCountryRequired => 'يرجى اختيار بلد الترخيص';

  @override
  String get termsContent => '1. قبول الشروط\n\nمن خلال التسجيل واستخدام منصة NovaRide، فإنك توافق على الالتزام بهذه الشروط وجميع القوانين والأنظمة المحلية والدولية المعمول بها.\n\n2. الأهلية\n\nتقر بأنك مخول قانونياً لتقديم خدمات النقل في بلدك، وأن لديك رخصة قيادة سارية وجميع التصاريح المطلوبة.\n\n3. مسؤوليات السائق\n\nيجب على السائق تقديم خدمات آمنة وقانونية ومهنية، والحفاظ على تسجيل المركبة والتأمين ساريي المفعول، والالتزام بقوانين المرور وأنظمة النقل المعمول بها.\n\n4. دقة المعلومات\n\nتوافق على تقديم معلومات صحيحة وكاملة وحديثة أثناء التسجيل، والقيام بتحديثها عند الحاجة.\n\n5. الأنشطة المحظورة\n\nلا يجوز استخدام المنصة لأي أنشطة غير قانونية أو احتيالية أو مضرة أو مضللة.\n\n6. المدفوعات والرسوم\n\nقد تقوم NovaRide بفرض رسوم خدمة وفقاً للاتفاق، ويتحمل السائق مسؤولية الضرائب والالتزامات القانونية في نطاق اختصاصه.\n\n7. البيانات والخصوصية\n\nسيتم معالجة بياناتك الشخصية وفقاً للأنظمة المعمول بها لحماية البيانات.\n\n8. الإيقاف أو إنهاء الحساب\n\nتحتفظ NovaRide بالحق في إيقاف أو إنهاء أي حساب يخالف هذه الشروط أو القوانين المعمول بها.\n\n9. تحديد المسؤولية\n\nلا تتحمل NovaRide أي مسؤولية عن الأضرار غير المباشرة أو العرضية أو الناتجة عن استخدام المنصة.\n\n10. التعديلات\n\nيجوز لنا تعديل هذه الشروط من وقت لآخر، ويُعد استمرارك في استخدام المنصة موافقة على أي تعديلات.';

  @override
  String get invalidName => 'الاسم غير صالح';

  @override
  String get invalidPassword => 'كلمة المرور يجب أن تكون 6 أحرف على الأقل';

  @override
  String get passwordsDoNotMatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get search => 'بحث';

  @override
  String get verifyPhone => 'تحقق من رقم الهاتف';

  @override
  String codeSentTo(Object phone) {
    return 'تم إرسال الرمز إلى $phone';
  }

  @override
  String get verify => 'تحقق';

  @override
  String resendIn(Object seconds) {
    return 'إعادة الإرسال في $seconds ثانية';
  }

  @override
  String get firstName => 'الاسم الأول';

  @override
  String get lastName => 'اسم العائلة';

  @override
  String get idNumber => 'رقم الهوية';

  @override
  String get vehicleType => 'نوع السيارة';

  @override
  String get car => 'سيارة';

  @override
  String get motorcycle => 'دراجة نارية';

  @override
  String get van => 'فان/مكروباص';

  @override
  String get bicycle => 'دراجة هوائية';

  @override
  String get next => 'التالي';

  @override
  String get back => 'رجوع';

  @override
  String get personalInfoSubtitle2 => 'Only your first name and car details are visible to passengers during the booking';

  @override
  String get personalInfoTitle2 => 'Personal information and car details';

  @override
  String get licensePlate => 'رقم لوحة السيارة';

  @override
  String get manufacturer => 'المصنع';

  @override
  String get brand => 'الموديل';

  @override
  String get passengerCount => 'عدد الركاب';

  @override
  String get vehicleColor => 'لون السيارة';

  @override
  String get selectColor => 'اختر اللون';

  @override
  String get colorSelected => 'تم اختيار اللون';

  @override
  String get other => 'أخرى';

  @override
  String get enterCustomVehicleType => 'اكتب نوع سيارتك (مثال: بيك أب، جيب، تريلة)';

  @override
  String get enterPlate => 'أدخل رقم لوحة السيارة';

  @override
  String get white => 'أبيض';

  @override
  String get black => 'أسود';

  @override
  String get green => 'أخضر';

  @override
  String get blue => 'أزرق';

  @override
  String get red => 'أحمر';

  @override
  String get yellow => 'أصفر';

  @override
  String get grey => 'رمادي';

  @override
  String get orange => 'برتقالي';

  @override
  String get purple => 'بنفسجي';

  @override
  String get brown => 'بني';

  @override
  String get selectBrandHint => 'اختر المصنع';

  @override
  String get brandLabel => 'الماركة';

  @override
  String get enterOtherBrand => 'اكتب نوع المصنع';

  @override
  String get selectModelHint => 'اختر الموديل';

  @override
  String get selectColorHint => 'اختر اللون';

  @override
  String get selectPassengerHint => 'اختر عدد الركاب';

  @override
  String get vehicleYear => 'سنة الصنع';

  @override
  String get selectYearHint => 'اختر سنة الصنع';

  @override
  String get birthDate => 'تاريخ الميلاد';

  @override
  String get selectBirthDate => 'اختر تاريخ الميلاد';

  @override
  String get firstNameHint => 'ادخل الاسم الأول';

  @override
  String get idHint => 'ادخل رقم الهوية';

  @override
  String get underAgeError => 'غير مسموح - يجب أن يكون العمر 18 سنة أو أكثر';

  @override
  String get uploadRequiredDocuments => 'رفع المستندات المطلوبة';

  @override
  String get driverId => 'هوية السائق';

  @override
  String get drivingLicense => 'رخصة القيادة';

  @override
  String get vehicleRegistration => 'رخصة المركبة';

  @override
  String get insurance => 'التأمين';

  @override
  String get wheelchairAccessible => 'مركبة ملائمة للكراسي المتحركة';

  @override
  String get vehicleFrontPhoto => 'صورة أمامية للمركبة';

  @override
  String get vehicleInteriorPhoto => 'صورة داخل المركبة';

  @override
  String get documentsTitle => 'المستندات';

  @override
  String get documentsSubtitle => 'نحن مطالبون قانونياً بطلب بعض المستندات لتسجيلك كسائق. يتم قبول النسخ الممسوحة ضوئياً والصور الواضحة.';

  @override
  String get profilePicture => 'الصورة الشخصية';

  @override
  String get profileDescription => 'يرجى تحميل صورة واضحة لك بخلفية بيضاء، تظهر وجهك بالكامل بدون نظارات شمسية أو سماعات. ستظهر هذه الصورة للركاب.';

  @override
  String get driverIdFront => 'هوية السائق - أمام';

  @override
  String get driverIdBack => 'هوية السائق - خلف';

  @override
  String get idDescription => 'يرجى تحميل صورة واضحة لهويتك من الأمام والخلف.';

  @override
  String get licenseFront => 'رخصة القيادة - أمام';

  @override
  String get licenseBack => 'رخصة القيادة - خلف';

  @override
  String get licenseDescription => 'يرجى تحميل صورة واضحة لرخصة قيادتك من الأمام والخلف.';

  @override
  String get vehicleBackPhoto => 'صورة خلفية للمركبة';

  @override
  String get workLocationTitle => 'موقع العمل وأوقات التوفر';

  @override
  String get city => 'المدينة';

  @override
  String get workArea => 'منطقة العمل';

  @override
  String get startLocation => 'تحديد موقع الانطلاق';

  @override
  String get selectOnMap => 'اختيار من الخريطة';

  @override
  String get workingHours => 'ساعات العمل';

  @override
  String get startTime => 'وقت البداية';

  @override
  String get endTime => 'وقت النهاية';

  @override
  String get registrationComplete => 'تم إكمال التسجيل';

  @override
  String get accountUnderReview => 'حسابك قيد المراجعة حالياً.';

  @override
  String get finish => 'إنهاء';

  @override
  String get damascus => 'دمشق';

  @override
  String get rifDamascus => 'ريف دمشق';

  @override
  String get barzeh => 'برزة';

  @override
  String get mazzeh => 'المزة';

  @override
  String get kafr_sousa => 'كفرسوسة';

  @override
  String get abu_rummaneh => 'أبو رمانة';

  @override
  String get midane => 'الميدان';

  @override
  String get rukn_al_din => 'ركن الدين';

  @override
  String get ash_al_warwar => 'عش الورور';

  @override
  String get qadam => 'القدم';

  @override
  String get al_tal => 'التل';

  @override
  String get manin => 'منين';

  @override
  String get saydnaya => 'صيدنايا';

  @override
  String get maarraba => 'معربا';

  @override
  String get qudsaya => 'قدسيا';

  @override
  String get jaramana => 'جرمانا';

  @override
  String get sahnaya => 'صحنايا';

  @override
  String get daraya => 'داريا';

  @override
  String get translate => 'ترجمة';

  @override
  String get detailedAddress => 'العنوان التفصيلي';

  @override
  String get addressHint => 'اسم الشارع، البناء، نقطة مميزة...';

  @override
  String get almostThere => 'اقتربنا من الانتهاء!';

  @override
  String get reviewMessage => 'نقوم حالياً بمراجعة طلبك وسنقوم بإشعارك خلال 3 أيام. لمتابعة التحديثات والخطوات التالية، يرجى التحقق من التطبيق.';

  @override
  String get openApp => 'فتح التطبيق';

  @override
  String get home => 'الرئيسية';

  @override
  String get trips => 'الرحلات';

  @override
  String get scheduledRidesTitle => 'الرحلات المجدولة';

  @override
  String get scheduledRidesEmpty => 'لا توجد رحلات مجدولة قريبة';

  @override
  String get scheduledRidesEmptyHint => 'ستظهر هنا الرحلات المجدولة في منطقتك قبل موعدها';

  @override
  String get scheduledRideBadge => 'مجدولة';

  @override
  String scheduledRideStartsIn(String time) {
    return 'تبدأ خلال $time';
  }

  @override
  String get scheduledRideDriverHint => 'ستصلك إشعار قبول تلقائي قبل 15 دقيقة من الموعد — ابقَ متصلاً';

  @override
  String get scheduledRideHide => 'غير مهتم';

  @override
  String get scheduledRideHideConfirmTitle => 'إخفاء هاي الرحلة؟';

  @override
  String get scheduledRideHideConfirmBody => 'هاي الرحلة لسا مو مسندة إلك، فما فيك تلغيها — هاد الخيار بس بيشيلها من قائمتك وما رح توصلك إشعار قبول فيها. سائقين تانيين قريبين لسا فيهم ياخدوها.';

  @override
  String get scheduledRideHidden => 'تم إخفاؤها من قائمتك';

  @override
  String incomingScheduledPickup(String time) {
    return 'موعد الالتقاط: $time';
  }

  @override
  String get earnings => 'الأرباح';

  @override
  String get account => 'الحساب';

  @override
  String get tripsToday => 'رحلات اليوم';

  @override
  String get earningsLabel => 'الأرباح';

  @override
  String get rating => 'التقييم';

  @override
  String get goOnline => 'بدء العمل';

  @override
  String get goOffline => 'إيقاف العمل';

  @override
  String get newRideRequest => 'طلب رحلة جديد';

  @override
  String get pickup => 'موقع الانطلاق';

  @override
  String get dropoff => 'الوجهة';

  @override
  String get fare => 'الأجرة';

  @override
  String get accountSettings => 'إعدادات الحساب';

  @override
  String get support => 'الدعم والمساعدة';

  @override
  String get reportIssue => 'الإبلاغ عن مشكلة';

  @override
  String get complaintTypeTitle => 'نوع المشكلة';

  @override
  String get complaintDescTitle => 'وصف المشكلة';

  @override
  String get complaintDescHint => 'اشرح مشكلتك بالتفصيل...';

  @override
  String get complaintSubmit => 'إرسال الشكوى';

  @override
  String get complaintSuccessTitle => 'تم إرسال شكواك بنجاح';

  @override
  String get complaintSuccessBody => 'سنرد عليك خلال 24 ساعة';

  @override
  String get complaintOk => 'حسناً';

  @override
  String get complaintError => 'حدث خطأ أثناء إرسال الطلب';

  @override
  String get complaintTypePassenger => 'مشكلة مع راكب';

  @override
  String get complaintTypeTechnical => 'مشكلة تقنية';

  @override
  String get complaintTypeBilling => 'مشكلة مالية';

  @override
  String get complaintTypeSafety => 'مشكلة سلامة';

  @override
  String get whatsappUs => 'واتساب';

  @override
  String get whatsappUsDesc => 'تواصل معنا عبر واتساب';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get driverAccount => 'حساب السائق';

  @override
  String get appVersion => 'إصدار التطبيق';

  @override
  String get reject => 'رفض';

  @override
  String get accept => 'قبول';

  @override
  String get rideAccepted => 'تم قبول الرحلة';

  @override
  String get vehicleInfo => 'معلومات السيارة';

  @override
  String get carType => 'نوع السيارة';

  @override
  String get plateNumber => 'رقم اللوحة';

  @override
  String get color => 'اللون';

  @override
  String get manufactureYear => 'سنة الصنع';

  @override
  String get vehicleStatus => 'حالة السيارة';

  @override
  String get editVehicle => 'تعديل المعلومات';

  @override
  String get vehicleUpdated => 'تم تحديث المركبة!';

  @override
  String get yearInvalid => 'أدخل سنة صحيحة';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get accountUpdated => 'تم تحديث الحساب!';

  @override
  String get all => 'الكل';

  @override
  String get completed => 'مكتملة';

  @override
  String get cancelled => 'ملغاة';

  @override
  String get noTrips => 'لا توجد رحلات';

  @override
  String get today => 'اليوم';

  @override
  String get thisWeek => 'هذا الأسبوع';

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String get requiredField => 'هذا الحقل مطلوب';

  @override
  String get saveChanges => 'حفظ التغييرات';

  @override
  String get driverPerformance => 'أداء السائق';

  @override
  String get acceptanceRate => 'معدل القبول';

  @override
  String get cancellationRate => 'معدل الإلغاء';

  @override
  String get verifiedDriver => 'سائق موثق';

  @override
  String get pending => 'قيد المراجعة';

  @override
  String get daily => 'يومي';

  @override
  String get weekly => 'اسبوعي';

  @override
  String get totalEarnings => 'إجمالي الأرباح';

  @override
  String get csvGeneratedOn => 'تاريخ الإنشاء';

  @override
  String get csvSummary => 'الملخص';

  @override
  String get csvRecentRides => 'الرحلات الأخيرة';

  @override
  String get csvRideId => 'رقم الرحلة';

  @override
  String get csvAmount => 'المبلغ';

  @override
  String get csvDate => 'التاريخ';

  @override
  String get recentTransactions => 'آخر العمليات';

  @override
  String get exportStatement => 'تصدير كشف الأرباح';

  @override
  String get earningsBreakdown => 'التفصيل';

  @override
  String get noData => 'لا توجد بيانات';

  @override
  String get week => 'أسبوع';

  @override
  String get months => 'اشهر';

  @override
  String get jan => 'يناير';

  @override
  String get feb => 'فبراير';

  @override
  String get mar => 'مارس';

  @override
  String get apr => 'أبريل';

  @override
  String get may => 'مايو';

  @override
  String get jun => 'يونيو';

  @override
  String get jul => 'يوليو';

  @override
  String get aug => 'أغسطس';

  @override
  String get sep => 'سبتمبر';

  @override
  String get oct => 'أكتوبر';

  @override
  String get nov => 'نوفمبر';

  @override
  String get dec => 'ديسمبر';

  @override
  String get save => 'حفظ';

  @override
  String get modelLabel => 'الموديل';

  @override
  String get yearLabel => 'السنة';

  @override
  String get plateNewFormatHint => 'مثال: 21-61293 (رقمان ثم 5 أرقام)';

  @override
  String get plateInvalid => 'رقم اللوحة غير صحيح: رقمان ثم 5 أرقام (مثال 21-61293)';

  @override
  String get plateLabel => 'رقم اللوحة';

  @override
  String get colorLabel => 'اللون';

  @override
  String get vehicleImageLabel => 'السيارة';

  @override
  String get licenseImageLabel => 'الرخصة';

  @override
  String get verified => 'تم التحقق';

  @override
  String get noVehicleFound => 'noVehicleFound';

  @override
  String get supportDesc => 'نحن هنا لمساعدتك في أي وقت وأي مكان.';

  @override
  String get chatWithUs => 'الدردشة معنا';

  @override
  String get chatWithUsDesc => 'ابدأ دردشة مباشرة مع فريق الدعم لدينا.';

  @override
  String get callUs => 'اتصل بنا';

  @override
  String get callUsDesc => 'تحدث مباشرة مع فريق الدعم';

  @override
  String get emailUs => 'أرسل لنا بريدًا';

  @override
  String get emailUsDesc => 'أرسل أسئلتك عبر البريد الإلكتروني';

  @override
  String get faq => 'الأسئلة الشائعة';

  @override
  String get faqDesc => 'الأسئلة الأكثر شيوعًا';

  @override
  String get supportFooter => 'سلامتك ورضاك هي أولويتنا القصوى.';

  @override
  String get driverFaq => 'الأسئلة المتكررة للسائق';

  @override
  String get driverFaqTitle => 'الأسئلة المتكررة للسائقين';

  @override
  String get driverFaqSubtitle => 'اعثر على إجابات للمشاكل الشائعة التي يواجهها السائقون';

  @override
  String get driverFaqVehicleUpdateQ => 'كيف يمكنني تحديث سيارتي أو رفع صورة جديدة لها؟';

  @override
  String get driverFaqVehicleUpdateA => 'اذهب إلى ملف سيارتك واضغط على \'تعديل السيارة\'. يمكنك رفع صورة جديدة أو تعديل تفاصيل السيارة.';

  @override
  String get driverFaqScheduleQ => 'كيف يمكنني إدارة جدولي ومواعيد الرحلات المتاحة؟';

  @override
  String get driverFaqScheduleA => 'استخدم قسم الجدول في تطبيق السائق لتحديد ساعات عملك والفترات المتاحة للرحلات.';

  @override
  String get driverFaqPaymentQ => 'متى وكيف سأستلم المدفوعات؟';

  @override
  String get driverFaqPaymentA => 'تتم معالجة المدفوعات أسبوعياً ويتم تحويلها مباشرة إلى حسابك البنكي المسجل.';

  @override
  String get driverFaqSafetyQ => 'ماذا أفعل إذا واجهت مشكلة تتعلق بالسلامة مع الراكب؟';

  @override
  String get driverFaqSafetyA => 'اتصل فوراً بدعم السائقين باستخدام قسم \'الدعم\' في التطبيق.';

  @override
  String get driverFaqSupportQ => 'كيف يمكنني التواصل مع الدعم إذا واجهت مشكلة؟';

  @override
  String get driverFaqSupportA => 'استخدم قسم الدعم والمساعدة للاتصال أو إرسال شكوى، أو تواصل عبر واتساب والبريد.';

  @override
  String get driverFaqTripCancelQ => 'ماذا يحدث إذا تم إلغاء رحلة؟';

  @override
  String get driverFaqTripCancelA => 'إذا تم إلغاء الرحلة، ستتلقى إشعاراً فورياً. الأرباح الخاصة بالرحلات المكتملة تبقى دون تغيير.';

  @override
  String get birthDateHint => 'يوم/شهر/سنة (مثال 15/03/1985)';

  @override
  String get birthDateInvalid => 'تاريخ الميلاد غير صحيح';

  @override
  String get ageError => 'يجب أن يكون عمرك 18 سنة على الأقل.';

  @override
  String get nameError => 'يجب أن يكون الاسم 3 أحرف على الأقل.';

  @override
  String get idError => 'يجب أن يكون رقم الهوية 6 أرقام على الأقل.';

  @override
  String get lastNameHint => 'ادخل اسم العائلة';

  @override
  String get enterEngineCapacity => 'أدخل سعة المحرك';

  @override
  String get engineCapacity => 'سعة المحرك (cc)';

  @override
  String get enterMotorPlate => 'أدخل رقم لوحة الدراجة';

  @override
  String get enterOtherModel => 'اكتب نوع الموديل';

  @override
  String get motorcycleBrand => 'ماركة الدراجة';

  @override
  String get motorcycleEngineSize => 'سعة محرك الدراجة (cc)';

  @override
  String get motorcycleModel => 'موديل الدراجة';

  @override
  String get motorcyclePlateNumber => 'رقم لوحة الدراجة';

  @override
  String get specialServices => 'خدمات خاصة';

  @override
  String get waterTanker => 'صهريج ماء';

  @override
  String get movingTruck => 'سيارة نقل عفش';

  @override
  String get carWash => 'سيارة غسيل سيارات';

  @override
  String get tankerCapacity => 'سعة الصهريج (لتر)';

  @override
  String get enterTankerCapacity => 'أدخل سعة الصهريج';

  @override
  String get cargoVolume => 'حجم الحمولة (م³)';

  @override
  String get enterCargoVolume => 'أدخل حجم الحمولة';

  @override
  String get carWashHasPressureWasher => 'هل تحتوي على غسالة ضغط؟';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get saved => 'تم الحفظ';

  @override
  String get preferencesLoadFailed => 'تعذّر تحميل التفضيلات';

  @override
  String get onlineStatus => 'متصل';

  @override
  String get offlineStatus => 'غير متصل';

  @override
  String todayEarningsBar(String amount) {
    return 'اليوم: $amount';
  }

  @override
  String rideEtaToPickup(int minutes) {
    return 'الوصول لنقطة الالتقاط خلال $minutes د';
  }

  @override
  String rideEtaToDropoff(int minutes) {
    return 'الوصول للوجهة خلال $minutes د';
  }

  @override
  String get rideTripDetails => 'تفاصيل المشوار';

  @override
  String get rideTripDetailsHint => 'التقِ بالراكب في موقع الالتقاط';

  @override
  String get safetyRecordAudio => 'سجّل الصوت لمزيد من السلامة';

  @override
  String get safetyRecordStart => 'ابدأ';

  @override
  String get safetyRecording => 'جاري التسجيل...';

  @override
  String incomingRideEtaHeadline(int minutes) {
    return 'الوصول خلال $minutes د';
  }

  @override
  String get minutesShort => 'د';

  @override
  String get hoursShort => 'س';

  @override
  String rideNumber(int id) {
    return 'رحلة #$id';
  }

  @override
  String get sendMessage => 'إرسال رسالة';

  @override
  String get call => 'اتصال';

  @override
  String get cash => 'نقداً';

  @override
  String get shamCash => 'شام كاش';

  @override
  String get shamCashReferenceHint => 'رقم مرجع التحويل';

  @override
  String get transferToPhone => 'تحويل إلى: 0900000000';

  @override
  String get bankTransfer => 'تحويل بنكي';

  @override
  String get bankName => 'بنك سوريا والمهجر';

  @override
  String get iban => 'IBAN';

  @override
  String get commissionRate => 'نسبة العمولة';

  @override
  String get commissionShort => 'عمولة';

  @override
  String get amount => 'المبلغ';

  @override
  String get payment => 'الدفع';

  @override
  String get due => 'الاستحقاق';

  @override
  String get perRide => 'لكل رحلة';

  @override
  String get monthlyFeeTitle => 'رسوم شهرية';

  @override
  String get fixedAmountPerMonth => 'مبلغ ثابت شهرياً';

  @override
  String get changePlanAnytime => 'يمكنك تغيير الخطة في أي وقت من الإعدادات';

  @override
  String get month => 'شهر';

  @override
  String get ofEachRideFare => 'من قيمة كل رحلة';

  @override
  String get transferTo => 'تحويل إلى';

  @override
  String get ref => 'مرجع';

  @override
  String get plan => 'الخطة';

  @override
  String get rideHeadToPickup => 'توجّه إلى نقطة الالتقاط';

  @override
  String get rideWaitingPassenger => 'بانتظار الراكب';

  @override
  String get ridePassengerOnBoard => 'الراكب على متن السيارة';

  @override
  String get rideInProgress => 'في الطريق إلى الوجهة';

  @override
  String get rideBtnArrived => 'وصلت';

  @override
  String get rideBtnPassengerOnBoard => 'صعد الراكب';

  @override
  String get rideBtnStartTrip => 'ابدأ الرحلة';

  @override
  String get rideBtnCompleteTrip => 'إنهاء الرحلة';

  @override
  String get rideMarkerPickup => 'نقطة الالتقاط';

  @override
  String get rideMarkerDropoff => 'الوجهة';

  @override
  String get rideMarkerYou => 'أنت';

  @override
  String get ridePickupLabel => 'نقطة الالتقاط';

  @override
  String get rideDropoffLabel => 'الوجهة';

  @override
  String get rideCompletedTitle => 'تمت الرحلة بنجاح!';

  @override
  String get rideDone => 'تم';

  @override
  String get rideCancelTitle => 'إلغاء الرحلة؟';

  @override
  String get rideCancelRide => 'إلغاء الرحلة';

  @override
  String get ridePassengerLabel => 'الراكب';

  @override
  String get ridePaymentMethod => 'طريقة الدفع';

  @override
  String get rideCancelledByPassenger => 'الراكب ألغى الرحلة';

  @override
  String get rideNavigatingToDropoff => 'جاري التوجه إلى الوجهة';

  @override
  String get rideNoPassengerPhone => 'رقم الراكب غير متوفر';

  @override
  String get rideCallFailed => 'تعذّر إجراء المكالمة';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsEmpty => 'لا يوجد إشعارات';

  @override
  String get markAllRead => 'تعليم الكل كمقروء';

  @override
  String get rideMessageFailed => 'تعذّر فتح تطبيق الرسائل';

  @override
  String get rideOpenInMaps => 'فتح في خرائط Google';

  @override
  String get km => 'كم';

  @override
  String get incomingRideTitle => 'طلب رحلة جديد!';

  @override
  String incomingRideSec(int seconds) {
    return '$seconds ث';
  }

  @override
  String get incomingRideFare => 'الأجرة';

  @override
  String get incomingRideDistance => 'المسافة';

  @override
  String get incomingRideEta => 'الوقت';

  @override
  String get incomingRideDecline => 'رفض';

  @override
  String get incomingRideAccept => 'قبول الرحلة';

  @override
  String get comingSoon => 'قريباً!';

  @override
  String get rateYourPassenger => 'قيّم الراكب';

  @override
  String get howWasPassenger => 'كيف كان الراكب؟';

  @override
  String get ratingSubmitted => 'شكراً لتقييمك!';

  @override
  String get ratingFailed => 'تعذّر إرسال التقييم';

  @override
  String get chatEmpty => 'لا رسائل بعد. ابدأ المحادثة!';

  @override
  String get chatTypeMessage => 'اكتب رسالة…';

  @override
  String get monthly => 'شهري';

  @override
  String get walletTitle => 'محفظة الأرباح';

  @override
  String get walletAvailable => 'الرصيد المتاح';

  @override
  String get walletWithdrawAmount => 'مبلغ السحب';

  @override
  String get walletRequestPayout => 'طلب سحب الأرباح';

  @override
  String get walletPayoutHistory => 'سجل السحوبات';

  @override
  String get walletNoPayouts => 'لا توجد سحوبات بعد';

  @override
  String get payoutStatusPending => 'قيد الانتظار';

  @override
  String get payoutStatusPaid => 'مدفوع';

  @override
  String get payoutStatusRejected => 'مرفوض';

  @override
  String get walletInvalidAmount => 'أدخل مبلغاً صحيحاً';

  @override
  String get walletInsufficient => 'المبلغ أكبر من الرصيد';

  @override
  String get walletPayoutRequested => 'تم طلب السحب';

  @override
  String get workZonesTitle => 'مناطق العمل والدوام';

  @override
  String get workZonesOnShift => 'أنت ضمن ساعات العمل';

  @override
  String get workZonesOffShift => 'خارج ساعات العمل';

  @override
  String get workZonesScheduleHint => 'يمكنك الاتصال فقط خلال ساعات الدوام المحددة';

  @override
  String get workZoneAdd => 'إضافة منطقة عمل';

  @override
  String get workZonePrimary => 'أساسية';

  @override
  String get workZonesEmpty => 'لا توجد مناطق عمل. أضف منطقة لتحديد الدوام.';

  @override
  String get workZonesDisabledBanner => 'ساعات العمل معطّلة مؤقتاً — يمكنك البدء في أي وقت.';

  @override
  String get workZoneDeleteTitle => 'حذف منطقة العمل؟';

  @override
  String get workZoneDeleteBody => 'لن تصلك عروض رحلات من هاي المنطقة بعد الحذف.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get delete => 'حذف';

  @override
  String get workZonesOffShiftOnline => 'خارج ساعات الدوام. حدّث الجدول من مناطق العمل.';

  @override
  String get language => 'اللغة';

  @override
  String get gpsPermissionRequired => 'يجب السماح بالموقع للذهاب أونلاين';

  @override
  String get locationRequiredForOnline => 'فعّل خدمات الموقع للذهاب أونلاين';

  @override
  String get outsideWorkZoneOnline => 'يجب أن تكون في منطقة عملك للذهاب أونلاين';

  @override
  String get voiceNavOn => 'التنقل الصوتي مفعّل';

  @override
  String get voiceNavOff => 'التنقل الصوتي متوقف';

  @override
  String get voiceNavToggle => 'تنقل صوتي';

  @override
  String get rideTakenByAnother => 'أُخذت هذه الرحلة من سائق آخر';

  @override
  String get payoutAccountTitle => 'حساب القبض (شام كاش)';

  @override
  String get payoutAccountMissing => 'أضف حساب شام كاش لتستلم أرباحك';

  @override
  String get payoutAccountAdd => 'إضافة الحساب';

  @override
  String get payoutAccountEdit => 'تعديل';

  @override
  String get payoutAccountField => 'رقم أو معرّف حساب شام كاش';

  @override
  String get payoutAccountNameField => 'اسم صاحب الحساب (اختياري)';

  @override
  String get payoutAccountSave => 'حفظ';

  @override
  String get payoutAccountSaved => 'تم حفظ حساب القبض';

  @override
  String get payoutAccountInvalid => 'أدخل رقم أو معرّف حساب صحيح (6 أحرف أو أكثر، بدون مسافات)';

  @override
  String get payoutAccountHint => 'تأكد من صحة الحساب، فسيُحوَّل إليه المبلغ';

  @override
  String get payoutMinAmount => 'الحد الأدنى للسحب';

  @override
  String get payoutBelowMin => 'المبلغ أقل من الحد الأدنى للسحب';

  @override
  String get payoutSentTo => 'إلى الحساب';

  @override
  String get payoutReferenceLabel => 'رقم العملية';

  @override
  String get payoutReasonLabel => 'السبب';

  @override
  String get payoutMethodTitle => 'طريقة القبض';

  @override
  String get payoutMethodShamCash => 'شام كاش';

  @override
  String get payoutMethodCash => 'نقداً';

  @override
  String get payoutMethodCashNote => 'سيتواصل معك فريق نوفا رايد لتسليمك المبلغ نقداً';

  @override
  String get payoutReserveNote => 'يبقى في محفظتك دائماً مبلغ احتياطي لا يُسحب';

  @override
  String get payoutMaxWithdraw => 'أقصى مبلغ يمكن سحبه';

  @override
  String get payoutKeepReserve => 'لا يمكن سحب كامل الرصيد، يجب أن يبقى مبلغ احتياطي';

  @override
  String get rideOfferExpired => 'انتهت مهلة عرض الرحلة';

  @override
  String get sosButton => 'طوارئ SOS';

  @override
  String get sosConfirm => 'إبلاغ الدعم ومشاركة موقعك؟';

  @override
  String get sosFailed => 'تعذّر إرسال تنبيه الطوارئ. اتصل بالطوارئ مباشرة.';

  @override
  String get sosActivated => 'تم إرسال SOS — تم إبلاغ الدعم';

  @override
  String get driverIncentivesTitle => 'المكافآت والحوافز';

  @override
  String get driverIncentivesEmpty => 'لا يوجد مكافآت';

  @override
  String get driverIncentivesBonus => 'مكافأة المنطقة';

  @override
  String get driverIncentivesActiveCount => 'مكافآت نشطة';

  @override
  String get multiStopLabel => 'محطة';

  @override
  String get multiStopNext => 'المحطة التالية';

  @override
  String get multiStopReached => 'وصلت للمحطة — الانتقال للتالية';

  @override
  String get accessibilityRide => 'رحلة إمكانية وصول — عناية إضافية عند الالتقاط';

  @override
  String get camera => 'الكاميرا';

  @override
  String get gallery => 'المعرض';

  @override
  String get remove => 'حذف';

  @override
  String get readyToUpload => 'جاهزة للرفع';

  @override
  String get uploadFailedTryAgain => 'فشل الرفع. حاول مرة أخرى.';

  @override
  String get documentsSelected => 'الوثائق المحددة';

  @override
  String get uploading => 'جاري الرفع...';

  @override
  String get resubmitDocumentsTitle => 'إعادة رفع الوثائق';

  @override
  String get resubmitDocumentsSubtitle => 'يرجى إعادة رفع الوثائق المرفوضة فقط. باقي طلبك يبقى قيد المراجعة.';

  @override
  String get documentsSentReview => 'تم إرسال الوثائق. سيتم مراجعتها قريباً.';

  @override
  String get awaitingApproval => 'في انتظار الموافقة';

  @override
  String get documentsNeedResubmit => 'وثائق تحتاج إعادة رفع';

  @override
  String get resubmitPendingMessage => 'تم رفض بعض الوثائق. يرجى إعادة رفعها فقط.\nطلبك يبقى قيد المراجعة.';

  @override
  String get pendingReviewMessage => 'حسابك قيد المراجعة من قبل فريقنا.\nسيتم إشعارك فور الموافقة وتفعيل التطبيق.';

  @override
  String get reuploadDocuments => 'إعادة رفع الوثائق';

  @override
  String get autoChecking => 'يتم التحقق تلقائياً كل 30 ثانية';

  @override
  String get checkStatusNow => 'فحص الحالة الآن';

  @override
  String get checking => 'جاري الفحص...';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get applicationRejected => 'تم رفض طلبك';

  @override
  String get rejectedLogoutMessage => 'نأسف، تم رفض طلبك.\nسيتم تسجيل خروجك تلقائياً.';

  @override
  String get loggingOut => 'جاري تسجيل الخروج...';

  @override
  String get resubmitBadge => 'بانتظار إعادة الرفع';

  @override
  String get notSet => 'غير محدد';

  @override
  String get driverLabel => 'سائق';

  @override
  String get statusOnline => 'متصل';

  @override
  String get statusOffline => 'غير متصل';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get referrals => 'الإحالات';

  @override
  String get preferencesTitle => 'تفضيلات السائق';

  @override
  String get destinationFilterTitle => 'فلتر الوجهة';

  @override
  String get destinationFilterDesc => 'اقبل رحلاتاً باتجاه وجهتك فقط';

  @override
  String get enableFilter => 'تفعيل الفلتر';

  @override
  String get destinationLabel => 'الوجهة';

  @override
  String acceptRadiusKm(String km) {
    return 'نطاق القبول (كم): $km';
  }

  @override
  String get saveFilter => 'حفظ الفلتر';

  @override
  String get autoAcceptTitle => 'قبول تلقائي';

  @override
  String get autoAcceptDesc => 'اقبل الرحلات تلقائياً حسب شروطك';

  @override
  String get enableAutoAccept => 'تفعيل القبول التلقائي';

  @override
  String maxPickupKmLabel(String km) {
    return 'أقصى مسافة للالتقاط (كم): $km';
  }

  @override
  String minFareLabel(String amount) {
    return 'أقل أجرة: $amount';
  }

  @override
  String get saveAutoAccept => 'حفظ القبول التلقائي';

  @override
  String get paymentNote => 'ملاحظة';

  @override
  String get referralsTitle => 'الإحالات';

  @override
  String get yourReferralCode => 'رمز الإحالة الخاص بك';

  @override
  String get copied => 'تم النسخ';

  @override
  String referralsCount(int count) {
    return 'الإحالات: $count';
  }

  @override
  String earnedAmount(String amount) {
    return 'المكتسب: $amount';
  }

  @override
  String get tripStatusScheduled => 'مجدولة';

  @override
  String get tripStatusSearching => 'بحث';

  @override
  String get tripStatusAssigned => 'مُعيَّنة';

  @override
  String get tripStatusArrived => 'وصلت';

  @override
  String get tripStatusOnboard => 'صعد الراكب';

  @override
  String get tripStatusStarted => 'جارية';

  @override
  String get tripStatusCompleted => 'مكتملة';

  @override
  String get tripStatusCancelled => 'ملغاة';

  @override
  String incomingReachPickup(int minutes) {
    return 'الوصول للالتقاط خلال $minutes د';
  }

  @override
  String get incomingOfferSubtitle => 'رحلة جديدة في منطقتك';

  @override
  String get activeRideMeetPassenger => 'التقِ بالراكب في موقع الالتقاط';

  @override
  String activeRideMeetPassengerEta(int minutes) {
    return 'الالتقاء بالراكب خلال $minutes د';
  }

  @override
  String activeRideArriveDropoffEta(int minutes) {
    return 'الوصول للوجهة خلال $minutes د';
  }

  @override
  String passengerTripsCount(int count) {
    return '$count من المشاوير';
  }

  @override
  String get ridePickupPoint => 'نقطة الالتقاء';

  @override
  String get activeRideMoreOptions => 'المزيد';

  @override
  String distanceKmUnit(String km) {
    return '$km كم';
  }

  @override
  String get invalidOtpCode => 'رمز غير صالح';

  @override
  String get actionFailed => 'فشلت العملية';

  @override
  String get otpServerTimeout => 'الخادم تأخر في الرد — حاول مجدداً';

  @override
  String get otpConnectionFailed => 'تعذّر الاتصال بالخادم — تحقق من الإنترنت';

  @override
  String get otpInvalidCodeHint => 'رمز غير صحيح — استخدم آخر SMS واضغط إعادة إرسال إذا لزم';

  @override
  String get otpSmsSendFailed => 'تعذّر إرسال SMS — حاول بعد قليل';

  @override
  String get prepaidBalanceTitle => 'رصيد الشحن';

  @override
  String get prepaidCurrentBalance => 'الرصيد الحالي';

  @override
  String get prepaidTopUp => 'شحن الرصيد';

  @override
  String get prepaidMustTopUp => 'اشحن رصيدك لتتمكن من الاتصال والعمل';

  @override
  String get driverNotApprovedYet => 'حسابك لم تتم الموافقة عليه بعد.';

  @override
  String get driverFinishCurrentRide => 'أنهِ رحلتك الحالية قبل قبول رحلة أخرى.';

  @override
  String get driverVehicleMismatch => 'هذه الرحلة تحتاج نوع مركبة مختلفاً عن مركبتك.';

  @override
  String get shamCashScanQr => 'امسح الرمز من تطبيق شام كاش';

  @override
  String get shamCashAccountCode => 'حساب شام كاش';

  @override
  String get prepaidCommissionNote => 'تُخصم عمولة 10% تلقائياً من رصيدك عند إكمال كل رحلة';

  @override
  String get prepaidChooseMethod => 'اختر طريقة الشحن';

  @override
  String get prepaidBankNote => 'بعد التحويل، أرسل رقم العملية أدناه ليتم تأكيده يدوياً';

  @override
  String get prepaidCashNote => 'راجع المكتب لدفع المبلغ نقداً، ثم أرسل الطلب أدناه ليتم تأكيده';

  @override
  String get prepaidSubmitRequest => 'إرسال طلب الشحن';

  @override
  String get prepaidRequestSubmitted => 'تم إرسال الطلب — سيتم مراجعته قريباً';

  @override
  String get prepaidRequestFailed => 'تعذّر إرسال الطلب';

  @override
  String get prepaidRecentRequests => 'طلبات الشحن الأخيرة';

  @override
  String get prepaidNoRequests => 'لا توجد طلبات شحن بعد';

  @override
  String get prepaidStatusPending => 'قيد المراجعة';

  @override
  String get prepaidStatusApproved => 'تم القبول';

  @override
  String get prepaidStatusRejected => 'مرفوض';

  @override
  String get prepaidCopied => 'تم النسخ';

  @override
  String get prepaidOfficeAddress => 'عنوان المكتب';

  @override
  String get prepaidCopyReference => 'نسخ رقم المرجع';

  @override
  String get prepaidShamCashNote => 'حوّل المبلغ عبر شام كاش ثم أدخل المبلغ وارفع صورة إشعار التحويل ليعتمدها فريقنا ويُضاف الرصيد';

  @override
  String get prepaidAmountTransferred => 'المبلغ الذي حوّلته';

  @override
  String get prepaidReceiptTitle => 'صورة إشعار التحويل';

  @override
  String get prepaidReceiptHint => 'لقطة شاشة لإشعار شام كاش يظهر فيها المبلغ ورقم العملية';

  @override
  String get prepaidPickReceipt => 'اختر صورة الإشعار';

  @override
  String get prepaidChangeReceipt => 'تغيير الصورة';

  @override
  String get prepaidReceiptRequired => 'ارفع صورة إشعار التحويل أولاً';

  @override
  String get prepaidReceiptDuplicate => 'هذه الصورة استُخدمت سابقاً في طلب شحن آخر';

  @override
  String get amountToCollect => 'المبلغ المطلوب تحصيله';

  @override
  String debtIncludedNote(String amount) {
    return 'يشمل $amount رسم إلغاء سابقاً على الراكب';
  }

  @override
  String get incomingSecondsUnit => 'ثانية';

  @override
  String earningsPeriodTotal(String total) {
    return 'المجموع $total';
  }
}

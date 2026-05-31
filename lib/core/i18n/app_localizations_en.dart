// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Wust Software';

  @override
  String get loginTitle => 'Sign in to your workshop';

  @override
  String get loginEmail => 'Email';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginButton => 'Sign in';

  @override
  String get loginNoAccount => 'No account? Register your workshop';

  @override
  String get registerTitle => 'Register new workshop';

  @override
  String get registerWorkshopName => 'Workshop name';

  @override
  String get registerCountry => 'Country';

  @override
  String get registerCurrency => 'Currency (e.g. USD, EUR)';

  @override
  String get registerTimezone => 'Timezone';

  @override
  String get registerPasswordConfirm => 'Confirm password';

  @override
  String get registerButton => 'Create workshop';

  @override
  String get homeWelcome => 'Welcome';

  @override
  String homeCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count credits',
      one: '1 credit',
      zero: 'No credits',
    );
    return '$_temp0';
  }

  @override
  String get homeRecentOrders => 'Recent service orders';

  @override
  String get homeNoOrders => 'No orders created yet';

  @override
  String get homeNewOs => 'New OS';

  @override
  String get homeUpgradeBanner =>
      'Your workshop is growing! Check out WSoft Web — complete management with finances, inventory, and more.';

  @override
  String get homeUpgradeButton => 'Learn about WSoft';

  @override
  String get osWizardStep1Title => 'Client & Vehicle';

  @override
  String get osWizardStep2Title => 'Damage Photos';

  @override
  String get osWizardStep3Title => 'Parts & Services';

  @override
  String get osWizardStep4Title => 'Summary';

  @override
  String get osWizardNext => 'Next';

  @override
  String get osWizardBack => 'Back';

  @override
  String get osClientSearch => 'Search client by name or document';

  @override
  String get osClientNew => 'New client';

  @override
  String get osVehicleNew => 'New vehicle';

  @override
  String get osVehiclePlate => 'Plate';

  @override
  String get osVehicleBrand => 'Brand';

  @override
  String get osVehicleModel => 'Model';

  @override
  String get osVehicleYear => 'Year';

  @override
  String get osVehicleColor => 'Color';

  @override
  String get osPhotosAdd => 'Add photo';

  @override
  String get osPhotosEmpty => 'No photos added';

  @override
  String get osPartsSearch => 'Search part';

  @override
  String get osServicesSearch => 'Search service';

  @override
  String get osPartsLabel => 'Parts';

  @override
  String get osServicesLabel => 'Services';

  @override
  String get osQty => 'Qty';

  @override
  String get osUnitPrice => 'Unit price';

  @override
  String get osTotalParts => 'Parts total';

  @override
  String get osTotalServices => 'Services total';

  @override
  String get osTotalLabel => 'Order total';

  @override
  String get osFinalizeButton => 'Finalize OS';

  @override
  String get osSharePdf => 'Share PDF';

  @override
  String get osSuccess => 'Service order created!';

  @override
  String osNumber(String number) {
    return 'OS $number';
  }

  @override
  String get creditInsufficientTitle => 'Insufficient credits';

  @override
  String get creditInsufficientMessage =>
      'You need credits to create service orders. Purchase more to continue.';

  @override
  String get creditBuyButton => 'Buy credits';

  @override
  String creditBalance(int count) {
    return 'Balance: $count credit(s)';
  }

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get errorUnauthorized => 'Session expired. Please sign in again.';

  @override
  String get errorForbidden => 'Access not authorized.';

  @override
  String get errorNotFound => 'Record not found.';

  @override
  String get errorValidation => 'Check the fields and try again.';

  @override
  String get errorNetwork => 'No internet connection.';

  @override
  String get fieldRequired => 'Required field';

  @override
  String get fieldInvalidEmail => 'Invalid email';

  @override
  String get fieldMinPassword => 'Minimum 8 characters';

  @override
  String get fieldPasswordMismatch => 'Passwords do not match';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get loading => 'Loading...';

  @override
  String get retry => 'Retry';

  @override
  String get logout => 'Sign out';

  @override
  String get osTitle => 'Service Order';

  @override
  String get client => 'Client';

  @override
  String get vehicle => 'Vehicle';

  @override
  String get osCamera => 'Camera';

  @override
  String get osGallery => 'Gallery';

  @override
  String get osAddedLabel => 'Added:';

  @override
  String get osVehicleSectionTitle => '2. Vehicle';

  @override
  String get osVehicleSelect => 'Select vehicle';

  @override
  String get osVehicleEmpty => 'No vehicles registered';

  @override
  String get clientName => 'Name';

  @override
  String get clientSurname => 'Surname';

  @override
  String get clientDocument => 'Document (ID/SSN/etc)';

  @override
  String get clientPhone => 'Phone';

  @override
  String get registerName => 'Your name';

  @override
  String get registerLocation => 'Location';
}

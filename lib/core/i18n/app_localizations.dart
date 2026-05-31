import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'i18n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @appName.
  ///
  /// In pt, this message translates to:
  /// **'Wust Software'**
  String get appName;

  /// No description provided for @loginTitle.
  ///
  /// In pt, this message translates to:
  /// **'Entrar na sua oficina'**
  String get loginTitle;

  /// No description provided for @loginEmail.
  ///
  /// In pt, this message translates to:
  /// **'E-mail'**
  String get loginEmail;

  /// No description provided for @loginPassword.
  ///
  /// In pt, this message translates to:
  /// **'Senha'**
  String get loginPassword;

  /// No description provided for @loginButton.
  ///
  /// In pt, this message translates to:
  /// **'Entrar'**
  String get loginButton;

  /// No description provided for @loginNoAccount.
  ///
  /// In pt, this message translates to:
  /// **'Sem conta? Cadastre sua oficina'**
  String get loginNoAccount;

  /// No description provided for @registerTitle.
  ///
  /// In pt, this message translates to:
  /// **'Cadastrar nova oficina'**
  String get registerTitle;

  /// No description provided for @registerWorkshopName.
  ///
  /// In pt, this message translates to:
  /// **'Nome da oficina'**
  String get registerWorkshopName;

  /// No description provided for @registerCountry.
  ///
  /// In pt, this message translates to:
  /// **'País'**
  String get registerCountry;

  /// No description provided for @registerCurrency.
  ///
  /// In pt, this message translates to:
  /// **'Moeda (ex: BRL, USD)'**
  String get registerCurrency;

  /// No description provided for @registerTimezone.
  ///
  /// In pt, this message translates to:
  /// **'Fuso horário'**
  String get registerTimezone;

  /// No description provided for @registerPasswordConfirm.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar senha'**
  String get registerPasswordConfirm;

  /// No description provided for @registerButton.
  ///
  /// In pt, this message translates to:
  /// **'Criar oficina'**
  String get registerButton;

  /// No description provided for @homeWelcome.
  ///
  /// In pt, this message translates to:
  /// **'Bem-vindo'**
  String get homeWelcome;

  /// No description provided for @homeCredits.
  ///
  /// In pt, this message translates to:
  /// **'{count, plural, =0{Sem créditos} =1{1 crédito} other{{count} créditos}}'**
  String homeCredits(int count);

  /// No description provided for @homeRecentOrders.
  ///
  /// In pt, this message translates to:
  /// **'Últimas ordens de serviço'**
  String get homeRecentOrders;

  /// No description provided for @homeNoOrders.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma OS criada'**
  String get homeNoOrders;

  /// No description provided for @homeNewOs.
  ///
  /// In pt, this message translates to:
  /// **'Nova OS'**
  String get homeNewOs;

  /// No description provided for @homeUpgradeBanner.
  ///
  /// In pt, this message translates to:
  /// **'Sua oficina está crescendo! Conheça o WSoft Web — gestão completa com financeiro, estoque e muito mais.'**
  String get homeUpgradeBanner;

  /// No description provided for @homeUpgradeButton.
  ///
  /// In pt, this message translates to:
  /// **'Conhecer o WSoft'**
  String get homeUpgradeButton;

  /// No description provided for @osWizardStep1Title.
  ///
  /// In pt, this message translates to:
  /// **'Cliente e Veículo'**
  String get osWizardStep1Title;

  /// No description provided for @osWizardStep2Title.
  ///
  /// In pt, this message translates to:
  /// **'Fotos de Avarias'**
  String get osWizardStep2Title;

  /// No description provided for @osWizardStep3Title.
  ///
  /// In pt, this message translates to:
  /// **'Peças e Serviços'**
  String get osWizardStep3Title;

  /// No description provided for @osWizardStep4Title.
  ///
  /// In pt, this message translates to:
  /// **'Resumo'**
  String get osWizardStep4Title;

  /// No description provided for @osWizardNext.
  ///
  /// In pt, this message translates to:
  /// **'Próximo'**
  String get osWizardNext;

  /// No description provided for @osWizardBack.
  ///
  /// In pt, this message translates to:
  /// **'Voltar'**
  String get osWizardBack;

  /// No description provided for @osClientSearch.
  ///
  /// In pt, this message translates to:
  /// **'Buscar cliente por nome ou documento'**
  String get osClientSearch;

  /// No description provided for @osClientNew.
  ///
  /// In pt, this message translates to:
  /// **'Novo cliente'**
  String get osClientNew;

  /// No description provided for @osVehicleNew.
  ///
  /// In pt, this message translates to:
  /// **'Novo veículo'**
  String get osVehicleNew;

  /// No description provided for @osVehiclePlate.
  ///
  /// In pt, this message translates to:
  /// **'Placa'**
  String get osVehiclePlate;

  /// No description provided for @osVehicleBrand.
  ///
  /// In pt, this message translates to:
  /// **'Marca'**
  String get osVehicleBrand;

  /// No description provided for @osVehicleModel.
  ///
  /// In pt, this message translates to:
  /// **'Modelo'**
  String get osVehicleModel;

  /// No description provided for @osVehicleYear.
  ///
  /// In pt, this message translates to:
  /// **'Ano'**
  String get osVehicleYear;

  /// No description provided for @osVehicleColor.
  ///
  /// In pt, this message translates to:
  /// **'Cor'**
  String get osVehicleColor;

  /// No description provided for @osPhotosAdd.
  ///
  /// In pt, this message translates to:
  /// **'Adicionar foto'**
  String get osPhotosAdd;

  /// No description provided for @osPhotosEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhuma foto adicionada'**
  String get osPhotosEmpty;

  /// No description provided for @osPartsSearch.
  ///
  /// In pt, this message translates to:
  /// **'Buscar peça'**
  String get osPartsSearch;

  /// No description provided for @osServicesSearch.
  ///
  /// In pt, this message translates to:
  /// **'Buscar serviço'**
  String get osServicesSearch;

  /// No description provided for @osPartsLabel.
  ///
  /// In pt, this message translates to:
  /// **'Peças'**
  String get osPartsLabel;

  /// No description provided for @osServicesLabel.
  ///
  /// In pt, this message translates to:
  /// **'Serviços'**
  String get osServicesLabel;

  /// No description provided for @osQty.
  ///
  /// In pt, this message translates to:
  /// **'Qtd'**
  String get osQty;

  /// No description provided for @osUnitPrice.
  ///
  /// In pt, this message translates to:
  /// **'Preço unit.'**
  String get osUnitPrice;

  /// No description provided for @osTotalParts.
  ///
  /// In pt, this message translates to:
  /// **'Total peças'**
  String get osTotalParts;

  /// No description provided for @osTotalServices.
  ///
  /// In pt, this message translates to:
  /// **'Total serviços'**
  String get osTotalServices;

  /// No description provided for @osTotalLabel.
  ///
  /// In pt, this message translates to:
  /// **'Total da OS'**
  String get osTotalLabel;

  /// No description provided for @osFinalizeButton.
  ///
  /// In pt, this message translates to:
  /// **'Finalizar OS'**
  String get osFinalizeButton;

  /// No description provided for @osSharePdf.
  ///
  /// In pt, this message translates to:
  /// **'Compartilhar PDF'**
  String get osSharePdf;

  /// No description provided for @osSuccess.
  ///
  /// In pt, this message translates to:
  /// **'OS criada com sucesso!'**
  String get osSuccess;

  /// No description provided for @osNumber.
  ///
  /// In pt, this message translates to:
  /// **'OS {number}'**
  String osNumber(String number);

  /// No description provided for @creditInsufficientTitle.
  ///
  /// In pt, this message translates to:
  /// **'Créditos insuficientes'**
  String get creditInsufficientTitle;

  /// No description provided for @creditInsufficientMessage.
  ///
  /// In pt, this message translates to:
  /// **'Você precisa de créditos para emitir ordens de serviço. Adquira mais para continuar.'**
  String get creditInsufficientMessage;

  /// No description provided for @creditBuyButton.
  ///
  /// In pt, this message translates to:
  /// **'Comprar créditos'**
  String get creditBuyButton;

  /// No description provided for @creditBalance.
  ///
  /// In pt, this message translates to:
  /// **'Saldo: {count} crédito(s)'**
  String creditBalance(int count);

  /// No description provided for @errorGeneric.
  ///
  /// In pt, this message translates to:
  /// **'Algo deu errado. Tente novamente.'**
  String get errorGeneric;

  /// No description provided for @errorUnauthorized.
  ///
  /// In pt, this message translates to:
  /// **'Sessão expirada. Faça login novamente.'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In pt, this message translates to:
  /// **'Acesso não autorizado.'**
  String get errorForbidden;

  /// No description provided for @errorNotFound.
  ///
  /// In pt, this message translates to:
  /// **'Registro não encontrado.'**
  String get errorNotFound;

  /// No description provided for @errorValidation.
  ///
  /// In pt, this message translates to:
  /// **'Verifique os campos e tente novamente.'**
  String get errorValidation;

  /// No description provided for @errorNetwork.
  ///
  /// In pt, this message translates to:
  /// **'Sem conexão com a internet.'**
  String get errorNetwork;

  /// No description provided for @fieldRequired.
  ///
  /// In pt, this message translates to:
  /// **'Campo obrigatório'**
  String get fieldRequired;

  /// No description provided for @fieldInvalidEmail.
  ///
  /// In pt, this message translates to:
  /// **'E-mail inválido'**
  String get fieldInvalidEmail;

  /// No description provided for @fieldMinPassword.
  ///
  /// In pt, this message translates to:
  /// **'Mínimo 8 caracteres'**
  String get fieldMinPassword;

  /// No description provided for @fieldPasswordMismatch.
  ///
  /// In pt, this message translates to:
  /// **'As senhas não coincidem'**
  String get fieldPasswordMismatch;

  /// No description provided for @cancel.
  ///
  /// In pt, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In pt, this message translates to:
  /// **'Confirmar'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In pt, this message translates to:
  /// **'Salvar'**
  String get save;

  /// No description provided for @loading.
  ///
  /// In pt, this message translates to:
  /// **'Carregando...'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In pt, this message translates to:
  /// **'Tentar novamente'**
  String get retry;

  /// No description provided for @logout.
  ///
  /// In pt, this message translates to:
  /// **'Sair'**
  String get logout;

  /// No description provided for @osTitle.
  ///
  /// In pt, this message translates to:
  /// **'Ordem de Serviço'**
  String get osTitle;

  /// No description provided for @client.
  ///
  /// In pt, this message translates to:
  /// **'Cliente'**
  String get client;

  /// No description provided for @vehicle.
  ///
  /// In pt, this message translates to:
  /// **'Veículo'**
  String get vehicle;

  /// No description provided for @osCamera.
  ///
  /// In pt, this message translates to:
  /// **'Câmera'**
  String get osCamera;

  /// No description provided for @osGallery.
  ///
  /// In pt, this message translates to:
  /// **'Galeria'**
  String get osGallery;

  /// No description provided for @osAddedLabel.
  ///
  /// In pt, this message translates to:
  /// **'Adicionados:'**
  String get osAddedLabel;

  /// No description provided for @osVehicleSectionTitle.
  ///
  /// In pt, this message translates to:
  /// **'2. Veículo'**
  String get osVehicleSectionTitle;

  /// No description provided for @osVehicleSelect.
  ///
  /// In pt, this message translates to:
  /// **'Selecionar veículo'**
  String get osVehicleSelect;

  /// No description provided for @osVehicleEmpty.
  ///
  /// In pt, this message translates to:
  /// **'Nenhum veículo cadastrado'**
  String get osVehicleEmpty;

  /// No description provided for @clientName.
  ///
  /// In pt, this message translates to:
  /// **'Nome'**
  String get clientName;

  /// No description provided for @clientSurname.
  ///
  /// In pt, this message translates to:
  /// **'Sobrenome'**
  String get clientSurname;

  /// No description provided for @clientDocument.
  ///
  /// In pt, this message translates to:
  /// **'Documento (CPF/RG/etc)'**
  String get clientDocument;

  /// No description provided for @clientPhone.
  ///
  /// In pt, this message translates to:
  /// **'Telefone'**
  String get clientPhone;

  /// No description provided for @registerName.
  ///
  /// In pt, this message translates to:
  /// **'Seu nome'**
  String get registerName;

  /// No description provided for @registerLocation.
  ///
  /// In pt, this message translates to:
  /// **'Localização'**
  String get registerLocation;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

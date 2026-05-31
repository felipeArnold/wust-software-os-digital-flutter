// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'Wust Software';

  @override
  String get loginTitle => 'Iniciar sesión en su taller';

  @override
  String get loginEmail => 'Correo electrónico';

  @override
  String get loginPassword => 'Contraseña';

  @override
  String get loginButton => 'Iniciar sesión';

  @override
  String get loginNoAccount => '¿No tiene cuenta? Registre su taller';

  @override
  String get registerTitle => 'Registrar nuevo taller';

  @override
  String get registerWorkshopName => 'Nombre del taller';

  @override
  String get registerCountry => 'País';

  @override
  String get registerCurrency => 'Moneda (ej: ARS, MXN)';

  @override
  String get registerTimezone => 'Zona horaria';

  @override
  String get registerPasswordConfirm => 'Confirmar contraseña';

  @override
  String get registerButton => 'Crear taller';

  @override
  String get homeWelcome => 'Bienvenido';

  @override
  String homeCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créditos',
      one: '1 crédito',
      zero: 'Sin créditos',
    );
    return '$_temp0';
  }

  @override
  String get homeRecentOrders => 'Últimas órdenes de servicio';

  @override
  String get homeNoOrders => 'No hay órdenes creadas';

  @override
  String get homeNewOs => 'Nueva OS';

  @override
  String get homeUpgradeBanner =>
      '¡Su taller está creciendo! Conozca WSoft Web — gestión completa con finanzas, inventario y más.';

  @override
  String get homeUpgradeButton => 'Conocer WSoft';

  @override
  String get osWizardStep1Title => 'Cliente y Vehículo';

  @override
  String get osWizardStep2Title => 'Fotos de Daños';

  @override
  String get osWizardStep3Title => 'Piezas y Servicios';

  @override
  String get osWizardStep4Title => 'Resumen';

  @override
  String get osWizardNext => 'Siguiente';

  @override
  String get osWizardBack => 'Atrás';

  @override
  String get osClientSearch => 'Buscar cliente por nombre o documento';

  @override
  String get osClientNew => 'Nuevo cliente';

  @override
  String get osVehicleNew => 'Nuevo vehículo';

  @override
  String get osVehiclePlate => 'Matrícula';

  @override
  String get osVehicleBrand => 'Marca';

  @override
  String get osVehicleModel => 'Modelo';

  @override
  String get osVehicleYear => 'Año';

  @override
  String get osVehicleColor => 'Color';

  @override
  String get osPhotosAdd => 'Agregar foto';

  @override
  String get osPhotosEmpty => 'Sin fotos agregadas';

  @override
  String get osPartsSearch => 'Buscar pieza';

  @override
  String get osServicesSearch => 'Buscar servicio';

  @override
  String get osPartsLabel => 'Piezas';

  @override
  String get osServicesLabel => 'Servicios';

  @override
  String get osQty => 'Cant';

  @override
  String get osUnitPrice => 'Precio unit.';

  @override
  String get osTotalParts => 'Total piezas';

  @override
  String get osTotalServices => 'Total servicios';

  @override
  String get osTotalLabel => 'Total de la OS';

  @override
  String get osFinalizeButton => 'Finalizar OS';

  @override
  String get osSharePdf => 'Compartir PDF';

  @override
  String get osSuccess => '¡OS creada exitosamente!';

  @override
  String osNumber(String number) {
    return 'OS $number';
  }

  @override
  String get creditInsufficientTitle => 'Créditos insuficientes';

  @override
  String get creditInsufficientMessage =>
      'Necesita créditos para emitir órdenes de servicio. Adquiera más para continuar.';

  @override
  String get creditBuyButton => 'Comprar créditos';

  @override
  String creditBalance(int count) {
    return 'Saldo: $count crédito(s)';
  }

  @override
  String get errorGeneric => 'Algo salió mal. Intente nuevamente.';

  @override
  String get errorUnauthorized => 'Sesión expirada. Inicie sesión nuevamente.';

  @override
  String get errorForbidden => 'Acceso no autorizado.';

  @override
  String get errorNotFound => 'Registro no encontrado.';

  @override
  String get errorValidation => 'Verifique los campos e intente nuevamente.';

  @override
  String get errorNetwork => 'Sin conexión a internet.';

  @override
  String get fieldRequired => 'Campo requerido';

  @override
  String get fieldInvalidEmail => 'Correo inválido';

  @override
  String get fieldMinPassword => 'Mínimo 8 caracteres';

  @override
  String get fieldPasswordMismatch => 'Las contraseñas no coinciden';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get save => 'Guardar';

  @override
  String get loading => 'Cargando...';

  @override
  String get retry => 'Reintentar';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get osTitle => 'Orden de Servicio';

  @override
  String get client => 'Cliente';

  @override
  String get vehicle => 'Vehículo';

  @override
  String get osCamera => 'Cámara';

  @override
  String get osGallery => 'Galería';

  @override
  String get osAddedLabel => 'Agregados:';

  @override
  String get osVehicleSectionTitle => '2. Vehículo';

  @override
  String get osVehicleSelect => 'Seleccionar vehículo';

  @override
  String get osVehicleEmpty => 'Ningún vehículo registrado';

  @override
  String get clientName => 'Nombre';

  @override
  String get clientSurname => 'Apellido';

  @override
  String get clientDocument => 'Documento (CPF/RG/etc)';

  @override
  String get clientPhone => 'Teléfono';

  @override
  String get registerName => 'Tu nombre';

  @override
  String get registerLocation => 'Ubicación';
}

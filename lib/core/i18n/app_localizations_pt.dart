// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'Wust Software';

  @override
  String get loginTitle => 'Entrar na sua oficina';

  @override
  String get loginEmail => 'E-mail';

  @override
  String get loginPassword => 'Senha';

  @override
  String get loginButton => 'Entrar';

  @override
  String get loginNoAccount => 'Sem conta? Cadastre sua oficina';

  @override
  String get registerTitle => 'Cadastrar nova oficina';

  @override
  String get registerWorkshopName => 'Nome da oficina';

  @override
  String get registerCountry => 'País';

  @override
  String get registerCurrency => 'Moeda (ex: BRL, USD)';

  @override
  String get registerTimezone => 'Fuso horário';

  @override
  String get registerPasswordConfirm => 'Confirmar senha';

  @override
  String get registerButton => 'Criar oficina';

  @override
  String get homeWelcome => 'Bem-vindo';

  @override
  String homeCredits(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count créditos',
      one: '1 crédito',
      zero: 'Sem créditos',
    );
    return '$_temp0';
  }

  @override
  String get homeRecentOrders => 'Últimas ordens de serviço';

  @override
  String get homeNoOrders => 'Nenhuma OS criada';

  @override
  String get homeNewOs => 'Nova OS';

  @override
  String get homeUpgradeBanner =>
      'Sua oficina está crescendo! Conheça o WSoft Web — gestão completa com financeiro, estoque e muito mais.';

  @override
  String get homeUpgradeButton => 'Conhecer o WSoft';

  @override
  String get osWizardStep1Title => 'Cliente e Veículo';

  @override
  String get osWizardStep2Title => 'Fotos de Avarias';

  @override
  String get osWizardStep3Title => 'Peças e Serviços';

  @override
  String get osWizardStep4Title => 'Resumo';

  @override
  String get osWizardNext => 'Próximo';

  @override
  String get osWizardBack => 'Voltar';

  @override
  String get osClientSearch => 'Buscar cliente por nome ou documento';

  @override
  String get osClientNew => 'Novo cliente';

  @override
  String get osVehicleNew => 'Novo veículo';

  @override
  String get osVehiclePlate => 'Placa';

  @override
  String get osVehicleBrand => 'Marca';

  @override
  String get osVehicleModel => 'Modelo';

  @override
  String get osVehicleYear => 'Ano';

  @override
  String get osVehicleColor => 'Cor';

  @override
  String get osPhotosAdd => 'Adicionar foto';

  @override
  String get osPhotosEmpty => 'Nenhuma foto adicionada';

  @override
  String get osPartsSearch => 'Buscar peça';

  @override
  String get osServicesSearch => 'Buscar serviço';

  @override
  String get osPartsLabel => 'Peças';

  @override
  String get osServicesLabel => 'Serviços';

  @override
  String get osQty => 'Qtd';

  @override
  String get osUnitPrice => 'Preço unit.';

  @override
  String get osTotalParts => 'Total peças';

  @override
  String get osTotalServices => 'Total serviços';

  @override
  String get osTotalLabel => 'Total da OS';

  @override
  String get osFinalizeButton => 'Finalizar OS';

  @override
  String get osSharePdf => 'Compartilhar PDF';

  @override
  String get osSuccess => 'OS criada com sucesso!';

  @override
  String osNumber(String number) {
    return 'OS $number';
  }

  @override
  String get creditInsufficientTitle => 'Créditos insuficientes';

  @override
  String get creditInsufficientMessage =>
      'Você precisa de créditos para emitir ordens de serviço. Adquira mais para continuar.';

  @override
  String get creditBuyButton => 'Comprar créditos';

  @override
  String creditBalance(int count) {
    return 'Saldo: $count crédito(s)';
  }

  @override
  String get errorGeneric => 'Algo deu errado. Tente novamente.';

  @override
  String get errorUnauthorized => 'Sessão expirada. Faça login novamente.';

  @override
  String get errorForbidden => 'Acesso não autorizado.';

  @override
  String get errorNotFound => 'Registro não encontrado.';

  @override
  String get errorValidation => 'Verifique os campos e tente novamente.';

  @override
  String get errorNetwork => 'Sem conexão com a internet.';

  @override
  String get fieldRequired => 'Campo obrigatório';

  @override
  String get fieldInvalidEmail => 'E-mail inválido';

  @override
  String get fieldMinPassword => 'Mínimo 8 caracteres';

  @override
  String get fieldPasswordMismatch => 'As senhas não coincidem';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get save => 'Salvar';

  @override
  String get loading => 'Carregando...';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get logout => 'Sair';

  @override
  String get osTitle => 'Ordem de Serviço';

  @override
  String get client => 'Cliente';

  @override
  String get vehicle => 'Veículo';

  @override
  String get osCamera => 'Câmera';

  @override
  String get osGallery => 'Galeria';

  @override
  String get osAddedLabel => 'Adicionados:';

  @override
  String get osVehicleSectionTitle => '2. Veículo';

  @override
  String get osVehicleSelect => 'Selecionar veículo';

  @override
  String get osVehicleEmpty => 'Nenhum veículo cadastrado';

  @override
  String get clientName => 'Nome';

  @override
  String get clientSurname => 'Sobrenome';

  @override
  String get clientDocument => 'Documento (CPF/RG/etc)';

  @override
  String get clientPhone => 'Telefone';

  @override
  String get registerName => 'Seu nome';

  @override
  String get registerLocation => 'Localização';
}

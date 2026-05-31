abstract final class FakeResponses {
  static const Map<String, dynamic> loginSuccess = {
    'token': 'fake-token-123',
    'user': {'id': 1, 'name': 'Carlos Silva', 'email': 'carlos@wustsoftware.com'},
    'tenant': {
      'id': 1,
      'name': 'Oficina Premium Auto',
      'country': 'BR',
      'currency': 'BRL',
      'timezone': 'America/Sao_Paulo',
      'locale': 'pt_BR',
    },
    'credit_balance': 8,
  };

  static const Map<String, dynamic> clientsList = {
    'data': [
      {
        'id': 1,
        'name': 'Roberto',
        'surname': 'Andrade',
        'document': '123.456.789-00',
        'phone': '+55 11 99999-1111',
        'email': 'roberto@email.com',
      },
      {
        'id': 2,
        'name': 'Fernanda',
        'surname': 'Costa',
        'document': '987.654.321-00',
        'phone': '+55 11 98888-2222',
        'email': 'fernanda@email.com',
      },
      {
        'id': 3,
        'name': 'Marcelo',
        'surname': 'Oliveira',
        'document': '456.789.123-00',
        'phone': '+55 21 97777-3333',
        'email': 'marcelo@email.com',
      },
      {
        'id': 4,
        'name': 'Juliana',
        'surname': 'Ferreira',
        'document': '321.654.987-00',
        'phone': '+55 31 96666-4444',
        'email': null,
      },
      {
        'id': 5,
        'name': 'Paulo',
        'surname': 'Mendes',
        'document': '789.123.456-00',
        'phone': '+55 41 95555-5555',
        'email': 'paulo@email.com',
      },
    ],
  };

  static const Map<String, dynamic> vehiclesList = {
    'data': [
      {
        'id': 1,
        'person_id': 1,
        'plate': 'ABC-1234',
        'brand': 'Toyota',
        'model': 'Corolla',
        'year': 2021,
        'color': 'Prata',
        'type': 'sedan',
      },
      {
        'id': 2,
        'person_id': 1,
        'plate': 'XYZ-5678',
        'brand': 'Honda',
        'model': 'Civic',
        'year': 2019,
        'color': 'Preto',
        'type': 'sedan',
      },
      {
        'id': 3,
        'person_id': 2,
        'plate': 'DEF-9012',
        'brand': 'Volkswagen',
        'model': 'Polo',
        'year': 2022,
        'color': 'Branco',
        'type': 'hatch',
      },
    ],
  };

  static const Map<String, dynamic> productsList = {
    'data': [
      {'id': 1, 'name': 'Óleo Motor 5W30 Sintético', 'price_sale': 89.90},
      {'id': 2, 'name': 'Filtro de Óleo', 'price_sale': 35.00},
      {'id': 3, 'name': 'Filtro de Ar', 'price_sale': 45.00},
      {'id': 4, 'name': 'Pastilha de Freio Dianteira', 'price_sale': 180.00},
      {'id': 5, 'name': 'Pastilha de Freio Traseira', 'price_sale': 150.00},
      {'id': 6, 'name': 'Vela de Ignição (jogo 4)', 'price_sale': 120.00},
      {'id': 7, 'name': 'Correia Dentada', 'price_sale': 250.00},
      {'id': 8, 'name': 'Fluido de Freio DOT 4', 'price_sale': 28.00},
      {'id': 9, 'name': 'Bateria 60Ah', 'price_sale': 420.00},
      {'id': 10, 'name': 'Amortecedor Dianteiro', 'price_sale': 380.00},
    ],
  };

  static const Map<String, dynamic> servicesList = {
    'data': [
      {'id': 1, 'name': 'Troca de Óleo e Filtro', 'price': 80.00},
      {'id': 2, 'name': 'Revisão de Freios', 'price': 120.00},
      {'id': 3, 'name': 'Alinhamento e Balanceamento', 'price': 150.00},
      {'id': 4, 'name': 'Diagnóstico Eletrônico', 'price': 100.00},
      {'id': 5, 'name': 'Troca de Correia Dentada', 'price': 200.00},
      {'id': 6, 'name': 'Limpeza de Bicos Injetores', 'price': 180.00},
      {'id': 7, 'name': 'Geometria de Direção', 'price': 130.00},
    ],
  };

  static const List<Map<String, dynamic>> ordersList = [
    {
      'id': 1,
      'number': '#OS-2026-05-001',
      'status': 'completed',
      'priority': 'medium',
      'opening_date': '2026-05-28',
      'total_value': 549.90,
      'parts_value': 369.90,
      'labor_value': 180.00,
      'person': {'id': 1, 'name': 'Roberto', 'surname': 'Andrade', 'document': null, 'phone': null, 'email': null},
      'vehicle': {'id': 1, 'plate': 'ABC-1234', 'brand': 'Toyota', 'model': 'Corolla', 'year': 2021, 'color': 'Prata', 'type': 'sedan'},
      'attachments': [],
      'products': [
        {'product_name': 'Óleo Motor 5W30', 'quantity': 4, 'unit_price': 89.90, 'discount': 0},
        {'product_name': 'Filtro de Óleo', 'quantity': 1, 'unit_price': 35.00, 'discount': 0},
      ],
      'services': [
        {'service_name': 'Troca de Óleo e Filtro', 'quantity': 1, 'unit_price': 80.00, 'discount': 0},
        {'service_name': 'Revisão de Freios', 'quantity': 1, 'unit_price': 100.00, 'discount': 0},
      ],
    },
    {
      'id': 2,
      'number': '#OS-2026-05-002',
      'status': 'in_progress',
      'priority': 'high',
      'opening_date': '2026-05-30',
      'total_value': 930.00,
      'parts_value': 630.00,
      'labor_value': 300.00,
      'person': {'id': 2, 'name': 'Fernanda', 'surname': 'Costa', 'document': null, 'phone': null, 'email': null},
      'vehicle': {'id': 3, 'plate': 'DEF-9012', 'brand': 'Volkswagen', 'model': 'Polo', 'year': 2022, 'color': 'Branco', 'type': 'hatch'},
      'attachments': [],
      'products': [
        {'product_name': 'Pastilha de Freio Dianteira', 'quantity': 1, 'unit_price': 180.00, 'discount': 0},
        {'product_name': 'Pastilha de Freio Traseira', 'quantity': 1, 'unit_price': 150.00, 'discount': 0},
        {'product_name': 'Correia Dentada', 'quantity': 1, 'unit_price': 250.00, 'discount': 0},
      ],
      'services': [
        {'service_name': 'Revisão de Freios', 'quantity': 1, 'unit_price': 120.00, 'discount': 0},
        {'service_name': 'Troca de Correia Dentada', 'quantity': 1, 'unit_price': 180.00, 'discount': 0},
      ],
    },
    {
      'id': 3,
      'number': '#OS-2026-05-003',
      'status': 'open',
      'priority': 'low',
      'opening_date': '2026-05-31',
      'total_value': 200.00,
      'parts_value': 0,
      'labor_value': 200.00,
      'person': {'id': 3, 'name': 'Marcelo', 'surname': 'Oliveira', 'document': null, 'phone': null, 'email': null},
      'vehicle': null,
      'attachments': [],
      'products': [],
      'services': [
        {'service_name': 'Diagnóstico Eletrônico', 'quantity': 1, 'unit_price': 100.00, 'discount': 0},
        {'service_name': 'Limpeza de Bicos Injetores', 'quantity': 1, 'unit_price': 100.00, 'discount': 0},
      ],
    },
  ];

  static Map<String, dynamic> orderCreated(int nextId) => {
    'id': nextId,
    'number': '#OS-2026-05-00$nextId',
    'status': 'open',
    'priority': 'medium',
    'opening_date': DateTime.now().toIso8601String().split('T').first,
    'total_value': 0,
    'parts_value': 0,
    'labor_value': 0,
    'person': null,
    'vehicle': null,
    'attachments': [],
    'products': [],
    'services': [],
  };

  static const Map<String, dynamic> pdfResponse = {
    'url': 'https://wustsoftware.com.br/os/exemplo.pdf',
  };
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/features/clients/domain/entities/person_entity.dart';
import 'package:wust_os_digital/features/clients/presentation/providers/client_provider.dart';

class ClientSearchDelegate extends SearchDelegate<PersonEntity?> {
  ClientSearchDelegate(this.ref);
  final WidgetRef ref;

  @override
  List<Widget> buildActions(BuildContext context) => [
    if (query.isNotEmpty)
      IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget buildLeading(BuildContext context) =>
      IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) => _buildList(context);

  @override
  Widget buildSuggestions(BuildContext context) => _buildList(context);

  Widget _buildList(BuildContext context) {
    final asyncClients = ref.watch(clientSearchProvider(query));
    return asyncClients.when(
      data: (clients) => ListView.builder(
        itemCount: clients.length,
        itemBuilder: (_, i) => ListTile(
          leading: const CircleAvatar(child: Icon(Icons.person)),
          title: Text(clients[i].fullName),
          subtitle: Text(clients[i].document ?? clients[i].phone ?? ''),
          onTap: () => close(context, clients[i]),
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, _) => const Center(child: Icon(Icons.error_outline)),
    );
  }
}

class ClientFormSheet extends ConsumerStatefulWidget {
  const ClientFormSheet({super.key, required this.onCreated});
  final void Function(PersonEntity) onCreated;

  @override
  ConsumerState<ClientFormSheet> createState() => _ClientFormSheetState();
}

class _ClientFormSheetState extends ConsumerState<ClientFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _surnameCtrl = TextEditingController();
  final _docCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose(); _surnameCtrl.dispose(); _docCtrl.dispose(); _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final person = await ref.read(createClientProvider.notifier).create(
        name: _nameCtrl.text.trim(),
        surname: _surnameCtrl.text.trim().isNotEmpty ? _surnameCtrl.text.trim() : null,
        document: _docCtrl.text.trim().isNotEmpty ? _docCtrl.text.trim() : null,
        phone: _phoneCtrl.text.trim().isNotEmpty ? _phoneCtrl.text.trim() : null,
      );
      if (mounted) { Navigator.pop(context); widget.onCreated(person); }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom, left: 16, right: 16, top: 16),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.osClientNew, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            TextFormField(controller: _nameCtrl, decoration: InputDecoration(labelText: '${l10n.clientName} *'), validator: (v) => (v?.isEmpty ?? true) ? l10n.fieldRequired : null),
            const SizedBox(height: 12),
            TextFormField(controller: _surnameCtrl, decoration: InputDecoration(labelText: l10n.clientSurname)),
            const SizedBox(height: 12),
            TextFormField(controller: _docCtrl, decoration: InputDecoration(labelText: l10n.clientDocument)),
            const SizedBox(height: 12),
            TextFormField(controller: _phoneCtrl, keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: l10n.clientPhone)),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _loading ? null : _submit, child: Text(l10n.save)),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

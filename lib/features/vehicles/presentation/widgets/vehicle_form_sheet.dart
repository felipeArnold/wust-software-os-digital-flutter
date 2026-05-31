import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/features/vehicles/domain/entities/vehicle_entity.dart';
import 'package:wust_os_digital/features/vehicles/presentation/providers/vehicle_provider.dart';

class VehiclePickerSheet extends ConsumerWidget {
  const VehiclePickerSheet({super.key, required this.personId, required this.onSelected});
  final int personId;
  final void Function(VehicleEntity) onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final vehiclesAsync = ref.watch(vehiclesByPersonProvider(personId));

    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      builder: (_, controller) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(l10n.osVehicleSelect, style: Theme.of(context).textTheme.titleMedium),
          ),
          Expanded(
            child: vehiclesAsync.when(
              data: (vehicles) => vehicles.isEmpty
                  ? Center(child: Text(l10n.osVehicleEmpty))
                  : ListView.builder(
                      controller: controller,
                      itemCount: vehicles.length,
                      itemBuilder: (_, i) => ListTile(
                        leading: const Icon(Icons.directions_car),
                        title: Text(vehicles[i].label),
                        subtitle: Text(vehicles[i].plate),
                        onTap: () { Navigator.pop(context); onSelected(vehicles[i]); },
                      ),
                    ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (_, _) => const Center(child: Icon(Icons.error_outline)),
            ),
          ),
        ],
      ),
    );
  }
}

class VehicleFormSheet extends ConsumerStatefulWidget {
  const VehicleFormSheet({super.key, required this.personId, required this.onCreated});
  final int personId;
  final void Function(VehicleEntity) onCreated;

  @override
  ConsumerState<VehicleFormSheet> createState() => _VehicleFormSheetState();
}

class _VehicleFormSheetState extends ConsumerState<VehicleFormSheet> {
  final _formKey = GlobalKey<FormState>();
  final _plateCtrl = TextEditingController();
  final _brandCtrl = TextEditingController();
  final _modelCtrl = TextEditingController();
  final _yearCtrl = TextEditingController();
  final _colorCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _plateCtrl.dispose(); _brandCtrl.dispose(); _modelCtrl.dispose();
    _yearCtrl.dispose(); _colorCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final vehicle = await ref.read(createVehicleProvider.notifier).create(
        personId: widget.personId,
        plate: _plateCtrl.text.trim(),
        brand: _brandCtrl.text.trim().isNotEmpty ? _brandCtrl.text.trim() : null,
        model: _modelCtrl.text.trim().isNotEmpty ? _modelCtrl.text.trim() : null,
        year: _yearCtrl.text.trim().isNotEmpty ? int.tryParse(_yearCtrl.text.trim()) : null,
        color: _colorCtrl.text.trim().isNotEmpty ? _colorCtrl.text.trim() : null,
      );
      if (mounted) { Navigator.pop(context); widget.onCreated(vehicle); }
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
            Text(l10n.osVehicleNew, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            TextFormField(
              controller: _plateCtrl,
              decoration: InputDecoration(labelText: '${l10n.osVehiclePlate} *'),
              validator: (v) => (v?.isEmpty ?? true) ? l10n.fieldRequired : null,
            ),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: TextFormField(controller: _brandCtrl, decoration: InputDecoration(labelText: l10n.osVehicleBrand))),
              const SizedBox(width: 12),
              Expanded(child: TextFormField(controller: _modelCtrl, decoration: InputDecoration(labelText: l10n.osVehicleModel))),
            ]),
            const SizedBox(height: 12),
            Row(children: [
              Expanded(child: TextFormField(controller: _yearCtrl, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l10n.osVehicleYear), maxLength: 4)),
              const SizedBox(width: 12),
              Expanded(child: TextFormField(controller: _colorCtrl, decoration: InputDecoration(labelText: l10n.osVehicleColor))),
            ]),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: _loading ? null : _submit, child: Text(l10n.save)),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

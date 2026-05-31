import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/features/clients/presentation/widgets/client_search_delegate.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/wizard_provider.dart';
import 'package:wust_os_digital/features/vehicles/presentation/widgets/vehicle_form_sheet.dart';

class Step1ClientVehicle extends ConsumerWidget {
  const Step1ClientVehicle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wizard = ref.watch(wizardNotifierProvider);
    final notifier = ref.read(wizardNotifierProvider.notifier);
    final l10n = AppLocalizations.of(context);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('1. ${l10n.osClientSearch}', style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(color: Theme.of(context).colorScheme.outline),
            ),
            leading: const Icon(Icons.person_search),
            title: Text(
              wizard.client?.fullName ?? l10n.osClientSearch,
              style: TextStyle(
                color: wizard.client != null ? null : Theme.of(context).colorScheme.outline,
              ),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              final selected = await showSearch(
                context: context,
                delegate: ClientSearchDelegate(ref),
              );
              if (selected != null) notifier.selectClient(selected);
            },
          ),
          const SizedBox(height: 8),
          TextButton.icon(
            onPressed: () => showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              builder: (_) => ClientFormSheet(onCreated: notifier.selectClient),
            ),
            icon: const Icon(Icons.person_add),
            label: Text(l10n.osClientNew),
          ),
          const Divider(height: 32),
          Text(l10n.osVehicleSectionTitle, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: 8),
          if (wizard.client != null) ...[
            ListTile(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(color: Theme.of(context).colorScheme.outline),
              ),
              leading: const Icon(Icons.directions_car),
              title: Text(
                wizard.vehicle?.label ?? 'Selecionar veículo',
                style: TextStyle(
                  color: wizard.vehicle != null ? null : Theme.of(context).colorScheme.outline,
                ),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => VehiclePickerSheet(
                  personId: wizard.client!.id,
                  onSelected: notifier.selectVehicle,
                ),
              ),
            ),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: () => showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (_) => VehicleFormSheet(
                  personId: wizard.client!.id,
                  onCreated: notifier.selectVehicle,
                ),
              ),
              icon: const Icon(Icons.add_road),
              label: Text(l10n.osVehicleNew),
            ),
          ] else
            Text(
              'Selecione um cliente primeiro',
              style: TextStyle(color: Theme.of(context).colorScheme.outline),
            ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: wizard.step1Valid
                ? () => ref.read(wizardNotifierProvider.notifier).nextStep()
                : null,
            child: Text(l10n.osWizardNext),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart' show Share;
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/core/theme/app_theme.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/service_order_provider.dart';

class OrderDetailScreen extends ConsumerWidget {
  const OrderDetailScreen({super.key, required this.orderId});
  final int orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final orderAsync = ref.watch(orderDetailProvider(orderId));
    final user = ref.watch(authNotifierProvider);

    final currency = user?.tenant.currency ?? 'USD';
    final locale = user?.tenant.locale ?? 'en_US';
    final fmt = NumberFormat.currency(locale: locale, name: currency);

    return Scaffold(
      appBar: AppBar(
        title: orderAsync.maybeWhen(
          data: (o) => Text(o.number),
          orElse: () => Text(l10n.osTitle),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () async {
              final url = await ref.read(orderPdfUrlProvider(orderId).future);
              await Share.share(url);
            },
          ),
        ],
      ),
      body: orderAsync.when(
        data: (order) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.client, style: Theme.of(context).textTheme.labelLarge),
                    Text(order.person?.fullName ?? '—', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 8),
                    Text(l10n.vehicle, style: Theme.of(context).textTheme.labelLarge),
                    Text(order.vehicle?.label ?? '—', style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ),
            ),
            if (order.products.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
                child: Text(l10n.osPartsLabel, style: Theme.of(context).textTheme.titleSmall),
              ),
              ...order.products.map((p) => ListTile(
                dense: true,
                title: Text(p.name),
                trailing: Text(fmt.format(p.total), style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${p.quantity}x ${fmt.format(p.unitPrice)}'),
              )),
            ],
            if (order.services.isNotEmpty) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
                child: Text(l10n.osServicesLabel, style: Theme.of(context).textTheme.titleSmall),
              ),
              ...order.services.map((s) => ListTile(
                dense: true,
                title: Text(s.name),
                trailing: Text(fmt.format(s.total), style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${s.quantity}x ${fmt.format(s.unitPrice)}'),
              )),
            ],
            const Divider(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(l10n.osTotalLabel, style: const TextStyle(fontWeight: FontWeight.bold)),
                  Text(
                    fmt.format(order.totalValue),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text(l10n.errorGeneric)),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart' show Share;
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/core/router/app_router.dart';
import 'package:wust_os_digital/core/theme/app_theme.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/service_order_provider.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/wizard_provider.dart';

class Step4Summary extends ConsumerStatefulWidget {
  const Step4Summary({super.key});

  @override
  ConsumerState<Step4Summary> createState() => _Step4SummaryState();
}

class _Step4SummaryState extends ConsumerState<Step4Summary> {
  bool _loading = false;
  String? _error;

  Future<void> _finalize() async {
    setState(() { _loading = true; _error = null; });

    try {
      final order = await ref.read(createServiceOrderProvider.notifier).create(
        wizard: ref.read(wizardNotifierProvider),
      );

      ref.read(wizardNotifierProvider.notifier).reset();

      if (!mounted) return;

      final pdfUrl = await ref.read(orderPdfUrlProvider(order.id).future);
      await Share.share(pdfUrl, subject: order.number);

      if (mounted) context.go(AppRoutes.home);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final wizard = ref.watch(wizardNotifierProvider);
    final user = ref.watch(authNotifierProvider);
    final l10n = AppLocalizations.of(context);

    final currency = user?.tenant.currency ?? 'USD';
    final locale = user?.tenant.locale ?? 'en_US';
    final fmt = NumberFormat.currency(locale: locale, name: currency);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SummaryRow(label: 'Cliente', value: wizard.client?.fullName ?? '—'),
          _SummaryRow(label: 'Veículo', value: wizard.vehicle?.label ?? '—'),
          _SummaryRow(label: 'Fotos', value: '${wizard.photos.length} foto(s)'),
          const Divider(height: 24),
          _SummaryRow(label: l10n.osTotalParts, value: fmt.format(wizard.totalParts)),
          _SummaryRow(label: l10n.osTotalServices, value: fmt.format(wizard.totalServices)),
          const Divider(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.primary.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.osTotalLabel,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                Text(
                  fmt.format(wizard.total),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: const TextStyle(color: AppTheme.error)),
          ],
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: _loading ? null : _finalize,
            icon: _loading
                ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                : const Icon(Icons.check_circle_outline),
            label: Text(l10n.osFinalizeButton),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey.shade600)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

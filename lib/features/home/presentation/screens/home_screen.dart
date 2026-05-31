import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/core/router/app_router.dart';
import 'package:wust_os_digital/core/theme/app_theme.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';
import 'package:wust_os_digital/features/service_order/domain/entities/service_order_entity.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/service_order_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final user = ref.watch(authNotifierProvider);
    final ordersAsync = ref.watch(recentOrdersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authNotifierProvider.notifier).logout();
              if (context.mounted) context.go(AppRoutes.login);
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(recentOrdersProvider.future),
        child: ListView(
          children: [
            _CreditBalanceCard(balance: user?.creditBalance ?? 0),
            if (user?.tenant.isBrazil ?? false) _UpgradeBanner(),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Text(
                l10n.homeRecentOrders,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
            ordersAsync.when(
              data: (orders) => orders.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(l10n.homeNoOrders, textAlign: TextAlign.center),
                    )
                  : Column(
                      children: orders.map((o) => _OrderCard(order: o)).toList(),
                    ),
              loading: () => const Center(child: Padding(
                padding: EdgeInsets.all(32),
                child: CircularProgressIndicator(),
              )),
              error: (e, _) => Padding(
                padding: const EdgeInsets.all(32),
                child: Text(l10n.errorGeneric, textAlign: TextAlign.center),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(AppRoutes.newOrder),
        icon: const Icon(Icons.add),
        label: Text(l10n.homeNewOs),
      ),
    );
  }
}

class _CreditBalanceCard extends StatelessWidget {
  const _CreditBalanceCard({required this.balance});
  final int balance;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final isEmpty = balance == 0;

    return Card(
      color: isEmpty ? AppTheme.error : AppTheme.primary,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Icon(
              isEmpty ? Icons.warning_amber_rounded : Icons.credit_card,
              color: Colors.white,
              size: 32,
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeCredits(balance),
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                if (isEmpty)
                  TextButton(
                    onPressed: () => context.push(AppRoutes.credits),
                    style: TextButton.styleFrom(foregroundColor: Colors.white70, padding: EdgeInsets.zero),
                    child: Text(l10n.creditBuyButton),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _UpgradeBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.accent.withValues(alpha:0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accent.withValues(alpha:0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.rocket_launch, color: AppTheme.accent),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeUpgradeBanner,
                  style: const TextStyle(fontSize: 13),
                ),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: AppTheme.accent,
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(l10n.homeUpgradeButton, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});
  final ServiceOrderEntity order;

  @override
  Widget build(BuildContext context) {
    final user = ProviderScope.containerOf(context).read(authNotifierProvider);
    final currency = user?.tenant.currency ?? 'USD';
    final locale = user?.tenant.locale ?? 'en_US';

    final formatted = NumberFormat.currency(locale: locale, name: currency).format(order.totalValue);

    return Card(
      child: ListTile(
        onTap: () => context.push('${AppRoutes.orders}/${order.id}'),
        leading: const CircleAvatar(
          backgroundColor: AppTheme.primary,
          child: Icon(Icons.build, color: Colors.white, size: 18),
        ),
        title: Text(order.number, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(order.person?.fullName ?? '—'),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(formatted, style: const TextStyle(fontWeight: FontWeight.bold)),
            _StatusBadge(status: order.status),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status});
  final String status;

  static const _colors = {
    'open': Color(0xFF3B82F6),
    'in_progress': Color(0xFFF59E0B),
    'completed': Color(0xFF16A34A),
    'cancelled': Color(0xFF6B7280),
  };

  @override
  Widget build(BuildContext context) {
    final color = _colors[status] ?? const Color(0xFF6B7280);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: color.withValues(alpha:0.15), borderRadius: BorderRadius.circular(8)),
      child: Text(status, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w600)),
    );
  }
}

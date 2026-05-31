import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/features/catalog/presentation/providers/catalog_provider.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/wizard_provider.dart';

class Step3PartsServices extends ConsumerStatefulWidget {
  const Step3PartsServices({super.key});

  @override
  ConsumerState<Step3PartsServices> createState() => _Step3PartsServicesState();
}

class _Step3PartsServicesState extends ConsumerState<Step3PartsServices>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  String _productSearch = '';
  String _serviceSearch = '';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final notifier = ref.read(wizardNotifierProvider.notifier);
    final wizard = ref.watch(wizardNotifierProvider);
    final productsAsync = ref.watch(productsProvider(_productSearch));
    final servicesAsync = ref.watch(servicesProvider(_serviceSearch));

    return Column(
      children: [
        TabBar(
          controller: _tabController,
          tabs: [Tab(text: l10n.osPartsLabel), Tab(text: l10n.osServicesLabel)],
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _CatalogTab(
                searchHint: l10n.osPartsSearch,
                onSearch: (v) => setState(() => _productSearch = v),
                catalogAsync: productsAsync,
                selectedItems: wizard.products,
                onAdd: (item) => notifier.addProduct(item as dynamic),
                onRemove: notifier.removeProduct,
                isProduct: true,
              ),
              _CatalogTab(
                searchHint: l10n.osServicesSearch,
                onSearch: (v) => setState(() => _serviceSearch = v),
                catalogAsync: servicesAsync,
                selectedItems: wizard.services,
                onAdd: (item) => notifier.addService(item as dynamic),
                onRemove: notifier.removeService,
                isProduct: false,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(
            onPressed: () => notifier.nextStep(),
            child: Text(l10n.osWizardNext),
          ),
        ),
      ],
    );
  }
}

class _CatalogTab extends StatelessWidget {
  const _CatalogTab({
    required this.searchHint,
    required this.onSearch,
    required this.catalogAsync,
    required this.selectedItems,
    required this.onAdd,
    required this.onRemove,
    required this.isProduct,
  });

  final String searchHint;
  final void Function(String) onSearch;
  final AsyncValue catalogAsync;
  final List<WizardOrderItem> selectedItems;
  final void Function(dynamic) onAdd;
  final void Function(int) onRemove;
  final bool isProduct;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: InputDecoration(
              hintText: searchHint,
              prefixIcon: const Icon(Icons.search),
              isDense: true,
            ),
            onChanged: onSearch,
          ),
        ),
        if (selectedItems.isNotEmpty)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Text(l10n.osAddedLabel, style: Theme.of(context).textTheme.labelLarge),
              ),
              ...selectedItems.asMap().entries.map(
                (e) => ListTile(
                  dense: true,
                  title: Text(e.value.name),
                  subtitle: Text('${e.value.quantity}x · ${e.value.unitPrice.toStringAsFixed(2)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.remove_circle_outline, color: Colors.red),
                    onPressed: () => onRemove(e.key),
                  ),
                ),
              ),
              const Divider(),
            ],
          ),
        Expanded(
          child: catalogAsync.when(
            data: (items) => ListView.builder(
              itemCount: (items as List).length,
              itemBuilder: (_, i) {
                final item = items[i];
                return ListTile(
                  title: Text(item.name as String),
                  trailing: IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () => onAdd(item),
                  ),
                );
              },
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (_, _) => const Center(child: Icon(Icons.error_outline)),
          ),
        ),
      ],
    );
  }
}

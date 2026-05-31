import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/core/theme/app_theme.dart';
import 'package:wust_os_digital/features/service_order/presentation/providers/wizard_provider.dart';
import 'package:wust_os_digital/features/service_order/presentation/screens/wizard/step1_client_vehicle.dart';
import 'package:wust_os_digital/features/service_order/presentation/screens/wizard/step2_damage_photos.dart';
import 'package:wust_os_digital/features/service_order/presentation/screens/wizard/step3_parts_services.dart';
import 'package:wust_os_digital/features/service_order/presentation/screens/wizard/step4_summary.dart';

class OsWizardScaffold extends ConsumerWidget {
  const OsWizardScaffold({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wizard = ref.watch(wizardNotifierProvider);
    final l10n = AppLocalizations.of(context);

    final steps = [
      l10n.osWizardStep1Title,
      l10n.osWizardStep2Title,
      l10n.osWizardStep3Title,
      l10n.osWizardStep4Title,
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(steps[wizard.currentStep]),
        leading: wizard.currentStep > 0
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () => ref.read(wizardNotifierProvider.notifier).previousStep(),
              )
            : const CloseButton(),
      ),
      body: Column(
        children: [
          _StepIndicator(current: wizard.currentStep, total: steps.length),
          Expanded(
            child: IndexedStack(
              index: wizard.currentStep,
              children: const [
                Step1ClientVehicle(),
                Step2DamagePhotos(),
                Step3PartsServices(),
                Step4Summary(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.current, required this.total});
  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppTheme.primary,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: List.generate(total, (i) {
          final isActive = i <= current;
          return Expanded(
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isActive ? AppTheme.accent : Colors.white24,
                  ),
                  child: Center(
                    child: Text(
                      '${i + 1}',
                      style: TextStyle(
                        color: isActive ? Colors.white : Colors.white54,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
                if (i < total - 1)
                  Expanded(
                    child: Container(height: 2, color: isActive ? AppTheme.accent : Colors.white24),
                  ),
              ],
            ),
          );
        }),
      ),
    );
  }
}

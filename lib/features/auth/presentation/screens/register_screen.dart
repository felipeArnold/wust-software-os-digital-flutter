import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wust_os_digital/core/i18n/app_localizations.dart';
import 'package:wust_os_digital/core/router/app_router.dart';
import 'package:wust_os_digital/features/auth/presentation/providers/auth_provider.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _workshopController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _countryController = TextEditingController();
  final _currencyController = TextEditingController();
  final _timezoneController = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _workshopController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _countryController.dispose();
    _currencyController.dispose();
    _timezoneController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });

    try {
      await ref.read(authNotifierProvider.notifier).register(
        name: _nameController.text.trim(),
        workshopName: _workshopController.text.trim(),
        email: _emailController.text.trim(),
        password: _passwordController.text,
        passwordConfirmation: _confirmController.text,
        country: _countryController.text.trim().toUpperCase(),
        currency: _currencyController.text.trim().toUpperCase(),
        timezone: _timezoneController.text.trim(),
      );
      if (mounted) context.go(AppRoutes.home);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.registerTitle)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(labelText: l10n.registerName),
                validator: (v) => (v?.isEmpty ?? true) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _workshopController,
                decoration: InputDecoration(labelText: l10n.registerWorkshopName),
                validator: (v) => (v?.isEmpty ?? true) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(labelText: l10n.loginEmail),
                validator: (v) => (v?.isEmpty ?? true) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: l10n.loginPassword),
                validator: (v) {
                  if (v == null || v.isEmpty) return l10n.fieldRequired;
                  if (v.length < 8) return l10n.fieldMinPassword;
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _confirmController,
                obscureText: true,
                decoration: InputDecoration(labelText: l10n.registerPasswordConfirm),
                validator: (v) {
                  if (v != _passwordController.text) return l10n.fieldPasswordMismatch;
                  return null;
                },
              ),
              const SizedBox(height: 24),
              Text(l10n.registerLocation, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              TextFormField(
                controller: _countryController,
                decoration: InputDecoration(labelText: l10n.registerCountry, hintText: 'BR, US, MX...'),
                maxLength: 2,
                validator: (v) => (v?.isEmpty ?? true) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _currencyController,
                decoration: InputDecoration(labelText: l10n.registerCurrency),
                maxLength: 3,
                validator: (v) => (v?.isEmpty ?? true) ? l10n.fieldRequired : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _timezoneController,
                decoration: InputDecoration(
                  labelText: l10n.registerTimezone,
                  hintText: 'America/Sao_Paulo',
                ),
                validator: (v) => (v?.isEmpty ?? true) ? l10n.fieldRequired : null,
              ),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ],
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : _submit,
                child: _loading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : Text(l10n.registerButton),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

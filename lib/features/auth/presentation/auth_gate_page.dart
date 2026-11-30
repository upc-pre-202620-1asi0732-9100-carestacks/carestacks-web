import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/i18n/i18n.dart';
import '../../../core/network/api_exception.dart';
import '../../../core/network/care_connect_api_client.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';
import '../../caregiver/data/caregiver_repository.dart';
import '../../caregiver/presentation/caregiver_main_page.dart';
import '../data/session_manager.dart';

class CaregiverAuthGate extends StatefulWidget {
  const CaregiverAuthGate({super.key});

  @override
  State<CaregiverAuthGate> createState() => _CaregiverAuthGateState();
}

class _CaregiverAuthGateState extends State<CaregiverAuthGate> {
  CaregiverRepository? _repository;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    final preferences = await SharedPreferences.getInstance();
    final repository = CaregiverRepository(
      apiClient: CareConnectApiClient(),
      sessionManager: SessionManager(preferences),
      preferences: preferences,
    );
    if (!mounted) return;
    setState(() {
      _repository = repository;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final repository = _repository;
    if (_loading || repository == null) {
      return const Scaffold(
        backgroundColor: AppColors.background,
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (repository.session.hasCaregiverSession) {
      return CaregiverMainPage(
        repository: repository,
        onLoggedOut: () => setState(() {}),
      );
    }

    return _CaregiverLoginPage(
      repository: repository,
      onAuthenticated: () => setState(() {}),
    );
  }
}

class _CaregiverLoginPage extends StatefulWidget {
  const _CaregiverLoginPage({
    required this.repository,
    required this.onAuthenticated,
  });

  final CaregiverRepository repository;
  final VoidCallback onAuthenticated;

  @override
  State<_CaregiverLoginPage> createState() => _CaregiverLoginPageState();
}

class _CaregiverLoginPageState extends State<_CaregiverLoginPage> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _registerMode = false;
  bool _submitting = false;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final strings = AppStrings.current;
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      setState(() => _error = strings.validationEmptyCredentials);
      return;
    }
    if (_registerMode && _nameController.text.trim().isEmpty) {
      setState(() => _error = strings.validationEmptyName);
      return;
    }
    if (_registerMode && password.length < 8) {
      setState(() => _error = strings.validationShortPassword);
      return;
    }

    setState(() {
      _submitting = true;
      _error = null;
    });

    try {
      if (_registerMode) {
        await widget.repository.registerCaregiver(
          fullName: _nameController.text,
          email: email,
          password: password,
        );
      } else {
        await widget.repository.signInCaregiver(
          email: email,
          password: password,
        );
      }
      widget.onAuthenticated();
    } on ApiException catch (error) {
      setState(() => _error = error.message);
    } catch (_) {
      setState(() => _error = AppStrings.current.genericLoginError);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final layout = CareLayout.of(context);
    final strings = AppStrings.current;

    final form = Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: layout.gutter, vertical: 32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!layout.isDesktop) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [_BrandMark(), LanguageToggle()],
                ),
                const SizedBox(height: 24),
              ] else
                Align(
                  alignment: Alignment.centerRight,
                  child: const LanguageToggle(),
                ),
              Text(
                _registerMode ? strings.registerTitle : strings.loginTitle,
                style: layout.pageTitle,
              ),
              const SizedBox(height: 6),
              Text(
                _registerMode
                    ? strings.registerSubtitle
                    : strings.loginSubtitle,
                style: layout.bodyMuted,
              ),
              const SizedBox(height: 24),
              CareCard(
                variant: CareCardVariant.hero,
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (_registerMode) ...[
                      TextField(
                        controller: _nameController,
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: strings.fullNameLabel,
                          hintText: strings.fullNameHint,
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: strings.emailLabel,
                        hintText: strings.emailHint,
                        prefixIcon: const Icon(Icons.email_outlined, size: 20),
                      ),
                    ),
                    const SizedBox(height: 14),
                    TextField(
                      controller: _passwordController,
                      obscureText: true,
                      onSubmitted: (_) => _submit(),
                      decoration: InputDecoration(
                        labelText: strings.passwordLabel,
                        hintText: '••••••••',
                        prefixIcon: const Icon(Icons.lock_outline, size: 20),
                      ),
                    ),
                    if (_error != null) ...[
                      const SizedBox(height: 14),
                      Text(
                        _error!,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.redDark,
                        ),
                      ),
                    ],
                    const SizedBox(height: 20),
                    CarePrimaryButton(
                      label: _submitting
                          ? (_registerMode
                                ? strings.creatingAccount
                                : strings.signingIn)
                          : (_registerMode
                                ? strings.createAccountButton
                                : strings.signInButton),
                      enabled: !_submitting,
                      onPressed: _submit,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: TextButton(
                  onPressed: _submitting
                      ? null
                      : () => setState(() => _registerMode = !_registerMode),
                  child: Text(
                    _registerMode
                        ? strings.toggleToLogin
                        : strings.toggleToRegister,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: layout.isDesktop
            ? Row(
                children: [
                  const Expanded(flex: 5, child: _AuthBrandPanel()),
                  Expanded(flex: 6, child: form),
                ],
              )
            : form,
      ),
    );
  }
}

/// Columna de marca del login. Solo en escritorio: en teléfono el formulario
/// necesita todo el ancho.
class _AuthBrandPanel extends StatelessWidget {
  const _AuthBrandPanel();

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.current;
    return Container(
      color: AppColors.primaryDark,
      padding: const EdgeInsets.fromLTRB(48, 48, 48, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _BrandMark(onDark: true),
          const Spacer(),
          Text(
            strings.brandHeadline,
            style: AppTextStyles.headlineLarge.copyWith(
              fontSize: 32,
              height: 40 / 32,
              color: AppColors.surface,
            ),
          ),
          const SizedBox(height: 28),
          _BrandPoint(
            icon: Icons.calendar_today_outlined,
            label: strings.brandPointAgenda,
          ),
          const SizedBox(height: 14),
          _BrandPoint(
            icon: Icons.description_outlined,
            label: strings.brandPointDocuments,
          ),
          const SizedBox(height: 14),
          _BrandPoint(
            icon: Icons.edit_note_outlined,
            label: strings.brandPointDiary,
          ),
          const Spacer(),
          Text(
            strings.brandFooter,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.primaryLight,
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark({this.onDark = false});

  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: onDark ? AppColors.surface : AppColors.primary,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            Icons.favorite_rounded,
            size: 18,
            color: onDark ? AppColors.primaryDark : AppColors.surface,
          ),
        ),
        const SizedBox(width: 10),
        Text(
          'CareConnect',
          style: AppTextStyles.titleMedium.copyWith(
            fontSize: 17,
            color: onDark ? AppColors.surface : AppColors.primaryDark,
          ),
        ),
      ],
    );
  }
}

class _BrandPoint extends StatelessWidget {
  const _BrandPoint({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: AppColors.secondary),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: AppTextStyles.bodyLarge.copyWith(
              fontSize: 15,
              color: AppColors.primaryLight,
            ),
          ),
        ),
      ],
    );
  }
}

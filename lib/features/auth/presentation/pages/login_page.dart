import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/features/auth/domain/entities/login_credentials.dart';
import 'package:kot_pos/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:kot_pos/features/auth/presentation/widgets/login_header.dart';
import 'package:kot_pos/features/auth/presentation/widgets/password_field.dart';
import 'package:material_ui/material_ui.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _branch = TextEditingController(text: '2');
  final _counter = TextEditingController(text: '1');
  final _series = TextEditingController(text: '1');

  @override
  void dispose() {
    _password.dispose();
    _branch.dispose();
    _counter.dispose();
    _series.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!_form.currentState!.validate()) return;

    context.read<AuthCubit>().signIn(
      LoginCredentials(
        branchId: int.parse(_branch.text),
        counterId: int.parse(_counter.text),
        seriesId: int.parse(_series.text),
        password: _password.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Form(
                key: _form,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const LoginHeader(),
                    const SizedBox(height: 32),
                    PasswordField(controller: _password, onSubmitted: _signIn),
                    const SizedBox(height: 8),
                    ExpansionTile(
                      title: const Text('Terminal settings'),
                      maintainState: true,
                      shape: const Border(),
                      collapsedShape: const Border(),
                      childrenPadding: const EdgeInsets.only(top: 8),
                      children: [
                        _NumberField(label: 'Branch', controller: _branch),
                        _NumberField(label: 'Counter', controller: _counter),
                        _NumberField(label: 'Series', controller: _series),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _SignInSection(onPressed: _signIn),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  const _NumberField({required this.label, required this.controller});

  final String label;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(labelText: label),
        validator: (value) =>
            int.tryParse(value ?? '') == null ? 'Enter a number' : null,
      ),
    );
  }
}

class _SignInSection extends StatelessWidget {
  const _SignInSection({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        final isSigningIn = state is AuthSigningIn;
        final message = state is AuthSignedOut ? state.message : null;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (message != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            FilledButton(
              onPressed: isSigningIn ? null : onPressed,
              child: isSigningIn
                  ? const SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Sign in'),
            ),
          ],
        );
      },
    );
  }
}

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kot_pos/core/widgets/confirm_dialog.dart';
import 'package:kot_pos/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:material_ui/material_ui.dart';

class SignOutButton extends StatelessWidget {
  const SignOutButton({super.key});

  Future<void> _confirm(BuildContext context) async {
    final auth = context.read<AuthCubit>();
    final isConfirmed = await showConfirmDialog(
      context,
      title: 'Sign out?',
      message: 'The cart stays saved on this device.',
      confirmLabel: 'Sign out',
    );
    if (isConfirmed) await auth.signOut();
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Sign out',
      onPressed: () => _confirm(context),
      icon: const Icon(Icons.logout),
    );
  }
}

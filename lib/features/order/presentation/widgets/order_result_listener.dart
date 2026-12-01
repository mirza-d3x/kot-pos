import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:kot_pos/app/router/app_routes.dart';
import 'package:kot_pos/features/cart/presentation/cubit/cart_cubit.dart';
import 'package:kot_pos/features/order/presentation/cubit/order_cubit.dart';
import 'package:kot_pos/features/order/presentation/widgets/order_reply_dialog.dart';
import 'package:kot_pos/features/printing/domain/entities/kot_ticket.dart';
import 'package:kot_pos/features/printing/domain/usecases/print_kot.dart';
import 'package:kot_pos/features/printing/presentation/widgets/print_problem_dialog.dart';
import 'package:material_ui/material_ui.dart';

class OrderResultListener extends StatelessWidget {
  const OrderResultListener({required this.child, super.key});

  final Widget child;

  Future<void> _handle(BuildContext context, OrderState state) async {
    switch (state) {
      case OrderAccepted(:final message, :final ticket):
        await _completeOrder(context, message, ticket);
      case OrderRejected(:final message):
        await showOrderReplyDialog(context, isSuccess: false, message: message);
      case OrderIdle() || OrderSubmitting():
        break;
    }
  }

  Future<void> _completeOrder(
    BuildContext context,
    String message,
    KotTicket ticket,
  ) async {
    final printing = context.read<PrintKot>()(ticket);
    unawaited(HapticFeedback.mediumImpact());
    unawaited(context.read<CartCubit>().clear());

    await showOrderReplyDialog(context, isSuccess: true, message: message);
    final outcome = await printing;
    if (context.mounted) await _report(context, ticket, outcome);
    if (context.mounted) context.go(AppRoutes.categories);
  }

  Future<void> _report(
    BuildContext context,
    KotTicket ticket,
    PrintOutcome outcome,
  ) async {
    switch (outcome) {
      case TicketPrinted():
        _showSnackBar(context, 'Kitchen ticket sent to the printer.');
      case PrinterMissing():
        debugPrint(outcome.preview);
        _showSnackBar(
          context,
          'No printer connected. Ticket written to the log.',
          action: SnackBarAction(
            label: 'View ticket',
            onPressed: () => _resolve(context, ticket, outcome),
          ),
        );
      case PrintingFailed():
        debugPrint(outcome.preview);
        await _resolve(context, ticket, outcome);
    }
  }

  Future<void> _resolve(
    BuildContext context,
    KotTicket ticket,
    PrintProblem problem,
  ) async {
    if (!context.mounted) return;
    final action = await showPrintProblemDialog(context, problem);
    if (action != PrintDialogAction.choosePrinter || !context.mounted) return;

    await context.push(AppRoutes.printer);
    if (!context.mounted) return;
    final outcome = await context.read<PrintKot>()(ticket);
    if (context.mounted) await _report(context, ticket, outcome);
  }

  void _showSnackBar(
    BuildContext context,
    String message, {
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          action: action,
          persist: false,
          duration: const Duration(seconds: 6),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<OrderCubit, OrderState>(
      listener: _handle,
      child: child,
    );
  }
}

import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// Starea Loading.
class LoadingView extends StatelessWidget {
  final String? message;
  const LoadingView({super.key, this.message});

  @override
  Widget build(BuildContext context) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(color: AppColors.dark),
            if (message != null) ...[
              const SizedBox(height: 16),
              Text(message!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: AppColors.grey)),
            ],
          ],
        ),
      );
}

/// Starea Empty: nu există nimic de afișat.
class EmptyView extends StatelessWidget {
  final String message;
  final IconData icon;

  const EmptyView({
    super.key,
    this.message = 'Nu am găsit nimic',
    this.icon = Icons.search_off_rounded,
  });

  @override
  Widget build(BuildContext context) => _Message(icon: icon, text: message);
}

/// Starea Error, cu buton de reîncercare.
class ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorView({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) => _Message(
        icon: Icons.error_outline_rounded,
        text: message,
        action: FilledButton(
          onPressed: onRetry,
          style: FilledButton.styleFrom(backgroundColor: AppColors.dark),
          child: const Text('Reîncearcă'),
        ),
      );
}

class _Message extends StatelessWidget {
  final IconData icon;
  final String text;
  final Widget? action;

  const _Message({required this.icon, required this.text, this.action});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: AppColors.grey),
            const SizedBox(height: 12),
            Text(text,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 14, color: AppColors.textGrey)),
            if (action != null) ...[const SizedBox(height: 16), action!],
          ],
        ),
      ),
    );
  }
}

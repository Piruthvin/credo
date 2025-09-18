import 'package:flutter/material.dart';

class ModernCard extends StatelessWidget {
  final Widget child;
  final String? title;
  final IconData? icon;

  const ModernCard({super.key, required this.child, this.title, this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (title != null) ...[
              Row(
                children: [
                  if (icon != null) Icon(icon, color: Theme.of(context).colorScheme.primary),
                  if (icon != null) const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      title!,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
            child,
          ],
        ),
      ),
    );
  }
}
 

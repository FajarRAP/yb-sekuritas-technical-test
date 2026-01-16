import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/extensions.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
          style: context.textTheme.headlineMedium?.copyWith(fontWeight: .w600),
        ),
      ),
      body: Padding(
        padding: const .all(24.0),
        child: Column(
          crossAxisAlignment: .center,
          children: [
            // 1. Avatar
            Container(
              alignment: .center,
              decoration: BoxDecoration(
                shape: .circle,
                color: context.colorScheme.primaryContainer,
                border: .all(
                  color: context.colorScheme.primaryFixedDim,
                  width: 2,
                ),
              ),
              width: 100,
              height: 100,
              child: Text(
                'F',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: .w700,
                  color: context.colorScheme.primary,
                ),
              ),
            ),
            const Gap(24),
            // 2. User Info
            Text(
              'user.name',
              style: context.textTheme.headlineSmall?.copyWith(
                fontWeight: .w700,
              ),
              textAlign: .center,
            ),
            const Gap(8),
            Text(
              'user.email',
              style: context.textTheme.bodyLarge?.copyWith(
                color: Colors.grey.shade600,
              ),
              textAlign: .center,
            ),
            const Gap(8),
            Container(
              padding: const .symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: .circular(20),
              ),
              child: Text(
                'ID: user.id',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
              ),
            ),
            const Spacer(),
            // 3. Logout Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        onPressed: context.pop,
                        child: const Text('Cancel'),
                      ),
                      TextButton(
                        onPressed: () {
                          context.pop();
                        },
                        style: TextButton.styleFrom(
                          foregroundColor: context.colorScheme.error,
                        ),
                        child: const Text('Logout'),
                      ),
                    ],
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: context.colorScheme.error,
                  side: BorderSide(color: context.colorScheme.error),
                ),
                icon: const Icon(Icons.logout_rounded),
                label: const Text('Logout'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

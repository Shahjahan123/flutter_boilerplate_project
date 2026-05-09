import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:waitfree_tdm/core/theme/app_colors.dart';
import 'package:waitfree_tdm/core/providers/repository_providers.dart';
import 'package:waitfree_tdm/domain/entities/clinic.dart';
import 'package:waitfree_tdm/domain/entities/token.dart';

final clinicsProvider = FutureProvider((ref) => ref.read(clinicRepositoryProvider).getClinics());

final activeTokenProvider = StreamProvider.autoDispose((ref) {
  // Mock patient ID for demo
  return ref.read(tokenRepositoryProvider).watchTokensByClinicId('c1').map((tokens) {
     try {
       return tokens.firstWhere((t) => t.patientId == 'p1' && t.status != TokenStatus.completed && t.status != TokenStatus.skipped);
     } catch (_) {
       return null;
     }
  });
});

final queuePositionProvider = StreamProvider.family.autoDispose<int, String>((ref, clinicId) {
  return ref.read(tokenRepositoryProvider).watchTokensByClinicId(clinicId).map((tokens) {
    final myToken = tokens.firstWhere((t) => t.patientId == 'p1' && t.status == TokenStatus.waiting);
    final waitingAhead = tokens.where((t) => t.status == TokenStatus.waiting && t.number < myToken.number).length;
    return waitingAhead;
  });
});

class PatientHomeScreen extends ConsumerWidget {
  const PatientHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final clinicsFuture = ref.watch(clinicsProvider);
    final activeTokenAsync = ref.watch(activeTokenProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('WaitFree TDM'),
        actions: [
          IconButton(onPressed: () => context.go('/login'), icon: const Icon(Icons.logout)),
        ],
      ),
      body: Column(
        children: [
          activeTokenAsync.when(
            data: (token) => token != null ? _ActiveTokenCard(token: token) : const SizedBox.shrink(),
            loading: () => const SizedBox.shrink(),
            error: (_, __) => const SizedBox.shrink(),
          ),
          Expanded(
            child: clinicsFuture.when(
              data: (clinics) => ListView.builder(
                padding: const EdgeInsets.all(20),
                itemCount: clinics.length,
                itemBuilder: (context, index) => ClinicCard(clinic: clinics[index]),
              ),
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text('Error: $err')),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Opening QR Scanner... (Mocked: Scan successful)')),
          );
        },
        label: const Text('Check-in'),
        icon: const Icon(Icons.qr_code_scanner),
        backgroundColor: AppColors.primary,
      ),
    );
  }
}

class _ActiveTokenCard extends ConsumerWidget {
  final Token token;
  const _ActiveTokenCard({required this.token});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final positionAsync = ref.watch(queuePositionProvider(token.clinicId));

    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          const Text('YOUR ACTIVE TOKEN', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('#${token.number}', style: const TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold)),
                  Text(token.status == TokenStatus.called ? 'IT IS YOUR TURN!' : 'Waiting...', style: const TextStyle(color: Colors.white)),
                ],
              ),
              if (token.status == TokenStatus.waiting)
                Column(
                  children: [
                    positionAsync.when(
                      data: (pos) => Text('$pos', style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
                      loading: () => const CircularProgressIndicator(color: Colors.white),
                      error: (_, __) => const Text('?'),
                    ),
                    const Text('Ahead of you', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class ClinicCard extends StatelessWidget {
  final Clinic clinic;
  const ClinicCard({super.key, required this.clinic});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.accent,
                  child: const Icon(Icons.local_hospital, color: AppColors.primary),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(clinic.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      Text(clinic.address, style: const TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                StatusBadge(isOpen: clinic.isOpen),
              ],
            ),
            const Divider(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Current Wait', style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    Text('~ 45 mins', style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: const Size(120, 40)),
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) => BookingDialog(clinic: clinic),
                    );
                  },
                  child: const Text('Book Token'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class StatusBadge extends StatelessWidget {
  final bool isOpen;
  const StatusBadge({super.key, required this.isOpen});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isOpen ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        isOpen ? 'Open' : 'Closed',
        style: TextStyle(color: isOpen ? Colors.green : Colors.red, fontWeight: FontWeight.bold, fontSize: 12),
      ),
    );
  }
}

class BookingDialog extends ConsumerWidget {
  final Clinic clinic;
  const BookingDialog({super.key, required this.clinic});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AlertDialog(
      title: const Text('Book Token'),
      content: Text('Would you like to book a token for ${clinic.name}?'),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
        ElevatedButton(
          style: ElevatedButton.styleFrom(minimumSize: const Size(100, 40)),
          onPressed: () async {
             final token = await ref.read(tokenRepositoryProvider).bookToken(clinic.id, 'p1');
             Navigator.pop(context);
             ScaffoldMessenger.of(context).showSnackBar(
               SnackBar(content: Text('Successfully booked Token #${token.number}')),
             );
          },
          child: const Text('Confirm'),
        ),
      ],
    );
  }
}

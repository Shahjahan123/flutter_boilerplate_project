import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:waitfree_tdm/core/theme/app_colors.dart';
import 'package:waitfree_tdm/core/providers/repository_providers.dart';
import 'package:waitfree_tdm/domain/entities/token.dart';

final assistantTokensProvider = StreamProvider.family<List<Token>, String>((ref, clinicId) {
  return ref.read(tokenRepositoryProvider).watchTokensByClinicId(clinicId);
});

class AssistantDashboardScreen extends ConsumerWidget {
  const AssistantDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokensStream = ref.watch(assistantTokensProvider('c1'));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Clinic Queue'),
        actions: [
          IconButton(onPressed: () => context.go('/patient'), icon: const Icon(Icons.swap_horiz), tooltip: 'Switch to Patient'),
          IconButton(onPressed: () => context.go('/login'), icon: const Icon(Icons.logout)),
        ],
      ),
      body: tokensStream.when(
        data: (tokens) {
           final waitingTokens = tokens.where((t) => t.status == TokenStatus.waiting).toList();
           final calledToken = tokens.where((t) => t.status == TokenStatus.called).firstOrNull;

           return Column(
             children: [
               _NowCallingCard(token: calledToken),
               const Padding(
                 padding: EdgeInsets.all(20.0),
                 child: Row(
                   children: [
                     Text('Upcoming Queue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                   ],
                 ),
               ),
               Expanded(
                 child: ListView.builder(
                   padding: const EdgeInsets.symmetric(horizontal: 20),
                   itemCount: waitingTokens.length,
                   itemBuilder: (context, index) => _QueueItem(token: waitingTokens[index]),
                 ),
               ),
             ],
           );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}

class _NowCallingCard extends ConsumerWidget {
  final Token? token;
  const _NowCallingCard({this.token});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        children: [
          const Text('NOW CALLING', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold, letterSpacing: 2)),
          const SizedBox(height: 10),
          Text(token != null ? '#${token!.number}' : '--', style: const TextStyle(color: Colors.white, fontSize: 60, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(token != null ? 'Patient ID: ${token!.patientId}' : 'No patient called', style: const TextStyle(color: Colors.white)),
          const SizedBox(height: 20),
          if (token != null)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: AppColors.primary),
                  onPressed: () => ref.read(tokenRepositoryProvider).updateTokenStatus(token!.id, TokenStatus.completed),
                  child: const Text('Mark Done'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
                  onPressed: () => ref.read(tokenRepositoryProvider).updateTokenStatus(token!.id, TokenStatus.skipped),
                  child: const Text('Skip'),
                ),
              ],
            )
          else
            const Text('Tap "Call Next" from the queue below', style: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }
}

class _QueueItem extends ConsumerWidget {
  final Token token;
  const _QueueItem({required this.token});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: AppColors.accent, child: Text('#${token.number}', style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold))),
        title: Text('Patient ${token.patientId}'),
        subtitle: const Text('Waiting for 15 mins'),
        trailing: ElevatedButton(
          style: ElevatedButton.styleFrom(minimumSize: const Size(80, 36)),
          onPressed: () => ref.read(tokenRepositoryProvider).updateTokenStatus(token.id, TokenStatus.called),
          child: const Text('Call'),
        ),
      ),
    );
  }
}

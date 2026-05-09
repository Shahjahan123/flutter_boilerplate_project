import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:waitfree_tdm/core/theme/app_colors.dart';
import 'package:waitfree_tdm/core/providers/repository_providers.dart';

class DoctorDashboardScreen extends ConsumerWidget {
  const DoctorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Doctor Portal'),
        actions: [
          IconButton(onPressed: () => context.go('/patient'), icon: const Icon(Icons.swap_horiz), tooltip: 'Switch to Patient'),
          IconButton(onPressed: () => context.go('/login'), icon: const Icon(Icons.logout)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _DoctorProfileHeader(),
            const SizedBox(height: 30),
            const Text('Your Clinics', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const _ClinicManagementCard(),
            const SizedBox(height: 30),
            const Text('Clinic Analytics', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const _AnalyticsPlaceholder(),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
    );
  }
}

class _DoctorProfileHeader extends StatelessWidget {
  const _DoctorProfileHeader();
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
      child: const Row(
        children: [
          CircleAvatar(radius: 30, backgroundColor: AppColors.accent, child: Icon(Icons.person, size: 40, color: AppColors.primary)),
          SizedBox(width: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Dr. Smith', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              Text('Cardiologist', style: TextStyle(color: AppColors.textSecondary)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ClinicManagementCard extends StatelessWidget {
  const _ClinicManagementCard();
  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Column(
        children: [
          ListTile(
            title: const Text('City Health Clinic', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Assistant: John Assistant'),
            trailing: Switch(value: true, onChanged: (v) {}),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _ActionButton(icon: Icons.broadcast_on_home, label: 'Broadcast', onTap: () {}),
                _ActionButton(icon: Icons.person_add, label: 'Invite Staff', onTap: () {}),
                _ActionButton(icon: Icons.qr_code, label: 'Clinic QR', onTap: () {}),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _ActionButton({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(onPressed: onTap, icon: Icon(icon, color: AppColors.primary)),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

class _AnalyticsPlaceholder extends StatelessWidget {
  const _AnalyticsPlaceholder();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      width: double.infinity,
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.grey.shade200)),
      child: const Center(child: Text('Patient Traffic Analytics Chart', style: TextStyle(color: AppColors.textSecondary))),
    );
  }
}

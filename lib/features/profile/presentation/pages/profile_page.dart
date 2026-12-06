import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_event.dart';
import '../../../auth/presentation/bloc/auth_state.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is Unauthenticated) context.go('/login');
        },
        builder: (context, state) {
          final user = state is Authenticated ? state.user : null;
          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (user != null) ...[
                CircleAvatar(
                  radius: 40,
                  child: Text(
                    user.name[0].toUpperCase(),
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(user.email, textAlign: TextAlign.center),
                const SizedBox(height: 8),
                Center(
                  child: Chip(
                    avatar: Icon(
                      user.isAgronomist ? Icons.verified : Icons.agriculture,
                    ),
                    label: Text(user.isAgronomist ? 'Agronomis' : 'Petani'),
                  ),
                ),
              ],
              const Divider(height: 40),
              const Text(
                'Tentang TaniKu',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'TaniKu membantu petani memantau prakiraan cuaca 7 hari '
                'di kabupatennya, lengkap dengan saran kegiatan tani. '
                'Data cuaca dari Open-Meteo. Versi 1.0.0.',
              ),
              const Divider(height: 40),
              const Text(
                'Dibuat oleh',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.person),
                title: Text('Sofyan Agus Salim'),
                subtitle: Text('Peserta Bootcamp Flutter SanberCode'),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.email),
                title: Text('sofyan.agus18@gmail.com'),
              ),
              const ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.code),
                title: Text('github.com/newlighteagle'),
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () =>
                    context.read<AuthBloc>().add(LogoutRequested()),
                icon: const Icon(Icons.logout),
                label: const Text('Keluar'),
              ),
            ],
          );
        },
      ),
    );
  }
}

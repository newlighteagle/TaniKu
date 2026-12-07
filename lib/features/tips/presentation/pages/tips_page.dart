import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../injection.dart';
import '../bloc/tips_bloc.dart';
import '../bloc/tips_event.dart';
import '../bloc/tips_state.dart';

class TipsPage extends StatelessWidget {
  const TipsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<TipsBloc>()..add(TipsRequested()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Tips Budidaya')),
        body: BlocBuilder<TipsBloc, TipsState>(
          builder: (context, state) {
            switch (state) {
              case TipsLoading():
                return const Center(child: CircularProgressIndicator());
              case TipsError():
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(state.message, textAlign: TextAlign.center),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: () =>
                              context.read<TipsBloc>().add(TipsRequested()),
                          child: const Text('Coba lagi'),
                        ),
                      ],
                    ),
                  ),
                );
              case TipsLoaded():
                if (state.tips.isEmpty) {
                  return const Center(child: Text('Belum ada tips.'));
                }
                return ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: state.tips.length,
                  itemBuilder: (context, index) {
                    final tip = state.tips[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.eco),
                        title: Text(tip.title),
                        subtitle: Text(tip.category),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () =>
                            context.push('/home/tips/detail', extra: tip),
                      ),
                    );
                  },
                );
            }
          },
        ),
      ),
    );
  }
}

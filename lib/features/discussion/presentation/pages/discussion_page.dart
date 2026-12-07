import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/date_format.dart';
import '../../../../injection.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../bloc/questions_bloc.dart';
import '../bloc/questions_event.dart';
import '../bloc/questions_state.dart';

class DiscussionPage extends StatelessWidget {
  const DiscussionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<QuestionsBloc>()..add(QuestionsSubscribed()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Tanya Agronomis')),
        body: BlocConsumer<QuestionsBloc, QuestionsState>(
          listener: (context, state) {
            if (state is QuestionSendFailed) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          builder: (context, state) {
            switch (state) {
              case QuestionsLoading():
                return const Center(child: CircularProgressIndicator());
              case QuestionsError():
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(state.message, textAlign: TextAlign.center),
                  ),
                );
              case QuestionsLoaded():
                if (state.questions.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Belum ada pertanyaan.\n'
                        'Jadilah yang pertama bertanya!',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
                  itemCount: state.questions.length,
                  itemBuilder: (context, index) {
                    final question = state.questions[index];
                    return Card(
                      child: ListTile(
                        leading: const Icon(Icons.help_outline),
                        title: Text(
                          question.text,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        subtitle: Text(
                          '${question.authorName} · '
                          '${formatDateTime(question.createdAt)}',
                        ),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () =>
                            context.push('/discussion/detail', extra: question),
                      ),
                    );
                  },
                );
            }
          },
        ),
        floatingActionButton: Builder(
          builder: (context) => FloatingActionButton.extended(
            onPressed: () => _ask(context),
            icon: const Icon(Icons.edit),
            label: const Text('Tanya'),
          ),
        ),
      ),
    );
  }

  Future<void> _ask(BuildContext context) async {
    final authState = context.read<AuthBloc>().state;
    if (authState is! Authenticated) return;

    final text = await showDialog<String>(
      context: context,
      builder: (_) => const _AskDialog(),
    );
    if (text == null || !context.mounted) return;

    context.read<QuestionsBloc>().add(
      QuestionAsked(author: authState.user, text: text),
    );
  }
}

class _AskDialog extends StatefulWidget {
  const _AskDialog();

  @override
  State<_AskDialog> createState() => _AskDialogState();
}

class _AskDialogState extends State<_AskDialog> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    Navigator.of(context).pop(text);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Tanya agronomis'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        maxLines: 4,
        minLines: 2,
        decoration: const InputDecoration(
          hintText: 'Contoh: Daun cabai saya keriting, kenapa ya?',
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Batal'),
        ),
        FilledButton(onPressed: _submit, child: const Text('Kirim')),
      ],
    );
  }
}

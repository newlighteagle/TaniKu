import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/date_format.dart';
import '../../../../injection.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/question.dart';
import '../bloc/questions_bloc.dart';
import '../bloc/questions_event.dart';
import '../bloc/questions_state.dart';
import '../widgets/post_menu_button.dart';
import '../widgets/post_style.dart';
import '../widgets/post_text_dialog.dart';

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
                  itemBuilder: (context, index) =>
                      _QuestionCard(state.questions[index]),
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

    final text = await showPostTextDialog(
      context,
      title: 'Tanya agronomis',
      hintText: 'Contoh: Daun cabai saya keriting, kenapa ya?',
    );
    if (text == null || !context.mounted) return;

    context.read<QuestionsBloc>().add(
      QuestionAsked(author: authState.user, text: text),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard(this.question);

  final Question question;

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final isMine =
        authState is Authenticated && authState.user.uid == question.authorId;
    // Disimpan di variabel: SnackBar BATALKAN bisa ditekan setelah kartu ini
    // dibangun ulang, jadi jangan memanggil context.read di dalam callback.
    final bloc = context.read<QuestionsBloc>();

    return Card(
      child: ListTile(
        leading: const Icon(Icons.help_outline),
        title: Text(
          question.text,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: postTextStyle(context, isDeleted: question.isDeleted),
        ),
        subtitle: Text(
          '${question.authorName} · '
          '${formatDateTime(question.createdAt)}'
          '${postStatusLabel(isEdited: question.isEdited, isDeleted: question.isDeleted)}',
        ),
        trailing: isMine
            ? PostMenuButton(
                isDeleted: question.isDeleted,
                onEdit: () => _edit(context),
                onDelete: () => bloc.add(QuestionDeleted(question.id)),
                onRestore: () {
                  if (!bloc.isClosed) bloc.add(QuestionRestored(question.id));
                },
              )
            : const Icon(Icons.chevron_right),
        onTap: () => context.push('/discussion/detail', extra: question),
      ),
    );
  }

  Future<void> _edit(BuildContext context) async {
    final text = await showPostTextDialog(
      context,
      title: 'Edit pertanyaan',
      initialText: question.text,
      submitLabel: 'Simpan',
    );
    if (text == null || text == question.text || !context.mounted) return;

    context.read<QuestionsBloc>().add(
      QuestionEdited(questionId: question.id, text: text),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/date_format.dart';
import '../../../../injection.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../auth/presentation/bloc/auth_state.dart';
import '../../domain/entities/answer.dart';
import '../../domain/entities/question.dart';
import '../bloc/answers_bloc.dart';
import '../bloc/answers_event.dart';
import '../bloc/answers_state.dart';
import '../widgets/post_menu_button.dart';
import '../widgets/post_style.dart';
import '../widgets/post_text_dialog.dart';

class QuestionDetailPage extends StatelessWidget {
  const QuestionDetailPage({super.key, required this.question});

  final Question? question;

  @override
  Widget build(BuildContext context) {
    final question = this.question;
    if (question == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Pertanyaan')),
        body: const Center(child: Text('Pertanyaan tidak ditemukan.')),
      );
    }

    return BlocProvider(
      create: (_) => sl<AnswersBloc>()..add(AnswersSubscribed(question.id)),
      child: Scaffold(
        appBar: AppBar(title: const Text('Pertanyaan')),
        body: Column(
          children: [
            Expanded(
              child: BlocConsumer<AnswersBloc, AnswersState>(
                listener: (context, state) {
                  if (state is AnswerSendFailed) {
                    ScaffoldMessenger.of(context)
                        .showSnackBar(SnackBar(content: Text(state.message)));
                  }
                },
                builder: (context, state) {
                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Text(
                        question.text,
                        style:
                            const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ).merge(
                              postTextStyle(
                                context,
                                isDeleted: question.isDeleted,
                              ),
                            ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${question.authorName} · '
                        '${formatDateTime(question.createdAt)}'
                        '${postStatusLabel(isEdited: question.isEdited, isDeleted: question.isDeleted)}',
                      ),
                      const Divider(height: 32),
                      ..._buildAnswers(question.id, state),
                    ],
                  );
                },
              ),
            ),
            if (question.isDeleted)
              const SafeArea(
                top: false,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Pertanyaan ini sudah dihapus.'),
                ),
              )
            else
              _AnswerInput(questionId: question.id),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildAnswers(String questionId, AnswersState state) {
    switch (state) {
      case AnswersLoading():
        return const [Center(child: CircularProgressIndicator())];
      case AnswersError():
        return [Text(state.message)];
      case AnswersLoaded():
        if (state.answers.isEmpty) {
          return const [Text('Belum ada jawaban.')];
        }
        return [
          for (final answer in state.answers)
            _AnswerTile(questionId: questionId, answer: answer),
        ];
    }
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile({required this.questionId, required this.answer});

  final String questionId;
  final Answer answer;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    final authState = context.watch<AuthBloc>().state;
    final isMine =
        authState is Authenticated && authState.user.uid == answer.authorId;
    final bloc = context.read<AnswersBloc>();

    return Card(
      child: ListTile(
        leading: Icon(
          answer.isFromAgronomist ? Icons.verified : Icons.person,
          color: answer.isFromAgronomist ? color : null,
        ),
        title: Text(
          answer.text,
          style: postTextStyle(context, isDeleted: answer.isDeleted),
        ),
        subtitle: Text(
          '${answer.authorName}'
          '${answer.isFromAgronomist ? ' · Agronomis' : ''} · '
          '${formatDateTime(answer.createdAt)}'
          '${postStatusLabel(isEdited: answer.isEdited, isDeleted: answer.isDeleted)}',
        ),
        trailing: isMine
            ? PostMenuButton(
                isDeleted: answer.isDeleted,
                onEdit: () => _edit(context),
                onDelete: () => bloc.add(
                  AnswerDeleted(questionId: questionId, answerId: answer.id),
                ),
                onRestore: () {
                  if (bloc.isClosed) return;
                  bloc.add(
                    AnswerRestored(questionId: questionId, answerId: answer.id),
                  );
                },
              )
            : null,
      ),
    );
  }

  Future<void> _edit(BuildContext context) async {
    final text = await showPostTextDialog(
      context,
      title: 'Edit jawaban',
      initialText: answer.text,
      submitLabel: 'Simpan',
    );
    if (text == null || text == answer.text || !context.mounted) return;

    context.read<AnswersBloc>().add(
      AnswerEdited(questionId: questionId, answerId: answer.id, text: text),
    );
  }
}

class _AnswerInput extends StatefulWidget {
  const _AnswerInput({required this.questionId});

  final String questionId;

  @override
  State<_AnswerInput> createState() => _AnswerInputState();
}

class _AnswerInputState extends State<_AnswerInput> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send() {
    final text = _controller.text.trim();
    final authState = context.read<AuthBloc>().state;
    if (text.isEmpty || authState is! Authenticated) return;

    context.read<AnswersBloc>().add(
      AnswerAdded(
        questionId: widget.questionId,
        author: authState.user,
        text: text,
      ),
    );
    _controller.clear();
    FocusScope.of(context).unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                minLines: 1,
                maxLines: 3,
                decoration: const InputDecoration(hintText: 'Tulis jawaban...'),
              ),
            ),
            IconButton(
              onPressed: _send,
              icon: const Icon(Icons.send),
              tooltip: 'Kirim',
            ),
          ],
        ),
      ),
    );
  }
}

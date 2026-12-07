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
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${question.authorName} · '
                        '${formatDateTime(question.createdAt)}',
                      ),
                      const Divider(height: 32),
                      ..._buildAnswers(state),
                    ],
                  );
                },
              ),
            ),
            _AnswerInput(questionId: question.id),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildAnswers(AnswersState state) {
    switch (state) {
      case AnswersLoading():
        return const [Center(child: CircularProgressIndicator())];
      case AnswersError():
        return [Text(state.message)];
      case AnswersLoaded():
        if (state.answers.isEmpty) {
          return const [Text('Belum ada jawaban.')];
        }
        return [for (final answer in state.answers) _AnswerTile(answer)];
    }
  }
}

class _AnswerTile extends StatelessWidget {
  const _AnswerTile(this.answer);

  final Answer answer;

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;
    return Card(
      child: ListTile(
        leading: Icon(
          answer.isFromAgronomist ? Icons.verified : Icons.person,
          color: answer.isFromAgronomist ? color : null,
        ),
        title: Text(answer.text),
        subtitle: Text(
          '${answer.authorName}'
          '${answer.isFromAgronomist ? ' · Agronomis' : ''} · '
          '${formatDateTime(answer.createdAt)}',
        ),
      ),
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

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import 'features/auth/data/datasources/auth_remote_data_source.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/get_current_user.dart';
import 'features/auth/domain/usecases/login_user.dart';
import 'features/auth/domain/usecases/logout_user.dart';
import 'features/auth/domain/usecases/register_user.dart';
import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/discussion/data/datasources/discussion_remote_data_source.dart';
import 'features/discussion/data/repositories/discussion_repository_impl.dart';
import 'features/discussion/domain/repositories/discussion_repository.dart';
import 'features/discussion/domain/usecases/add_answer.dart';
import 'features/discussion/domain/usecases/ask_question.dart';
import 'features/discussion/domain/usecases/delete_answer.dart';
import 'features/discussion/domain/usecases/delete_question.dart';
import 'features/discussion/domain/usecases/edit_answer.dart';
import 'features/discussion/domain/usecases/edit_question.dart';
import 'features/discussion/domain/usecases/restore_answer.dart';
import 'features/discussion/domain/usecases/restore_question.dart';
import 'features/discussion/domain/usecases/watch_answers.dart';
import 'features/discussion/domain/usecases/watch_questions.dart';
import 'features/discussion/presentation/bloc/answers_bloc.dart';
import 'features/discussion/presentation/bloc/questions_bloc.dart';
import 'features/tips/data/datasources/tip_remote_data_source.dart';
import 'features/tips/data/repositories/tip_repository_impl.dart';
import 'features/tips/domain/repositories/tip_repository.dart';
import 'features/tips/domain/usecases/get_tips.dart';
import 'features/tips/presentation/bloc/tips_bloc.dart';
import 'features/weather/data/datasources/weather_remote_data_source.dart';
import 'features/weather/data/repositories/weather_repository_impl.dart';
import 'features/weather/domain/repositories/weather_repository.dart';
import 'features/weather/domain/usecases/get_forecast.dart';
import 'features/weather/presentation/bloc/weather_bloc.dart';

final sl = GetIt.instance;

void initDepedencies() {
  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  // Auth
  sl.registerLazySingleton(() => AuthRemoteDataSource(sl(), sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => RegisterUser(sl()));
  sl.registerLazySingleton(() => LoginUser(sl()));
  sl.registerLazySingleton(() => LogoutUser(sl()));
  sl.registerLazySingleton(() => GetCurrentUser(sl()));
  sl.registerFactory(
    () => AuthBloc(
      registerUser: sl(),
      loginUser: sl(),
      logoutUser: sl(),
      getCurrentUser: sl(),
    ),
  );

  // Cuaca
  sl.registerLazySingleton(
    () => Dio(BaseOptions(baseUrl: 'https://api.open-meteo.com/v1')),
  );
  sl.registerLazySingleton(() => WeatherRemoteDataSource(sl()));
  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => GetForecast(sl()));
  sl.registerFactory(() => WeatherBloc(sl()));

  // Tips
  sl.registerLazySingleton(() => TipRemoteDataSource(sl()));
  sl.registerLazySingleton<TipRepository>(() => TipRepositoryImpl(sl()));
  sl.registerLazySingleton(() => GetTips(sl()));
  sl.registerFactory(() => TipsBloc(sl()));

  // Diskusi
  sl.registerLazySingleton(() => DiscussionRemoteDataSource(sl()));
  sl.registerLazySingleton<DiscussionRepository>(
    () => DiscussionRepositoryImpl(sl()),
  );
  sl.registerLazySingleton(() => WatchQuestions(sl()));
  sl.registerLazySingleton(() => AskQuestion(sl()));
  sl.registerLazySingleton(() => WatchAnswers(sl()));
  sl.registerLazySingleton(() => AddAnswer(sl()));
  sl.registerLazySingleton(() => EditQuestion(sl()));
  sl.registerLazySingleton(() => DeleteQuestion(sl()));
  sl.registerLazySingleton(() => EditAnswer(sl()));
  sl.registerLazySingleton(() => DeleteAnswer(sl()));
  sl.registerLazySingleton(() => RestoreQuestion(sl()));
  sl.registerLazySingleton(() => RestoreAnswer(sl()));
  sl.registerFactory(
    () => QuestionsBloc(
      watchQuestions: sl(),
      askQuestion: sl(),
      editQuestion: sl(),
      deleteQuestion: sl(),
      restoreQuestion: sl(),
    ),
  );
  sl.registerFactory(
    () => AnswersBloc(
      watchAnswers: sl(),
      addAnswer: sl(),
      editAnswer: sl(),
      deleteAnswer: sl(),
      restoreAnswer: sl(),
    ),
  );
}

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:hero_gym/features/login/data/repos/auth_repo.dart';
import 'package:hero_gym/features/member/data/repos/member_repo.dart';
import 'package:hero_gym/features/member/data/repos/notification_repo.dart';
import 'package:hero_gym/core/service/flutter_local_notification_service.dart';
import 'package:hero_gym/core/service/notification_service.dart';
import 'package:hero_gym/core/service/subscription_cache.dart';
import 'package:hero_gym/features/admin/logic/admin_cubit.dart';
import 'package:hero_gym/features/member/domain/usecases/claim_member.dart';
import 'package:hero_gym/features/member/domain/usecases/execute_action.dart';
import 'package:hero_gym/features/member/domain/usecases/log_value_event.dart';
import 'package:hero_gym/features/member/domain/usecases/show_subscription.dart';
import 'package:hero_gym/features/member/domain/usecases/watch_member_actions.dart';
import 'package:hero_gym/features/login/logic/login_cubit.dart';
import 'package:hero_gym/features/sign_up/logic/sign_up_cubit.dart';
import 'package:hero_gym/features/member/logic/notification_cubit.dart';
import 'package:hero_gym/features/member/logic/subscription_cubit.dart';

final GetIt sl = GetIt.instance;

Future<void> setupInjector() async {
  final prefs = await SharedPreferences.getInstance();
  sl
    ..registerLazySingleton<AuthRepository>(
      () => FirebaseAuthRepository(FirebaseAuth.instance),
    )
    ..registerLazySingleton<MemberRepository>(
      () => FirebaseMemberRepository(FirebaseFirestore.instance),
    )
    ..registerLazySingleton<NotificationRepository>(
      () => FirebaseNotificationRepository(
        FirebaseMessaging.instance,
        FirebaseFirestore.instance,
      ),
    )
    ..registerLazySingleton<ClaimMember>(
      () => ClaimMember(sl<AuthRepository>(), sl<MemberRepository>()),
    )
    ..registerLazySingleton<ShowSubscription>(
      () => ShowSubscription(sl<MemberRepository>()),
    )
    ..registerLazySingleton<WatchMemberActions>(
      () => WatchMemberActions(sl<MemberRepository>()),
    )
    ..registerLazySingleton<ExecuteAction>(
      () => ExecuteAction(sl<MemberRepository>()),
    )
    ..registerLazySingleton<LogValueEvent>(
      () => LogValueEvent(sl<MemberRepository>()),
    )
    ..registerFactory<SubscriptionCubit>(
      () => SubscriptionCubit(sl<ShowSubscription>(), sl<SubscriptionCache>()),
    )
    ..registerFactory<LoginCubit>(() => LoginCubit(sl<AuthRepository>()))
    ..registerFactory<SignUpCubit>(() => SignUpCubit(sl<AuthRepository>()))
    ..registerLazySingleton<LocalNotificationService>(
      FlutterLocalNotificationService.new,
    )
    ..registerLazySingleton<SubscriptionCache>(() => SubscriptionCache(prefs))
    ..registerFactory<NotificationCubit>(
      () => NotificationCubit(
        sl<NotificationRepository>(),
        sl<LocalNotificationService>(),
      ),
    )
    ..registerFactory<AdminCubit>(
      () => AdminCubit(sl<MemberRepository>(), sl<AuthRepository>()),
    );
}

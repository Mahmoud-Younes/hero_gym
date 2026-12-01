import 'package:hero_gym/features/member/data/repos/member_repo.dart';
import 'package:hero_gym/features/member/data/models/member.dart';
import 'package:hero_gym/features/member/data/models/service.dart';
import 'package:hero_gym/features/member/data/models/subscription.dart';

class SubscriptionView {
  final Member? member;
  final Subscription? subscription;
  final List<Service> services;

  const SubscriptionView({
    this.member,
    this.subscription,
    this.services = const [],
  });
}

class ShowSubscription {
  final MemberRepository _repository;

  const ShowSubscription(this._repository);

  Stream<SubscriptionView> call(String uid) async* {
    await for (final member in _repository.watchMember(uid)) {
      if (member == null) {
        yield const SubscriptionView();
        continue;
      }
      final subscription = await _repository.watchSubscription(member.id).first;
      final services = await _repository.watchServices().first;
      yield SubscriptionView(
        member: member,
        subscription: subscription,
        services: services,
      );
    }
  }
}

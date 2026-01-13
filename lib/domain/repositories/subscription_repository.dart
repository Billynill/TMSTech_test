import '../models/subscription_type.dart';

abstract class SubscriptionRepository {
  Future<bool> hasSubscription();
  Future<SubscriptionType?> getSubscriptionType();
  Future<void> saveSubscription(SubscriptionType type);
  Future<void> cancelSubscription();
}

import 'package:shared_preferences/shared_preferences.dart';
import '../../domain/models/subscription_type.dart';
import '../../domain/repositories/subscription_repository.dart';

class SubscriptionRepositoryImpl implements SubscriptionRepository {
  static const String _subscriptionKey = 'has_subscription';
  static const String _subscriptionTypeKey = 'subscription_type';

  @override
  Future<bool> hasSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_subscriptionKey) ?? false;
  }

  @override
  Future<SubscriptionType?> getSubscriptionType() async {
    final prefs = await SharedPreferences.getInstance();
    final typeString = prefs.getString(_subscriptionTypeKey);
    return SubscriptionTypeExtension.fromStorageString(typeString);
  }

  @override
  Future<void> saveSubscription(SubscriptionType type) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_subscriptionKey, true);
    await prefs.setString(_subscriptionTypeKey, type.toStorageString());
  }

  @override
  Future<void> cancelSubscription() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_subscriptionKey, false);
    await prefs.remove(_subscriptionTypeKey);
  }
}

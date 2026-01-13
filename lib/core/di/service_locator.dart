import '../../domain/repositories/subscription_repository.dart';
import '../../domain/repositories/content_repository.dart';
import '../../data/repositories/subscription_repository_impl.dart';
import '../../data/repositories/content_repository_impl.dart';

class ServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();
  factory ServiceLocator() => _instance;
  ServiceLocator._internal();

  late final SubscriptionRepository _subscriptionRepository;
  late final ContentRepository _contentRepository;

  void init() {
    _subscriptionRepository = SubscriptionRepositoryImpl();
    _contentRepository = ContentRepositoryImpl();
  }

  SubscriptionRepository get subscriptionRepository => _subscriptionRepository;
  ContentRepository get contentRepository => _contentRepository;
}

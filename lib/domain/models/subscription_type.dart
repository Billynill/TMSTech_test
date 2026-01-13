enum SubscriptionType { month, year }

extension SubscriptionTypeExtension on SubscriptionType {
  String get displayName {
    switch (this) {
      case SubscriptionType.month:
        return 'Месяц';
      case SubscriptionType.year:
        return 'Год';
    }
  }

  String get price {
    switch (this) {
      case SubscriptionType.month:
        return '299 ₽';
      case SubscriptionType.year:
        return '1990 ₽';
    }
  }

  String get period {
    switch (this) {
      case SubscriptionType.month:
        return '/месяц';
      case SubscriptionType.year:
        return '/год';
    }
  }

  String get discount {
    switch (this) {
      case SubscriptionType.month:
        return '';
      case SubscriptionType.year:
        return 'Скидка 45%';
    }
  }

  bool get isPopular {
    switch (this) {
      case SubscriptionType.month:
        return false;
      case SubscriptionType.year:
        return true;
    }
  }

  String toStorageString() {
    switch (this) {
      case SubscriptionType.month:
        return 'month';
      case SubscriptionType.year:
        return 'year';
    }
  }

  static SubscriptionType? fromStorageString(String? value) {
    switch (value) {
      case 'month':
        return SubscriptionType.month;
      case 'year':
        return SubscriptionType.year;
      default:
        return null;
    }
  }
}

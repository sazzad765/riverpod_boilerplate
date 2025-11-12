extension PriceExtension on String {
  String get getCurrencySign {
    const currencySymbols = {
      'USD': '\$',
      'EUR': '€',
      'GBP': '£',
      'OMR': '﷼',
      'BDT': '৳',
      'INR': '₹',
      'JPY': '¥',
      'SAR': '﷼',
      'AED': 'د.إ',
      'PKR': '₨',
    };

    return currencySymbols[toUpperCase()] ?? '﷼';
  }
}

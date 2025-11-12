extension PriceExtension on num {
  double discountPrice({required int percent, required int maxDiscount}) {
    double discount = this * (percent / 100);

    if (discount > maxDiscount) {
      discount = maxDiscount.toDouble();
    }

    double discountedPrice = this - discount;

    if (discountedPrice < 0) discountedPrice = 0;

    return discountedPrice;
  }
}

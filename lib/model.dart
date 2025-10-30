class CategoryModel {
  final String name;
  final String image;

  CategoryModel({
    required this.name,
    required this.image,
  });
}

class ProductModel {
  final String name;
  final String image;
  final String rate;
  final String rateCount;
  final String price;

  ProductModel({
    required this.name,
    required this.image,
    required this.rate,
    required this.rateCount,
    required this.price,
  });

  // 🔹 Add equality so contains() and remove() work properly
  /*@override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ProductModel &&
        other.name == name &&
        other.image == image &&
        other.rate == rate &&
        other.rateCount == rateCount &&
        other.price == price;
  }

  @override
  int get hashCode {
    return name.hashCode ^
        image.hashCode ^
        rate.hashCode ^
        rateCount.hashCode ^
        price.hashCode;
  } */
}

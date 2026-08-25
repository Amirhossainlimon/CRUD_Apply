class ProductModel {
  String? id;
  String? productName;
  int? productCode;
  String? img;
  int? qty;
  int? unitPrice;
  int? totalPrice;

  ProductModel({
    this.id,
    this.productName,
    this.productCode,
    this.img,
    this.qty,
    this.unitPrice,
    this.totalPrice,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'],
      productName: json['ProductName'],
      productCode: json['ProductCode'] is int
          ? json['ProductCode']
          : int.tryParse(json['ProductCode'].toString()),
      img: json['Img'],
      qty: json['Qty'] is int
          ? json['Qty']
          : int.tryParse(json['Qty'].toString()),
      unitPrice: json['UnitPrice'] is int
          ? json['UnitPrice']
          : int.tryParse(json['UnitPrice'].toString()),
      totalPrice: json['TotalPrice'] is int
          ? json['TotalPrice']
          : int.tryParse(json['TotalPrice'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "ProductName": productName,
      "ProductCode": productCode,
      "Img": img,
      "Qty": qty,
      "UnitPrice": unitPrice,
      "TotalPrice": totalPrice,
    };
  }
}
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'product.dart';

class ProductMapper extends ClassMapperBase<Product> {
  ProductMapper._();

  static ProductMapper? _instance;
  static ProductMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ProductMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'Product';

  static int _$productId(Product v) => v.productId;
  static const Field<Product, int> _f$productId = Field(
    'productId',
    _$productId,
  );
  static String _$title(Product v) => v.title;
  static const Field<Product, String> _f$title = Field('title', _$title);
  static String _$price(Product v) => v.price;
  static const Field<Product, String> _f$price = Field('price', _$price);
  static double _$numPrice(Product v) => v.numPrice;
  static const Field<Product, double> _f$numPrice = Field(
    'numPrice',
    _$numPrice,
  );
  static String _$imageUrl(Product v) => v.imageUrl;
  static const Field<Product, String> _f$imageUrl = Field(
    'imageUrl',
    _$imageUrl,
  );

  @override
  final MappableFields<Product> fields = const {
    #productId: _f$productId,
    #title: _f$title,
    #price: _f$price,
    #numPrice: _f$numPrice,
    #imageUrl: _f$imageUrl,
  };

  static Product _instantiate(DecodingData data) {
    return Product(
      productId: data.dec(_f$productId),
      title: data.dec(_f$title),
      price: data.dec(_f$price),
      numPrice: data.dec(_f$numPrice),
      imageUrl: data.dec(_f$imageUrl),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static Product fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<Product>(map);
  }

  static Product fromJson(String json) {
    return ensureInitialized().decodeJson<Product>(json);
  }
}

mixin ProductMappable {
  String toJson() {
    return ProductMapper.ensureInitialized().encodeJson<Product>(
      this as Product,
    );
  }

  Map<String, dynamic> toMap() {
    return ProductMapper.ensureInitialized().encodeMap<Product>(
      this as Product,
    );
  }

  ProductCopyWith<Product, Product, Product> get copyWith =>
      _ProductCopyWithImpl<Product, Product>(
        this as Product,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ProductMapper.ensureInitialized().stringifyValue(this as Product);
  }

  @override
  bool operator ==(Object other) {
    return ProductMapper.ensureInitialized().equalsValue(
      this as Product,
      other,
    );
  }

  @override
  int get hashCode {
    return ProductMapper.ensureInitialized().hashValue(this as Product);
  }
}

extension ProductValueCopy<$R, $Out> on ObjectCopyWith<$R, Product, $Out> {
  ProductCopyWith<$R, Product, $Out> get $asProduct =>
      $base.as((v, t, t2) => _ProductCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ProductCopyWith<$R, $In extends Product, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    int? productId,
    String? title,
    String? price,
    double? numPrice,
    String? imageUrl,
  });
  ProductCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t);
}

class _ProductCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, Product, $Out>
    implements ProductCopyWith<$R, Product, $Out> {
  _ProductCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<Product> $mapper =
      ProductMapper.ensureInitialized();
  @override
  $R call({
    int? productId,
    String? title,
    String? price,
    double? numPrice,
    String? imageUrl,
  }) => $apply(
    FieldCopyWithData({
      if (productId != null) #productId: productId,
      if (title != null) #title: title,
      if (price != null) #price: price,
      if (numPrice != null) #numPrice: numPrice,
      if (imageUrl != null) #imageUrl: imageUrl,
    }),
  );
  @override
  Product $make(CopyWithData data) => Product(
    productId: data.get(#productId, or: $value.productId),
    title: data.get(#title, or: $value.title),
    price: data.get(#price, or: $value.price),
    numPrice: data.get(#numPrice, or: $value.numPrice),
    imageUrl: data.get(#imageUrl, or: $value.imageUrl),
  );

  @override
  ProductCopyWith<$R2, Product, $Out2> $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _ProductCopyWithImpl<$R2, $Out2>($value, $cast, t);
}


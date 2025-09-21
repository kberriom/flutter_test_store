// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'product_api_model.dart';

class ProductApiModelMapper extends ClassMapperBase<ProductApiModel> {
  ProductApiModelMapper._();

  static ProductApiModelMapper? _instance;
  static ProductApiModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ProductApiModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ProductApiModel';

  static int _$id(ProductApiModel v) => v.id;
  static const Field<ProductApiModel, int> _f$id = Field('id', _$id);
  static String _$title(ProductApiModel v) => v.title;
  static const Field<ProductApiModel, String> _f$title = Field(
    'title',
    _$title,
  );
  static double _$price(ProductApiModel v) => v.price;
  static const Field<ProductApiModel, double> _f$price = Field(
    'price',
    _$price,
  );
  static String _$description(ProductApiModel v) => v.description;
  static const Field<ProductApiModel, String> _f$description = Field(
    'description',
    _$description,
  );
  static String _$category(ProductApiModel v) => v.category;
  static const Field<ProductApiModel, String> _f$category = Field(
    'category',
    _$category,
  );
  static String _$image(ProductApiModel v) => v.image;
  static const Field<ProductApiModel, String> _f$image = Field(
    'image',
    _$image,
  );

  @override
  final MappableFields<ProductApiModel> fields = const {
    #id: _f$id,
    #title: _f$title,
    #price: _f$price,
    #description: _f$description,
    #category: _f$category,
    #image: _f$image,
  };

  static ProductApiModel _instantiate(DecodingData data) {
    return ProductApiModel(
      id: data.dec(_f$id),
      title: data.dec(_f$title),
      price: data.dec(_f$price),
      description: data.dec(_f$description),
      category: data.dec(_f$category),
      image: data.dec(_f$image),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ProductApiModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ProductApiModel>(map);
  }

  static ProductApiModel fromJson(String json) {
    return ensureInitialized().decodeJson<ProductApiModel>(json);
  }
}

mixin ProductApiModelMappable {
  String toJson() {
    return ProductApiModelMapper.ensureInitialized()
        .encodeJson<ProductApiModel>(this as ProductApiModel);
  }

  Map<String, dynamic> toMap() {
    return ProductApiModelMapper.ensureInitialized().encodeMap<ProductApiModel>(
      this as ProductApiModel,
    );
  }

  ProductApiModelCopyWith<ProductApiModel, ProductApiModel, ProductApiModel>
  get copyWith =>
      _ProductApiModelCopyWithImpl<ProductApiModel, ProductApiModel>(
        this as ProductApiModel,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return ProductApiModelMapper.ensureInitialized().stringifyValue(
      this as ProductApiModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ProductApiModelMapper.ensureInitialized().equalsValue(
      this as ProductApiModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ProductApiModelMapper.ensureInitialized().hashValue(
      this as ProductApiModel,
    );
  }
}

extension ProductApiModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ProductApiModel, $Out> {
  ProductApiModelCopyWith<$R, ProductApiModel, $Out> get $asProductApiModel =>
      $base.as((v, t, t2) => _ProductApiModelCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class ProductApiModelCopyWith<$R, $In extends ProductApiModel, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({
    int? id,
    String? title,
    double? price,
    String? description,
    String? category,
    String? image,
  });
  ProductApiModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _ProductApiModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ProductApiModel, $Out>
    implements ProductApiModelCopyWith<$R, ProductApiModel, $Out> {
  _ProductApiModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ProductApiModel> $mapper =
      ProductApiModelMapper.ensureInitialized();
  @override
  $R call({
    int? id,
    String? title,
    double? price,
    String? description,
    String? category,
    String? image,
  }) => $apply(
    FieldCopyWithData({
      if (id != null) #id: id,
      if (title != null) #title: title,
      if (price != null) #price: price,
      if (description != null) #description: description,
      if (category != null) #category: category,
      if (image != null) #image: image,
    }),
  );
  @override
  ProductApiModel $make(CopyWithData data) => ProductApiModel(
    id: data.get(#id, or: $value.id),
    title: data.get(#title, or: $value.title),
    price: data.get(#price, or: $value.price),
    description: data.get(#description, or: $value.description),
    category: data.get(#category, or: $value.category),
    image: data.get(#image, or: $value.image),
  );

  @override
  ProductApiModelCopyWith<$R2, ProductApiModel, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _ProductApiModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}


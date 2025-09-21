// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'product_rating_api_model.dart';

class ProductRatingApiModelMapper
    extends ClassMapperBase<ProductRatingApiModel> {
  ProductRatingApiModelMapper._();

  static ProductRatingApiModelMapper? _instance;
  static ProductRatingApiModelMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = ProductRatingApiModelMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'ProductRatingApiModel';

  static double _$rate(ProductRatingApiModel v) => v.rate;
  static const Field<ProductRatingApiModel, double> _f$rate = Field(
    'rate',
    _$rate,
  );
  static int _$count(ProductRatingApiModel v) => v.count;
  static const Field<ProductRatingApiModel, int> _f$count = Field(
    'count',
    _$count,
  );

  @override
  final MappableFields<ProductRatingApiModel> fields = const {
    #rate: _f$rate,
    #count: _f$count,
  };

  static ProductRatingApiModel _instantiate(DecodingData data) {
    return ProductRatingApiModel(
      rate: data.dec(_f$rate),
      count: data.dec(_f$count),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static ProductRatingApiModel fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<ProductRatingApiModel>(map);
  }

  static ProductRatingApiModel fromJson(String json) {
    return ensureInitialized().decodeJson<ProductRatingApiModel>(json);
  }
}

mixin ProductRatingApiModelMappable {
  String toJson() {
    return ProductRatingApiModelMapper.ensureInitialized()
        .encodeJson<ProductRatingApiModel>(this as ProductRatingApiModel);
  }

  Map<String, dynamic> toMap() {
    return ProductRatingApiModelMapper.ensureInitialized()
        .encodeMap<ProductRatingApiModel>(this as ProductRatingApiModel);
  }

  ProductRatingApiModelCopyWith<
    ProductRatingApiModel,
    ProductRatingApiModel,
    ProductRatingApiModel
  >
  get copyWith =>
      _ProductRatingApiModelCopyWithImpl<
        ProductRatingApiModel,
        ProductRatingApiModel
      >(this as ProductRatingApiModel, $identity, $identity);
  @override
  String toString() {
    return ProductRatingApiModelMapper.ensureInitialized().stringifyValue(
      this as ProductRatingApiModel,
    );
  }

  @override
  bool operator ==(Object other) {
    return ProductRatingApiModelMapper.ensureInitialized().equalsValue(
      this as ProductRatingApiModel,
      other,
    );
  }

  @override
  int get hashCode {
    return ProductRatingApiModelMapper.ensureInitialized().hashValue(
      this as ProductRatingApiModel,
    );
  }
}

extension ProductRatingApiModelValueCopy<$R, $Out>
    on ObjectCopyWith<$R, ProductRatingApiModel, $Out> {
  ProductRatingApiModelCopyWith<$R, ProductRatingApiModel, $Out>
  get $asProductRatingApiModel => $base.as(
    (v, t, t2) => _ProductRatingApiModelCopyWithImpl<$R, $Out>(v, t, t2),
  );
}

abstract class ProductRatingApiModelCopyWith<
  $R,
  $In extends ProductRatingApiModel,
  $Out
>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({double? rate, int? count});
  ProductRatingApiModelCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _ProductRatingApiModelCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, ProductRatingApiModel, $Out>
    implements ProductRatingApiModelCopyWith<$R, ProductRatingApiModel, $Out> {
  _ProductRatingApiModelCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<ProductRatingApiModel> $mapper =
      ProductRatingApiModelMapper.ensureInitialized();
  @override
  $R call({double? rate, int? count}) => $apply(
    FieldCopyWithData({
      if (rate != null) #rate: rate,
      if (count != null) #count: count,
    }),
  );
  @override
  ProductRatingApiModel $make(CopyWithData data) => ProductRatingApiModel(
    rate: data.get(#rate, or: $value.rate),
    count: data.get(#count, or: $value.count),
  );

  @override
  ProductRatingApiModelCopyWith<$R2, ProductRatingApiModel, $Out2>
  $chain<$R2, $Out2>(Then<$Out2, $R2> t) =>
      _ProductRatingApiModelCopyWithImpl<$R2, $Out2>($value, $cast, t);
}


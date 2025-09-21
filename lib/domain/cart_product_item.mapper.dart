// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
// ignore_for_file: type=lint
// ignore_for_file: unused_element, unnecessary_cast, override_on_non_overriding_member
// ignore_for_file: strict_raw_type, inference_failure_on_untyped_parameter

part of 'cart_product_item.dart';

class CartProductItemMapper extends ClassMapperBase<CartProductItem> {
  CartProductItemMapper._();

  static CartProductItemMapper? _instance;
  static CartProductItemMapper ensureInitialized() {
    if (_instance == null) {
      MapperContainer.globals.use(_instance = CartProductItemMapper._());
    }
    return _instance!;
  }

  @override
  final String id = 'CartProductItem';

  static int _$productId(CartProductItem v) => v.productId;
  static const Field<CartProductItem, int> _f$productId = Field(
    'productId',
    _$productId,
  );
  static int _$count(CartProductItem v) => v.count;
  static const Field<CartProductItem, int> _f$count = Field('count', _$count);
  static int _$hashCode(CartProductItem v) => v.hashCode;
  static const Field<CartProductItem, int> _f$hashCode = Field(
    'hashCode',
    _$hashCode,
    mode: FieldMode.member,
  );

  @override
  final MappableFields<CartProductItem> fields = const {
    #productId: _f$productId,
    #count: _f$count,
    #hashCode: _f$hashCode,
  };

  static CartProductItem _instantiate(DecodingData data) {
    return CartProductItem(
      productId: data.dec(_f$productId),
      count: data.dec(_f$count),
    );
  }

  @override
  final Function instantiate = _instantiate;

  static CartProductItem fromMap(Map<String, dynamic> map) {
    return ensureInitialized().decodeMap<CartProductItem>(map);
  }

  static CartProductItem fromJson(String json) {
    return ensureInitialized().decodeJson<CartProductItem>(json);
  }
}

mixin CartProductItemMappable {
  String toJson() {
    return CartProductItemMapper.ensureInitialized()
        .encodeJson<CartProductItem>(this as CartProductItem);
  }

  Map<String, dynamic> toMap() {
    return CartProductItemMapper.ensureInitialized().encodeMap<CartProductItem>(
      this as CartProductItem,
    );
  }

  CartProductItemCopyWith<CartProductItem, CartProductItem, CartProductItem>
  get copyWith =>
      _CartProductItemCopyWithImpl<CartProductItem, CartProductItem>(
        this as CartProductItem,
        $identity,
        $identity,
      );
  @override
  String toString() {
    return CartProductItemMapper.ensureInitialized().stringifyValue(
      this as CartProductItem,
    );
  }

  @override
  bool operator ==(Object other) {
    return CartProductItemMapper.ensureInitialized().equalsValue(
      this as CartProductItem,
      other,
    );
  }

  @override
  int get hashCode {
    return CartProductItemMapper.ensureInitialized().hashValue(
      this as CartProductItem,
    );
  }
}

extension CartProductItemValueCopy<$R, $Out>
    on ObjectCopyWith<$R, CartProductItem, $Out> {
  CartProductItemCopyWith<$R, CartProductItem, $Out> get $asCartProductItem =>
      $base.as((v, t, t2) => _CartProductItemCopyWithImpl<$R, $Out>(v, t, t2));
}

abstract class CartProductItemCopyWith<$R, $In extends CartProductItem, $Out>
    implements ClassCopyWith<$R, $In, $Out> {
  $R call({int? productId, int? count});
  CartProductItemCopyWith<$R2, $In, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  );
}

class _CartProductItemCopyWithImpl<$R, $Out>
    extends ClassCopyWithBase<$R, CartProductItem, $Out>
    implements CartProductItemCopyWith<$R, CartProductItem, $Out> {
  _CartProductItemCopyWithImpl(super.value, super.then, super.then2);

  @override
  late final ClassMapperBase<CartProductItem> $mapper =
      CartProductItemMapper.ensureInitialized();
  @override
  $R call({int? productId, int? count}) => $apply(
    FieldCopyWithData({
      if (productId != null) #productId: productId,
      if (count != null) #count: count,
    }),
  );
  @override
  CartProductItem $make(CopyWithData data) => CartProductItem(
    productId: data.get(#productId, or: $value.productId),
    count: data.get(#count, or: $value.count),
  );

  @override
  CartProductItemCopyWith<$R2, CartProductItem, $Out2> $chain<$R2, $Out2>(
    Then<$Out2, $R2> t,
  ) => _CartProductItemCopyWithImpl<$R2, $Out2>($value, $cast, t);
}


import 'product.dart';
import 'cart_product_item.dart';

void initDomainMappers() {
  CartProductItemMapper.ensureInitialized();
  ProductMapper.ensureInitialized();
}

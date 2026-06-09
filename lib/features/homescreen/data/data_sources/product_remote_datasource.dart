import 'package:product_webapp/core/error/exception.dart';
import 'package:product_webapp/features/homescreen/data/model/product_category_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class ProductRemoteDatasource {
  Future<List<ProductCategoryModel>> getProductCategories();

  Future<void> updateProductFav({
    required String productId,
    required bool isFav,
  });
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  final SupabaseClient supabaseClient;

  ProductRemoteDatasourceImpl(this.supabaseClient);

  @override
  Future<List<ProductCategoryModel>> getProductCategories() async {
    try {
      final response = await supabaseClient
          .from('product_categories')
          .select('product_category_id, product_category, products(*)');

      return (response as List).map(
            (json) => ProductCategoryModel.fromJson(
              json as Map<String, dynamic>,
            ),
          )
          .toList();
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> updateProductFav({
    required String productId,
    required bool isFav,
  }) async {
    try {
      final response = await supabaseClient
          .from('products')
          .update({'product_isFav': isFav})
          .eq('id', productId)
          .select('id');

      if (response.isEmpty) {
        throw ServerException(
          'Favorite not saved. Add an UPDATE policy on products in Supabase RLS.',
        );
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

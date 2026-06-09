import 'package:flutter/material.dart';
import 'package:product_webapp/core/error/exception.dart';
import 'package:product_webapp/features/cart/data/model/cart_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract interface class CartRemoteDataSource {
  Future<CartModel> addCart({
    required String productId,
    required String userId,
    required int quantity,
  });

  Future<List<CartModel>> getCart({required String userId});

  Future<void> deleteCartItem({required String cartId});

  Future<CartModel> updateCartQuantity({
    required String cartId,
    required int quantity,
  });
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {
  final SupabaseClient supabaseClient;

  CartRemoteDataSourceImpl(this.supabaseClient);

  @override
  Future<CartModel> addCart({
    required String productId,
    required String userId,
    required int quantity,
  }) async {
    try {
      final response = await supabaseClient
          .from('cart')
          .insert({
            'user_id': userId,
            'product_id': productId,
            'quantity': quantity,
          })
          .select()
          .single();

      return CartModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<List<CartModel>> getCart({required String userId}) async {
    try {
      final response = await supabaseClient
          .from('cart')
          .select('*, products(product_name, product_image_url, price)')
          .eq('user_id', userId);

      return (response as List)
          .map((json) => CartModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.toString())));
      throw ServerException(e.toString());
    }
  }

  @override
  Future<void> deleteCartItem({required String cartId}) async {
    try {
      final response = await supabaseClient
          .from('cart')
          .delete()
          .eq('id', cartId)
          .select('id');

      if (response.isEmpty) {
        throw ServerException('Failed to remove item from cart.');
      }
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  @override
  Future<CartModel> updateCartQuantity({
    required String cartId,
    required int quantity,
  }) async {
    try {
      final response = await supabaseClient
          .from('cart')
          .update({'quantity': quantity})
          .eq('id', cartId)
          .select()
          .single();

      return CartModel.fromJson(response);
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}

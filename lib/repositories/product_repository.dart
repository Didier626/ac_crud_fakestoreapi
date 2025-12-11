import '../models/product.dart';
import '../services/api_service.dart';

class ProductRepository {
  final ApiService _apiService = ApiService();

  // Obtener todos los productos
  Future<List<Product>> getAllProducts() async {
    try {
      final data = await _apiService.getProducts();
      return data.map((json) => Product.fromJson(json as Map<String, dynamic>)).toList();
    } catch (e) {
      throw Exception('Error al obtener productos: $e');
    }
  }

  // Obtener un producto por ID
  Future<Product> getProductById(int id) async {
    try {
      final data = await _apiService.getProduct(id);
      return Product.fromJson(data);
    } catch (e) {
      throw Exception('Error al obtener producto: $e');
    }
  }

  // Crear un nuevo producto
  Future<Product> createProduct(Product product) async {
    try {
      final data = await _apiService.createProduct(product.toJson());
      return Product.fromJson(data);
    } catch (e) {
      throw Exception('Error al crear producto: $e');
    }
  }

  // Actualizar un producto
  Future<Product> updateProduct(Product product) async {
    if (product.id == null) {
      throw Exception('El producto debe tener un ID para actualizar');
    }
    try {
      final data = await _apiService.updateProduct(product.id!, product.toJson());
      return Product.fromJson(data);
    } catch (e) {
      throw Exception('Error al actualizar producto: $e');
    }
  }

  // Eliminar un producto
  Future<bool> deleteProduct(int id) async {
    try {
      return await _apiService.deleteProduct(id);
    } catch (e) {
      throw Exception('Error al eliminar producto: $e');
    }
  }
}


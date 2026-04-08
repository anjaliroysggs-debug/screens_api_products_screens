import 'package:flutter/material.dart';
import 'api_services_handler.dart';
import 'model_screen.dart';

class ProductDetailScreen extends StatefulWidget {
  final int productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends State<ProductDetailScreen> {

  final ApiService apiService = ApiService();
  ProductModel? product;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadProduct();
  }

  Future<void> loadProduct() async {
    try {
      final data =
      await apiService.getProductById(widget.productId);
      if (mounted) {
        setState(() {
          product = data;
          isLoading = false;
        });
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Product Details",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Colors.purpleAccent],
            ),
          ),
        ),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            // 🖼 IMAGE CARD
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(0.1),
                    blurRadius: 10,
                  )
                ],
              ),
              child: Padding(
                padding:
                const EdgeInsets.all(20),
                child: Image.network(
                  product!.image,
                  fit: BoxFit.contain,
                ),
              ),
            ),

            const SizedBox(height: 25),

            // 🏷 TITLE
            Text(
              product!.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // 💰 PRICE
            Container(
              padding:
              const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 8),
              decoration: BoxDecoration(
                color:
                Colors.green.shade50,
                borderRadius:
                BorderRadius.circular(
                    12),
              ),
              child: Text(
                "\$${product!.price}",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.green,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // ⭐ RATING
            Row(
              children: [
                const Icon(Icons.star,
                    color: Colors.orange,
                    size: 22),
                const SizedBox(width: 6),
                Text(
                  "${product!.rating}  (${product!.ratingCount} reviews)",
                  style: const TextStyle(
                    fontWeight:
                    FontWeight.w500,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // 📂 CATEGORY
            Chip(
              label: Text(
                product!.category,
                style: const TextStyle(
                    color: Colors.white),
              ),
              backgroundColor:
              Colors.deepPurple,
            ),

            const SizedBox(height: 20),

            const Text(
              "Description",
              style: TextStyle(
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              product!.description,
              style: TextStyle(
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            // 🛒 ADD TO CART BUTTON
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style:
                ElevatedButton.styleFrom(
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius
                        .circular(15),
                  ),
                  padding:
                  EdgeInsets.zero,
                ),
                onPressed: () {},
                child: Ink(
                  decoration:
                  const BoxDecoration(
                    gradient:
                    LinearGradient(
                      colors: [
                        Colors.deepPurple,
                        Colors
                            .purpleAccent
                      ],
                    ),
                    borderRadius:
                    BorderRadius
                        .all(
                        Radius.circular(
                            15)),
                  ),
                  child: const Center(
                    child: Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

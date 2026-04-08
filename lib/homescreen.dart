import 'package:flutter/material.dart';
import 'package:screens_api_project/product_details_screen.dart';
import 'api_services_handler.dart';
import 'model_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ApiService apiService = ApiService();

  List<ProductModel> products = [];
  List<String> categories = [];

  bool isLoading = true;
  String selectedCategory = "All";
  String? errorMessage;

  Set<int> likedProducts = {};

  @override
  void initState() {
    super.initState();
    loadInitialData();
  }

  Future<void> loadInitialData() async {
    try {
      final allProducts = await apiService.getProducts();
      final cat = await apiService.getCategories();

      if (!mounted) return;

      setState(() {
        products = allProducts;
        categories = ["All", ...cat];
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = "Something went wrong!";
        isLoading = false;
      });
    }
  }

  Future<void> filterCategory(String category) async {
    setState(() {
      selectedCategory = category;
      isLoading = true;
    });

    try {
      List<ProductModel> filtered;

      if (category == "All") {
        filtered = await apiService.getProducts();
      } else {
        filtered =
        await apiService.getCategoryProducts(category);
      }

      if (!mounted) return;

      setState(() {
        products = filtered;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = "Failed to load data";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "🛍 My Store",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff6A11CB), Color(0xff2575FC)],
            ),
          ),
        ),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(child: Text(errorMessage!))
          : Column(
        children: [

          /// 🔥 CATEGORY SECTION
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding:
              const EdgeInsets.symmetric(horizontal: 10),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected =
                    selectedCategory == category;

                return GestureDetector(
                  onTap: () {
                    filterCategory(category);
                  },
                  child: AnimatedContainer(
                    duration:
                    const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 10),
                    padding:
                    const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 8),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xff6A11CB)
                          : Colors.white,
                      borderRadius:
                      BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.06),
                          blurRadius: 6,
                        )
                      ],
                    ),
                    child: Center(
                      child: Text(
                        category.toUpperCase(),
                        style: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Colors.black87,
                          fontWeight:
                          FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          /// 🛒 PRODUCT GRID
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(15),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.72,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];

                final isLiked =
                likedProducts.contains(product.id);

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductDetailScreen(
                              productId: product.id,
                            ),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                      BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.08),
                          blurRadius: 10,
                        )
                      ],
                    ),
                    child: Padding(
                      padding:
                      const EdgeInsets.all(12),
                      child: Column(
                        children: [

                          /// ❤️ LIKE BUTTON
                          Align(
                            alignment:
                            Alignment.topRight,
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  if (isLiked) {
                                    likedProducts
                                        .remove(
                                        product.id);
                                  } else {
                                    likedProducts
                                        .add(
                                        product.id);
                                  }
                                });
                              },
                              child: AnimatedContainer(
                                duration:
                                const Duration(
                                    milliseconds:
                                    250),
                                padding:
                                const EdgeInsets
                                    .all(6),
                                decoration:
                                BoxDecoration(
                                  color: isLiked
                                      ? Colors.red
                                      .shade100
                                      : Colors.grey
                                      .shade200,
                                  shape:
                                  BoxShape.circle,
                                ),
                                child: Icon(
                                  isLiked
                                      ? Icons.favorite
                                      : Icons
                                      .favorite_border,
                                  color: isLiked
                                      ? Colors.red
                                      : Colors.grey,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),

                          Expanded(
                            child: Image.network(
                              product.image,
                              fit: BoxFit.contain,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            product.title,
                            maxLines: 2,
                            overflow:
                            TextOverflow.ellipsis,
                            textAlign:
                            TextAlign.center,
                            style:
                            const TextStyle(
                              fontWeight:
                              FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            "\$${product.price}",
                            style:
                            const TextStyle(
                              fontWeight:
                              FontWeight.bold,
                              fontSize: 16,
                              color:
                              Color(0xff6A11CB),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

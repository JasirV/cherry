import 'package:flutter/material.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final List<Map<String, dynamic>> products = [
    {
      "name": "Apple",
      "image":
          "https://upload.wikimedia.org/wikipedia/commons/1/15/Red_Apple.jpg",
      "quantity": 12,
      "rating": 4.5
    },
    {
      "name": "Banana",
      "image":
          "https://upload.wikimedia.org/wikipedia/commons/8/8a/Banana-Single.jpg",
      "quantity": 20,
      "rating": 4.0
    },
    {
      "name": "Orange",
      "image":
          "https://upload.wikimedia.org/wikipedia/commons/c/c4/Orange-Fruit-Pieces.jpg",
      "quantity": 15,
      "rating": 4.2
    },
  ];

  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController imageController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController ratingController = TextEditingController();

  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();

  void _showAddProductDialog() {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Add Product",
      pageBuilder: (context, animation, secondaryAnimation) => const SizedBox(),
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeOutBack),
          child: FadeTransition(
            opacity: animation,
            child: AlertDialog(
              title: const Text("Add New Product"),
              content: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(labelText: "Name"),
                        validator: (value) =>
                            value == null || value.isEmpty ? "Enter name" : null,
                      ),
                      TextFormField(
                        controller: imageController,
                        decoration: const InputDecoration(labelText: "Image URL"),
                        validator: (value) =>
                            value == null || value.isEmpty ? "Enter image URL" : null,
                      ),
                      TextFormField(
                        controller: quantityController,
                        decoration: const InputDecoration(labelText: "Quantity"),
                        keyboardType: TextInputType.number,
                        validator: (value) =>
                            value == null || value.isEmpty ? "Enter quantity" : null,
                      ),
                      TextFormField(
                        controller: ratingController,
                        decoration: const InputDecoration(labelText: "Rating"),
                        keyboardType: TextInputType.number,
                        validator: (value) =>
                            value == null || value.isEmpty ? "Enter rating" : null,
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final newProduct = {
                        "name": nameController.text,
                        "image": imageController.text,
                        "quantity": int.tryParse(quantityController.text) ?? 0,
                        "rating": double.tryParse(ratingController.text) ?? 0.0,
                      };
                      products.insert(0, newProduct);
                      _listKey.currentState!.insertItem(
                        0,
                        duration: const Duration(milliseconds: 500),
                      );
                      nameController.clear();
                      imageController.clear();
                      quantityController.clear();
                      ratingController.clear();
                      Navigator.pop(context);
                    }
                  },
                  child: const Text("Add"),
                ),
              ],
            ),
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        backgroundColor: Colors.blueAccent,
      ),
      body: AnimatedList(
        key: _listKey,
        initialItemCount: products.length,
        itemBuilder: (context, index, animation) {
          final product = products[index];
          return SizeTransition(
            sizeFactor: CurvedAnimation(parent: animation, curve: Curves.easeOut),
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(12),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    product["image"],
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  product["name"],
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                subtitle: Row(
                  children: [
                    const Icon(Icons.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      product["rating"].toString(),
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(width: 12),
                    Text("Qty: ${product["quantity"]}",
                        style: const TextStyle(fontSize: 14)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddProductDialog,
        backgroundColor: Colors.blueAccent,
        child: const Icon(Icons.add),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

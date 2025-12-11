import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/product.model.dart';
import '../viewmodels/product.viewmodel.dart';

class ProductView extends StatefulWidget {
  const ProductView({super.key});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  @override
  void initState() {
    super.initState();
    // Fetch products when the view initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ProductViewModel>(context, listen: false).fetchProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    final productViewModel = Provider.of<ProductViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Products Store'),
        centerTitle: true,
        elevation: 0,
      ),
      body: productViewModel.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(8.0),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // Increased columns to make cards smaller
                  childAspectRatio: 0.8, // Adjusted ratio for better fit
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: productViewModel.products.length,
                itemBuilder: (context, index) {
                  final product = productViewModel.products[index];
                  return _ProductCard(product: product);
                },
              ),
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showProductDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showProductDialog(BuildContext context, {Product? product}) {
    final isEditing = product != null;
    final titleController = TextEditingController(text: product?.title ?? '');
    final priceController = TextEditingController(text: product?.price.toString() ?? '');
    final descriptionController = TextEditingController(text: product?.description ?? '');
    final imageController = TextEditingController(text: product?.image ?? 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_t.png');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'Edit Product' : 'New Product'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              TextField(
                controller: imageController,
                decoration: const InputDecoration(labelText: 'Image URL'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newProduct = Product(
                id: isEditing ? product.id : DateTime.now().millisecondsSinceEpoch, // Temp ID for new items
                title: titleController.text,
                price: double.tryParse(priceController.text) ?? 0.0,
                description: descriptionController.text,
                category: 'electronic', // Default for simplicity
                image: imageController.text,
                rating: product?.rating ?? Rating(rate: 0, count: 0),
              );

              final viewModel = Provider.of<ProductViewModel>(context, listen: false);
              if (isEditing) {
                viewModel.editProduct(product.id, newProduct);
              } else {
                viewModel.addProduct(newProduct);
              }
              Navigator.pop(context);
            },
            child: Text(isEditing ? 'Update' : 'Create'),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Product product;

  const _ProductCard({required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: () => _showProductDialog(context, product: product),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.network(
                  product.image,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const Center(child: Icon(Icons.broken_image, size: 50)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${product.price}',
                        style: TextStyle(
                          color: Theme.of(context).primaryColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                           _confirmDelete(context, product);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showProductDialog(BuildContext context, {Product? product}) {
    // Reusing the dialog from the parent widget would be cleaner, 
    // but for simplicity in this structure, we can access the parent's method 
    // or duplicate the logic. Since we are in a separate class, 
    // let's call the parent's logic if we can, or just duplicate the dialog logic here 
    // to keep it self-contained for this example.
    
    // Actually, to keep it clean, let's just use the same logic.
    // Ideally this dialog should be a separate widget or method available to both.
    // For now, I will duplicate the dialog logic to ensure it works within this context
    // or I should have made the dialog a static method or a separate widget.
    // Let's make the dialog logic accessible.
    
    // A better approach for this refactor:
    // I will cast the context to find the state? No, that's brittle.
    // I will just copy the dialog code here for the 'Edit' action.
    
    final isEditing = product != null;
    final titleController = TextEditingController(text: product?.title ?? '');
    final priceController = TextEditingController(text: product?.price.toString() ?? '');
    final descriptionController = TextEditingController(text: product?.description ?? '');
    final imageController = TextEditingController(text: product?.image ?? 'https://fakestoreapi.com/img/81fPKd-2AYL._AC_SL1500_t.png');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEditing ? 'Edit Product' : 'New Product'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(labelText: 'Title'),
              ),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: descriptionController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 3,
              ),
              TextField(
                controller: imageController,
                decoration: const InputDecoration(labelText: 'Image URL'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final newProduct = Product(
                id: isEditing ? product.id : DateTime.now().millisecondsSinceEpoch,
                title: titleController.text,
                price: double.tryParse(priceController.text) ?? 0.0,
                description: descriptionController.text,
                category: 'electronic',
                image: imageController.text,
                rating: product?.rating ?? Rating(rate: 0, count: 0),
              );

              final viewModel = Provider.of<ProductViewModel>(context, listen: false);
              if (isEditing) {
                viewModel.editProduct(product.id, newProduct);
              } else {
                viewModel.addProduct(newProduct);
              }
              Navigator.pop(context);
            },
            child: Text(isEditing ? 'Update' : 'Create'),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, Product product) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Product'),
        content: Text('Are you sure you want to delete "${product.title}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Provider.of<ProductViewModel>(context, listen: false).removeProduct(product.id);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}

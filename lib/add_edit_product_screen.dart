import 'package:flutter/material.dart';
import 'product_model.dart';
import 'api_service.dart';

class AddEditProductScreen extends StatefulWidget {
  final ProductModel? product;

  const AddEditProductScreen({super.key, this.product});

  @override
  State<AddEditProductScreen> createState() => _AddEditProductScreenState();
}

class _AddEditProductScreenState extends State<AddEditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController codeController;
  late TextEditingController imgController;
  late TextEditingController qtyController;
  late TextEditingController priceController;

  bool isSubmitting = false;

  @override
  void initState() {
    super.initState();
    nameController =
        TextEditingController(text: widget.product?.productName ?? '');
    codeController = TextEditingController(
        text: widget.product?.productCode?.toString() ?? '');
    imgController = TextEditingController(text: widget.product?.img ?? '');
    qtyController =
        TextEditingController(text: widget.product?.qty?.toString() ?? '');
    priceController = TextEditingController(
        text: widget.product?.unitPrice?.toString() ?? '');
  }

  Future<void> saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isSubmitting = true);

    final qty = int.parse(qtyController.text);
    final unitPrice = int.parse(priceController.text);

    final product = ProductModel(
      productName: nameController.text,
      productCode: int.parse(codeController.text),
      img: imgController.text,
      qty: qty,
      unitPrice: unitPrice,
      totalPrice: qty * unitPrice,
    );

    bool success;
    if (widget.product == null) {
      success = await ApiService.createProduct(product);
    } else {
      success = await ApiService.updateProduct(widget.product!.id!, product);
    }

    setState(() => isSubmitting = false);

    if (success && mounted) {
      Navigator.pop(context, true);
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to save product details')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.product != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Product' : 'Add Product'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Product Name'),
                validator: (val) =>
                val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: codeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Product Code'),
                validator: (val) =>
                val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: imgController,
                decoration: const InputDecoration(labelText: 'Image URL'),
                validator: (val) =>
                val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: qtyController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Quantity'),
                validator: (val) =>
                val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Unit Price'),
                validator: (val) =>
                val == null || val.isEmpty ? 'Required' : null,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: isSubmitting ? null : saveProduct,
                child: isSubmitting
                    ? const CircularProgressIndicator()
                    : Text(isEditing ? 'Update Product' : 'Create Product'),
              )
            ],
          ),
        ),
      ),
    );
  }
}

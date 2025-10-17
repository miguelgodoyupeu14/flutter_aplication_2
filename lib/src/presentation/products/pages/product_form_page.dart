import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_application_2/src/core/utils/value_objects.dart';
import 'package:flutter_application_2/src/domain/entities/product.dart';
import 'package:flutter_application_2/src/presentation/products/providers/product_provider.dart';

class ProductFormPage extends StatefulWidget {
  final Product? product; // null para crear, producto para editar
  
  const ProductFormPage({
    super.key,
    this.product,
  });

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _priceController = TextEditingController();
  final _stockController = TextEditingController();
  
  String _selectedCategory = 'Electrónicos';
  bool _isLoading = false;

  final List<String> _categories = [
    'Electrónicos',
    'Ropa',
    'Hogar',
    'Deportes',
    'Libros',
    'Juguetes',
    'Salud y Belleza',
    'Alimentos',
    'Otros',
  ];

  @override
  void initState() {
    super.initState();
    _initializeForm();
  }

  void _initializeForm() {
    if (widget.product != null) {
      final product = widget.product!;
      _nameController.text = product.name;
      _descriptionController.text = product.description;
      _priceController.text = product.price.toString();
      _stockController.text = product.stock.toString();
      _selectedCategory = product.category;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _priceController.dispose();
    _stockController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null ? 'Crear Producto' : 'Editar Producto'),
        elevation: 0,
        backgroundColor: Theme.of(context).primaryColor,
        foregroundColor: Colors.white,
      ),
      body: Consumer<ProductProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildHeader(),
                  const SizedBox(height: 24),
                  _buildNameField(),
                  const SizedBox(height: 16),
                  _buildDescriptionField(),
                  const SizedBox(height: 16),
                  _buildPriceField(),
                  const SizedBox(height: 16),
                  _buildStockField(),
                  const SizedBox(height: 16),
                  _buildCategoryField(),
                  const SizedBox(height: 32),
                  _buildActionButtons(provider),
                  if (provider.hasError) ...[
                    const SizedBox(height: 16),
                    _buildErrorMessage(provider.errorMessage),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Icon(
              widget.product == null ? Icons.add_shopping_cart : Icons.edit,
              size: 48,
              color: Theme.of(context).primaryColor,
            ),
            const SizedBox(height: 8),
            Text(
              widget.product == null 
                ? 'Agregar un nuevo producto'
                : 'Modificar información del producto',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNameField() {
    return TextFormField(
      controller: _nameController,
      decoration: InputDecoration(
        labelText: 'Nombre del Producto *',
        hintText: 'Ej. iPhone 15 Pro Max',
        prefixIcon: const Icon(Icons.shopping_bag),
        border: const OutlineInputBorder(),
        counterText: '${_nameController.text.length}/50',
      ),
      validator: (value) {
        final result = ValueObjects.validateProductName(value);
        return result.fold(
          (failure) => failure.message,
          (validName) => null,
        );
      },
      onChanged: (value) => setState(() {}),
      textInputAction: TextInputAction.next,
    );
  }

  Widget _buildDescriptionField() {
    return TextFormField(
      controller: _descriptionController,
      decoration: InputDecoration(
        labelText: 'Descripción *',
        hintText: 'Describe las características del producto...',
        prefixIcon: const Icon(Icons.description),
        border: const OutlineInputBorder(),
        counterText: '${_descriptionController.text.length}/200',
      ),
      validator: (value) {
        final result = ValueObjects.validateProductDescription(value);
        return result.fold(
          (failure) => failure.message,
          (validDescription) => null,
        );
      },
      onChanged: (value) => setState(() {}),
      maxLines: 3,
      textInputAction: TextInputAction.next,
    );
  }

  Widget _buildPriceField() {
    return TextFormField(
      controller: _priceController,
      decoration: const InputDecoration(
        labelText: 'Precio *',
        hintText: '0.00',
        prefixIcon: Icon(Icons.attach_money),
        border: OutlineInputBorder(),
        suffixText: 'USD',
      ),
      validator: (value) {
        final result = ValueObjects.validateProductPrice(value);
        return result.fold(
          (failure) => failure.message,
          (validPrice) => null,
        );
      },
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textInputAction: TextInputAction.next,
    );
  }

  Widget _buildStockField() {
    return TextFormField(
      controller: _stockController,
      decoration: const InputDecoration(
        labelText: 'Stock *',
        hintText: '0',
        prefixIcon: Icon(Icons.inventory),
        border: OutlineInputBorder(),
        suffixText: 'unidades',
      ),
      validator: (value) {
        final result = ValueObjects.validateProductStock(value);
        return result.fold(
          (failure) => failure.message,
          (validStock) => null,
        );
      },
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.done,
    );
  }

  Widget _buildCategoryField() {
    return DropdownButtonFormField<String>(
      value: _selectedCategory,
      decoration: const InputDecoration(
        labelText: 'Categoría *',
        prefixIcon: Icon(Icons.category),
        border: OutlineInputBorder(),
      ),
      items: _categories.map((category) {
        return DropdownMenuItem(
          value: category,
          child: Text(category),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedCategory = value!;
        });
      },
      validator: (value) {
        final result = ValueObjects.validateProductCategory(value);
        return result.fold(
          (failure) => failure.message,
          (validCategory) => null,
        );
      },
    );
  }

  Widget _buildActionButtons(ProductProvider provider) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: _isLoading || provider.isLoading
                ? null 
                : () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: ElevatedButton(
            onPressed: _isLoading || provider.isLoading
                ? null 
                : _saveProduct,
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
            ),
            child: _isLoading || provider.isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(widget.product == null ? 'Crear' : 'Guardar'),
          ),
        ),
      ],
    );
  }

  Widget _buildErrorMessage(String message) {
    return Card(
      color: Colors.red[50],
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            const Icon(Icons.error, color: Colors.red),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(color: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final provider = Provider.of<ProductProvider>(context, listen: false);
    
    try {
      final now = DateTime.now();
      final product = Product(
        id: widget.product?.id ?? const Uuid().v4(),
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        price: double.parse(_priceController.text.trim()),
        stock: int.parse(_stockController.text.trim()),
        category: _selectedCategory,
        createdAt: widget.product?.createdAt ?? now,
        updatedAt: now,
      );

      final bool success;
      if (widget.product == null) {
        success = await provider.addProduct(product);
      } else {
        success = await provider.editProduct(product);
      }

      if (success && mounted) {
        _showSuccessMessage();
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Error inesperado: ${e.toString()}');
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showSuccessMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.product == null
              ? 'Producto creado exitosamente'
              : 'Producto actualizado exitosamente',
        ),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
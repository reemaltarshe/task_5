import 'package:flutter/material.dart';
import 'package:store_clean_architecture_app/features/products/domain/entity/product_entity.dart';

class ProductGridItem extends StatelessWidget {
  final ProductEntity product;
  const ProductGridItem({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation:  4,
        shape: RoundedRectangleBorder(
          borderRadius:  BorderRadius.circular(12)
        ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              child:ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top:  Radius.circular(12),
                ),
                child: Image.network(
                  product.image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
          ),
          Padding(
              padding: const EdgeInsets.all(8),
            child: Text(
              product.title,
              maxLines: 2,
             overflow: TextOverflow.ellipsis,
             style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
    )
          ),
          Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
            child:  Text(
              '\$${product.price}',
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),

        ],
      ),
    );
  }
}

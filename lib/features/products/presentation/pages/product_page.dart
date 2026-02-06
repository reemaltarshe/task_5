import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:store_clean_architecture_app/features/products/presentation/cubit/product_cubit.dart';

import '../widgets/product_grid-item.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:  Text("Product",
        style: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
        ),
        ),
        centerTitle: true,
      ),
      body: BlocConsumer<ProductCubit,ProductState>(
        listener: (context,state){
          if(state is FailureProduct){
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
          builder: (context, state){
            print(' Current state: $state');
            if(state is LoadingProduct){
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if(state is LoadedProduct){
            return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.65
                ),
                itemCount: state.products.length,
                itemBuilder: (context, index){
                  return ProductGridItem(
                    product: state.products[index],
                  );
                }
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}

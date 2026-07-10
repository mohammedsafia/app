import 'package:app/features/pages/favourites/cubit/favourites_cubit.dart';
import 'package:app/features/pages/favourites/screens/fav_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavPage extends StatelessWidget {
  const FavPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          'My Favourites 🤍',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<FavCubit, FavState>(
        builder: (context, state) {
          final cubit = context.watch<FavCubit>();
          final items = cubit.favoriteItems;

          if (items.isEmpty) {
            return const Center(
              child: Text(
                'Your favourite list is empty!',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return FavItemWidget(
                product: item,
                onRemove: () {
                  cubit.addToFavorite(item);
                },
              );
            },
          );
        },
      ),
    );
  }
}

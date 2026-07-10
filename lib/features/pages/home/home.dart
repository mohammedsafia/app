import 'package:app/features/pages/favourites/cubit/favourites_cubit.dart';
import 'package:app/features/pages/home/cubit/product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:app/features/pages/home/item_detailed.dart';
import 'package:app/features/pages/cart/cubit/cart_cubit.dart';

// import 'package:skeletonizer/skeletonizer.dart';
class HomePage extends StatelessWidget {
  static const String routeName = '/home';
  // final List<ProductModel> products = [];
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: const Text(
          'Discover',
          style: TextStyle(
            color: Colors.black,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          SizedBox(height: 16.h),
          Padding(
            padding: const EdgeInsets.all(24),
            child: TextField(
              onChanged: (value) {
                context.read<ProductCubit>().filterProducts(value);
              },
              cursorColor: Colors.black,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: 'Search for clothes...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.blue),
                ),
              ),
            ),
          ),
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: Text('All', style: TextStyle(color: Colors.black)),
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text('Tshirts', style: TextStyle(color: Colors.black)),
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text('Jeans', style: TextStyle(color: Colors.black)),
              ),
              ElevatedButton(
                onPressed: () {},
                child: Text('Shoes', style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
          Expanded(
            child: BlocBuilder<ProductCubit, ProductState>(
              builder: (context, state) {
                if (state is ProductLoading) {
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: GridView.builder(
                      itemCount: state.products.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: .65,
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),

                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ItemDetailed(id: state.products[index].id),
                              ),
                            );
                          },
                          child: Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.network(
                                    state.products[index].thumbnail,
                                    fit: BoxFit.cover,
                                  ),
                                  Text(state.products[index].title.toString()),
                                  Text(state.products[index].price.toString()),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                } else if (state is ProductSuccess) {
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: GridView.builder(
                      itemCount: state.products.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            childAspectRatio: .7,
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                          ),

                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    ItemDetailed(id: state.products[index].id),
                              ),
                            );
                          },
                          child: Card(
                            child: Column(
                              children: [
                                Expanded(
                                  child: Image.network(
                                    state.products[index].thumbnail,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Text(
                                  state.products[index].title.toString(),
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                Row(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        state.products[index].price.toString(),
                                      ),
                                    ),
                                    const Spacer(),
                                    BlocBuilder<FavCubit, FavState>(
                                      builder: (context, favstate) {
                                        final favcubit =context.read<FavCubit>();
                                        final isFavorite = favcubit.isFavorite(state.products[index]);
                                        return IconButton(
                                          icon: Icon(
                                            Icons.favorite,
                                            color: isFavorite
                                                ? const Color.fromARGB(255, 193, 15, 2)
                                                : Colors.grey,
                                          ),
                                          onPressed: () {
                                            final cubit = context.read<FavCubit>();
                                            final wasFavorite = cubit.isFavorite(state.products[index]);
                                            context
                                                .read<FavCubit>()
                                                .addToFavorite(
                                                  state.products[index],
                                                );
                                            ScaffoldMessenger.of(
                                              context,
                                            ).showSnackBar(
                                              
                                              SnackBar(
                                                content: Text(
                                                  wasFavorite
                                                  ? 'Removed from favorites'
                                                  : 'Added to favorites',
                                                ),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.add_shopping_cart,
                                        color: Colors.blue,
                                      ),
                                      onPressed: () {
                                        context.read<CartCubit>().addToCart(
                                          state.products[index],
                                        );
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Product added to cart',
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                } else if (state is ProductFailure) {
                  return Center(child: Text(state.errorMessage));
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}








/* builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                else {
                  return Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: GridView.builder( 
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: .5,
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10
                      ),  
                                    
                      itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context) => ItemDetailed(id: snapshot.data![index].id,)));
                        },
                        child: Card(
                        child: Column(
                        children: [
                           Image.network(
                             snapshot.data![index].thumbnail,
                             fit: BoxFit.cover,
                            ),
                          Text(snapshot.data![index].title.toString()),
                          Text(snapshot.data![index].price.toString()),
                          Text(snapshot.data![index].description.toString()),
                        ])
                        ),
                      );            
                      }
                    ),
                  );
                }
              }, */





















/* class HomePage extends StatefulWidget {
  HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List <ProductModel> products = [];

  @override
  void initState() {
      super.initState();
      getAllProducts();
    }
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView.builder(itemBuilder: (context, index)
      
       {
        return ListTile(
          title: Text(products[index].title.toString()),
          subtitle: Text(products[index].price.toString()),
          
          
        );
      }),
      )
      
    );
 

  }

  getAllProducts() async{
   Response response = await Dio().get('https://fakestoreapi.com/products');
  for (var i = 0; i < response.data["products"].length; i++) {

  ProductModel product = ProductModel.fromJson(response.data["products"][i]);
  products.add(product);
  setState(() {});
    
  } 
 /* Response response = await Dio().get('https://fakestoreapi.com/products');
 List <ProductModel> productlist = response.data.map((product) => products.add(ProductModel.fromJson( product))).toList();
 setState(() {});
 log(productlist.toString()); */
 
 /* response.data["products"].forEach((element) {
   products.add(ProductModel.fromJson(element));
 }); */
 }
}
 */










/* return Padding(
      padding: const EdgeInsets.only(left: 24),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Discover',style: TextStyle(color: Colors.black,fontSize: 32,fontWeight: FontWeight.bold), ),
        ),
        body: 
        Column(
          children: [
            SizedBox(height: 16.h),
            TextField(
              cursorColor: Colors.black,
              style: const TextStyle(color: Colors.black),
              decoration: InputDecoration(
                hintText: 'Search for clothes...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(color: Colors.blue),
                )
              
            )),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(onPressed: (){}, child: Text('All',style: TextStyle(color: Colors.black),)),
                ElevatedButton(onPressed: (){}, child: Text('Tshirts',style: TextStyle(color: Colors.black),)),
                ElevatedButton(onPressed: (){}, child: Text('Jeans',style: TextStyle(color: Colors.black))),
                ElevatedButton(onPressed: (){}, child: Text('Shoes',style: TextStyle(color: Colors.black))),
            ]),
            Expanded(
              child: FutureBuilder(
                future: getAllProducts(),
                builder: (context, snapshot) {
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    ),
                    itemCount: products.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          color: Colors.blue,
                          child: Text(products[index].title.toString()),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    ); */
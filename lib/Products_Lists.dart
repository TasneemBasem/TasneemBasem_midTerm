import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'products_details.dart';

class ProductsLists extends StatefulWidget {
  const ProductsLists({super.key});

  @override
  State<ProductsLists> createState() => _ProductsListsState();
}

class _ProductsListsState extends State<ProductsLists> {
  final Dio d = Dio();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer:
      Drawer(
        child:Column(
        children: [
          UserAccountsDrawerHeader(accountName: Text("Tasneem Basem"), accountEmail:Text("TasneemBasem@gmail.com"),),
          ListTile(title:Text("Products"),onTap:(){
            Navigator.pushNamed(context, "/home");
          },),
          ListTile(title:Text("Contact Us"),onTap: (){
            Navigator.pushNamed(context, "/Contact us");

          },),


        ],
      ),),
      appBar: AppBar(
        backgroundColor: Colors.purple,
        title: Text("Products List"),
        centerTitle: true,
      ),
      body: FutureBuilder(
        future: d.get("https://dummyjson.com/products"),
        builder: (ctx, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            final Map<String, dynamic> apiresData = snapshot.data!.data;
            final List products = apiresData["products"];

            return ListView.builder(
              itemCount: products.length,
              itemBuilder: (ctx, index) {
                final product = products[index];

                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductsDetails(product: product),
                      ),
                    );
                  },
                  child: Card(
                    margin: EdgeInsets.all(10),
                    child: Row(
                      children: [
                        Image.network(
                          product["thumbnail"],
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("ID: ${product["id"]}"),
                              Text(
                                product["title"],
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text("Price: \$${product["price"]}"),
                              Text(
                                "Discount: ${product["discountPercentage"]}%",
                                style: TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }

          return Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}

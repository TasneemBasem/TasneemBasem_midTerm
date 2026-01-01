import 'package:flutter/material.dart';

class ProductsDetails extends StatefulWidget {
  final Map product;

  const ProductsDetails({
    super.key,
    required this.product,
  });

  @override
  State<ProductsDetails> createState() => _ProductsDetailsState();
}

class _ProductsDetailsState extends State<ProductsDetails> {
  @override
  Widget build(BuildContext context) {
    List images = widget.product["images"];

    return Scaffold(

      drawer: Drawer(child:Column(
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
        title: Text(widget.product["title"]),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            SizedBox(
              height: 250,
              child: PageView.builder(
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Image.network(
                    images[index],
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),

            SizedBox(height: 20),


            Text(
              widget.product["title"],
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),


            Text(
              "Price: \$${widget.product["price"]}",
              style: TextStyle(
                fontSize: 20,
                color: Colors.red,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 5),


            Text(
              "Discount: ${widget.product["discountPercentage"]}%",
              style: TextStyle(
                color: Colors.green,
                fontSize: 16,
              ),
            ),

            SizedBox(height: 10),


            Row(
              children: [
                Icon(Icons.star, color: Colors.orange),
                SizedBox(width: 5),
                Text(
                  widget.product["rating"].toString(),
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),

            SizedBox(height: 15),


            Text(
              widget.product["description"],
              style: TextStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

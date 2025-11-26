import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../data/models/product_model.dart';

class ProductDetailPage extends StatefulWidget {
  final ProductModel product;
  const ProductDetailPage({required this.product, super.key});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  //==> this controller manages the text inside the comment input field.
  final TextEditingController commentCtrl = TextEditingController();
  //==> here i store all comments inside memory only => not database.
  final List<Map<String, String>> comments = [];
  //==> take the text then trim
  void addComment() {
    final text = commentCtrl.text.trim();
    if (text.isEmpty) return;
    // add new comment to user guest
    setState(() {
      comments.add({
        'text': text,
        'user': 'Guest',
      });
      commentCtrl.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(
              'Comment added'
          )),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = widget.product;

    return Scaffold(
      appBar: AppBar(
        title: Text(product.title ?? ""),
        backgroundColor: Colors.teal,
        elevation: 4,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            //==> adding product images
            SizedBox(
              height: 300,
              //==> show multi image horizontally
              child: PageView.builder(
                itemCount: product.images.length,
                itemBuilder: (_, i) => CachedNetworkImage(
                  imageUrl: product.images[i],
                  fit: BoxFit.cover,
                  placeholder: (context, url) =>
                      Center(child: CircularProgressIndicator()),
                  errorWidget: (context, url, error) =>
                      Icon(Icons.error, size: 60),
                ),
              ),
            ),

            // adding product title
            Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                product.title ?? "",
                style:
                TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            // ==> adding rating and pricing
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(Icons.star, color: Colors.amber),
                  Text('${product.rating ?? 0.0}'),
                  Spacer(),
                  Text(
                    '\$${product.price?.toStringAsFixed(2) ?? "0.00"}',
                    style: TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            //==> adding stock info
            Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                (product.stock ?? 0) > 0
                    ? 'In stock: ${product.stock}'
                    : 'Out of stock',
                style: TextStyle(
                  color: (product.stock ?? 0) > 0 ? Colors.green : Colors.red,
                ),
              ),
            ),

            // ==> description
            Padding(
              padding:  EdgeInsets.all(12),
              child: Text(product.description ?? ""),
            ),

             Divider(),

            // ==> comments section
             Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                'Comments',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),

            if ( comments.isEmpty)
              Padding(
                padding: EdgeInsets.all(12),
                child: Text('No comments yet'),
              )
            else
              Column(
                children: comments
                    .map(
                      (c) => ListTile(
                    title: Text(c['text'] ?? ''),
                    subtitle: Text('by ${c['user'] ?? 'Guest'}'),
                  ),
                )
                    .toList(),
              ),

            // ==> comment input
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: commentCtrl,
                      decoration: InputDecoration(
                        hintText: 'Add a comment...',
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.send),
                    onPressed: addComment,
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

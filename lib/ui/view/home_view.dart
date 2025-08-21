import 'package:flutter/material.dart';
import 'package:to_do_app/core/Product.dart';
import 'package:to_do_app/core/model/api_service.dart';
import 'package:to_do_app/ui/shared/widgets/custom_card.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  ApiService service = ApiService.getInstance();
  List<Product> productList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("todo list")),
      floatingActionButton: _fabButton,
      body: FutureBuilder<List<Product>>(
        future: service.getProducts(),
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.done:
              if (snapshot.hasData) {
                productList = snapshot.data!;
                return _listView;
              }
              print("${snapshot.error}");
              return Center(child: Text("Hata: ${snapshot.error}"));

            default:
              return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget get _listView => ListView.builder(
    itemCount: productList.length,
    itemBuilder: (context, index) {
      final product = productList[index];
      return CustomCard(
        title: product.productName,
        subtitle: "${product.money}", // string interpolation düzeltilmeli
        imageUrl: product.imageUrl,
      );
    },
  );

  Widget get _fabButton =>
      FloatingActionButton(onPressed: () {}, child: const Icon(Icons.add));
}

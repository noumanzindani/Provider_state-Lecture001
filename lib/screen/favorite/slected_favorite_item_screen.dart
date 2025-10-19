import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_statemangment/provider/favorite_provider.dart';

class SelectedFavoriteItemScreen extends StatefulWidget {
  const SelectedFavoriteItemScreen({super.key});

  @override
  State<SelectedFavoriteItemScreen> createState() => _SelectedFavoriteItemScreenState();
}

List<int> favoriteItems = [];

class _SelectedFavoriteItemScreenState extends State<SelectedFavoriteItemScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favorite Screen"),),
      body: Column(
        children: [
          Expanded(
            child: Consumer<FavoriteProvider>(
              builder: (context, value, child) => ListView.builder(
                itemCount:value.favoriteItems.length,
                itemBuilder: (BuildContext context, int index) {
                  return ListTile(
                    onTap: () {
                      value.toggleFavoriteItem(index);
                      // print(favoriteItems);
                      // if (favoriteItems.contains(index)) {
                      //   favoriteItems.remove(index);
                      // } else {
                      //   favoriteItems.add(index);
                      // }
                      // setState(() {});
                    },
                    leading: CircleAvatar(child: Text("${index + 1}")),
                    title: Text("Favorite Item $index"),
                    trailing: value.favoriteItems.contains(index)
                        ? Icon(Icons.favorite, color: Colors.red)
                        : Icon(
                            Icons.favorite_border_outlined,
                            color: Colors.blueGrey,
                          ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

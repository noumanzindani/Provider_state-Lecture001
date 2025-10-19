import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_statemangment/provider/favorite_provider.dart';
import 'package:provider_statemangment/screen/favorite/slected_favorite_item_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

List<int> favoriteItems = [];

class _FavoriteScreenState extends State<FavoriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(context,MaterialPageRoute(builder: (_)=>SelectedFavoriteItemScreen()));
            },
            icon: Icon(Icons.arrow_forward),
          ),
        ],
        title: const Text("Favorite Screen"),),
      body: Column(
        children: [
          Expanded(
            child: Consumer<FavoriteProvider>(
              builder: (context, value, child) => ListView.builder(
                itemCount: 100,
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

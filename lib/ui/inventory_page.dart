import 'package:flutter/material.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/bloc/logout_bloc.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/bloc/inventory_bloc.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/model/inventory.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/ui/login_page.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/ui/inventory_detail.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/ui/inventory_form.dart';

class InventoryPage extends StatefulWidget {
  const InventoryPage({Key? key}) : super(key: key);

  @override
  _InventoryPageState createState() => _InventoryPageState();
}

class _InventoryPageState extends State<InventoryPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Inventaris Komputer Athallah'),
        backgroundColor: Colors.grey,
        actions: [
          Padding(
              padding: const EdgeInsets.only(right: 20.0),
              child: GestureDetector(
                child: const Icon(Icons.add, size: 26.0),
                onTap: () async {
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context) => InventoryForm()));
                },
              ))
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            ListTile(
              title: const Text('Logout'),
              trailing: const Icon(Icons.logout),
              onTap: () async {
                await LogoutBloc.logout().then((value) => {
                      Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(builder: (context) => LoginPage()),
                          (route) => false)
                    });
              },
            )
          ],
        ),
      ),
      body: FutureBuilder<List>(
        future: InventoryBloc.fetchInventory(),
        builder: (context, snapshot) {
          if (snapshot.hasError) print(snapshot.error);
          return snapshot.hasData
              ? ListInventory(
                  list: snapshot.data,
                )
              : const Center(
                  child: CircularProgressIndicator(),
                );
        },
      ),
    );
  }
}

class ListInventory extends StatelessWidget {
  final List? list;
  const ListInventory({Key? key, this.list}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemCount: list == null ? 0 : list!.length,
        itemBuilder: (context, i) {
          return ItemInventory(
            inventory: list![i],
          );
        });
  }
}

class ItemInventory extends StatelessWidget {
  final Inventory inventory;
  const ItemInventory({Key? key, required this.inventory}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => InventoryDetail(
                      inventory: inventory,
                    )));
      },
      child: Card(
        elevation: 3,
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.white, Colors.grey[50]!],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            contentPadding: EdgeInsets.all(16),
            leading: CircleAvatar(
              backgroundColor: Color(0xFF607D8B),
              child: Icon(Icons.inventory_2, color: Colors.white),
            ),
            title: Text(
              inventory.nama!,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Color(0xFF607D8B),
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.attach_money, size: 16, color: Colors.green[700]),
                    Text(
                      "Rp. ${inventory.harga.toString()}",
                      style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.w600),
                    ),
                    SizedBox(width: 16),
                    Icon(Icons.inventory, size: 16, color: Colors.blue[700]),
                    Text(
                      "Stok: ${inventory.jumlah}",
                      style: TextStyle(color: Colors.blue[700]),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 14, color: Colors.grey[600]),
                    SizedBox(width: 4),
                    Text(
                      inventory.tanggalMasuk!,
                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                    ),
                  ],
                ),
              ],
            ),
            trailing: Icon(Icons.arrow_forward_ios, color: Color(0xFF607D8B)),
          ),
        ),
      ),
    );
  }
}
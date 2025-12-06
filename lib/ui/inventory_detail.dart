import 'package:flutter/material.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/bloc/inventory_bloc.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/model/inventory.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/ui/inventory_form.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/ui/inventory_page.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/widget/warning_dialog.dart';
// ignore: must_be_immutable
class InventoryDetail extends StatefulWidget {
  Inventory? inventory;
  InventoryDetail({Key? key, this.inventory}) : super(key: key);

  @override
  _InventoryDetailState createState() => _InventoryDetailState();
}

class _InventoryDetailState extends State<InventoryDetail> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Inventaris Athallah'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF607D8B), Color(0xFF90A4AE)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Icon(Icons.inventory_2, size: 80, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    widget.inventory!.nama!,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  _buildInfoCard(
                    icon: Icons.attach_money,
                    title: "Harga",
                    value: "Rp. ${widget.inventory!.harga.toString()}",
                    color: Colors.green,
                  ),
                  SizedBox(height: 12),
                  _buildInfoCard(
                    icon: Icons.inventory,
                    title: "Jumlah Stok",
                    value: "${widget.inventory!.jumlah.toString()} Unit",
                    color: Colors.blue,
                  ),
                  SizedBox(height: 12),
                  _buildInfoCard(
                    icon: Icons.calendar_today,
                    title: "Tanggal Masuk",
                    value: widget.inventory!.tanggalMasuk!,
                    color: Colors.orange,
                  ),
                  const SizedBox(height: 24),
                  _tombolHapusEdit(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({required IconData icon, required String title, required String value, required Color color}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color),
            ),
            SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF607D8B),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tombolHapusEdit() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Tombol Edit
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: ElevatedButton.icon(
              icon: Icon(Icons.edit),
              label: const Text("EDIT"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => InventoryForm(
                      inventory: widget.inventory!,
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        // Tombol Hapus
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: ElevatedButton.icon(
              icon: Icon(Icons.delete),
              label: const Text("HAPUS"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: () => confirmHapus(),
            ),
          ),
        ),
      ],
    );
  }

  void confirmHapus() {
    AlertDialog alertDialog = AlertDialog(
      content: const Text("Yakin ingin menghapus data ini?"),
      actions: [
        //tombol hapus
        OutlinedButton(
          child: const Text("Ya"),
          onPressed: () {
            InventoryBloc.deleteInventory(id: int.parse(widget.inventory!.id!)).then(
                (value) => {
                      Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const InventoryPage()))
                    }, onError: (error) {
              showDialog(
                  context: context,
                  builder: (BuildContext context) => const WarningDialog(
                        description: "Hapus gagal, silahkan coba lagi",
                      ));
            });
          },
        ),
        //tombol batal
        OutlinedButton(
          child: const Text("Batal"),
          onPressed: () => Navigator.pop(context),
        )
      ],
    );
    showDialog(builder: (context) => alertDialog, context: context);
  }
}
import 'package:flutter/material.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/bloc/inventory_bloc.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/model/inventory.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/ui/inventory_page.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/widget/warning_dialog.dart';

// ignore: must_be_immutable
class InventoryForm extends StatefulWidget {
  Inventory? inventory;
  InventoryForm({Key? key, this.inventory}) : super(key: key);

  @override
  _InventoryFormState createState() => _InventoryFormState();
}

class _InventoryFormState extends State<InventoryForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  String judul = "TAMBAH INVENTARIS";
  String tombolSubmit = "SIMPAN";
  final _namaTextboxController = TextEditingController();
  final _hargaTextboxController = TextEditingController();
  final _jumlahTextboxController = TextEditingController();
  final _tanggalMasukTextboxController = TextEditingController();

  @override
  void initState() {
    super.initState();
    isUpdate();
  }

  isUpdate() {
    if (widget.inventory != null) {
      setState(() {
        judul = "UBAH INVENTARIS";
        tombolSubmit = "UBAH";
        _namaTextboxController.text = widget.inventory!.nama!;
        _hargaTextboxController.text = widget.inventory!.harga.toString();
        _jumlahTextboxController.text = widget.inventory!.jumlah.toString();
        _tanggalMasukTextboxController.text = widget.inventory!.tanggalMasuk!;
      });
    } else {
      judul = "TAMBAH INVENTARIS";
      tombolSubmit = "SIMPAN";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(judul + " Athallah"),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Icon(
                      widget.inventory != null ? Icons.edit : Icons.add_box,
                      size: 64,
                      color: Color(0xFF607D8B),
                    ),
                    SizedBox(height: 16),
                    _namaTextField(),
                    SizedBox(height: 16),
                    _hargaTextField(),
                    SizedBox(height: 16),
                    _jumlahTextField(),
                    SizedBox(height: 16),
                    _tanggalMasukTextField(),
                    SizedBox(height: 24),
                    _buttonSubmit()
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Membuat Textbox Nama Inventaris
  Widget _namaTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Nama Inventaris"),
      keyboardType: TextInputType.text,
      controller: _namaTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Nama Inventaris harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Harga
  Widget _hargaTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Harga"),
      keyboardType: TextInputType.number,
      controller: _hargaTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Harga harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Jumlah
  Widget _jumlahTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Jumlah"),
      keyboardType: TextInputType.number,
      controller: _jumlahTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Jumlah harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Textbox Tanggal Masuk
  Widget _tanggalMasukTextField() {
    return TextFormField(
      decoration: const InputDecoration(labelText: "Tanggal Masuk (YYYY-MM-DD)"),
      keyboardType: TextInputType.datetime,
      controller: _tanggalMasukTextboxController,
      validator: (value) {
        if (value!.isEmpty) {
          return "Tanggal Masuk harus diisi";
        }
        return null;
      },
    );
  }

  //Membuat Tombol Simpan/Ubah
  Widget _buttonSubmit() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        child: _isLoading 
          ? SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
            )
          : Text(tombolSubmit, style: TextStyle(fontSize: 16)),
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(vertical: 16),
        ),
        onPressed: _isLoading ? null : () {
          var validate = _formKey.currentState!.validate();
          if (validate) {
            if (!_isLoading) {
              if (widget.inventory != null) {
                //kondisi update inventaris
                ubah();
              } else {
                //kondisi tambah inventaris
                simpan();
              }
            }
          }
        },
      ),
    );
  }

  simpan() {
    setState(() {
      _isLoading = true;
    });
    Inventory createInventory = Inventory(id: null);
    createInventory.nama = _namaTextboxController.text;
    createInventory.harga = int.parse(_hargaTextboxController.text);
    createInventory.jumlah = int.parse(_jumlahTextboxController.text);
    createInventory.tanggalMasuk = _tanggalMasukTextboxController.text;
    InventoryBloc.addInventory(inventory: createInventory).then((value) {
      Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => const InventoryPage()));
    }, onError: (error) {
      showDialog(
          context: context,
          builder: (BuildContext context) => const WarningDialog(
                description: "Simpan gagal, silahkan coba lagi",
              ));
    });
    setState(() {
      _isLoading = false;
    });
  }

  ubah() {
    setState(() {
      _isLoading = true;
    });
    Inventory updateInventory = Inventory(id: widget.inventory!.id!);
    updateInventory.nama = _namaTextboxController.text;
    updateInventory.harga = int.parse(_hargaTextboxController.text);
    updateInventory.jumlah = int.parse(_jumlahTextboxController.text);
    updateInventory.tanggalMasuk = _tanggalMasukTextboxController.text;
    InventoryBloc.updateInventory(inventory: updateInventory).then((value) {
      Navigator.of(context).push(MaterialPageRoute(
          builder: (BuildContext context) => const InventoryPage()));
    }, onError: (error) {
      showDialog(
          context: context,
          builder: (BuildContext context) => const WarningDialog(
                description: "Permintaan ubah data gagal, silahkan coba lagi",
              ));
    });
    setState(() {
      _isLoading = false;
    });
  }
}
import 'dart:convert';
import 'package:responsi_2_mobile_paket1_h1d023013/helpers/api.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/helpers/api_url.dart';
import 'package:responsi_2_mobile_paket1_h1d023013/model/inventory.dart';

class InventoryBloc {

  static Future<List<Inventory>> fetchInventory() async {
    String apiUrl = ApiUrl.listInventory;
    var response = await Api().get(apiUrl);
    var jsonObj = json.decode(response.body);
    List<dynamic> listInventory = (jsonObj as Map<String, dynamic>)['data'];
    List<Inventory> inventories = [];
    for (int i = 0; i < listInventory.length; i++) {
      inventories.add(Inventory.fromJson(listInventory[i]));
    }
    return inventories;
  }

  static Future addInventory({Inventory? inventory}) async {
    String apiUrl = ApiUrl.createInventory;
    var body = {
      "nama": inventory!.nama,
      "harga": inventory.harga.toString(),
      "jumlah": inventory.jumlah.toString(),
      "tanggal_masuk": inventory.tanggalMasuk
    };
    var response = await Api().post(apiUrl, body);
    var jsonObj = json.decode(response.body);
    return jsonObj['success'];
  }

  static Future updateInventory({required Inventory inventory}) async {
    String apiUrl = ApiUrl.updateInventory(int.parse(inventory.id!));
    print(apiUrl);
    var body = {
      "nama": inventory.nama,
      "harga": inventory.harga.toString(),
      "jumlah": inventory.jumlah.toString(),
      "tanggal_masuk": inventory.tanggalMasuk
    };
    print("Body : $body");
    var response = await Api().put(apiUrl, body);
    var jsonObj = json.decode(response.body);
    return jsonObj['success'];
  }

  static Future<bool> deleteInventory({int? id}) async {
    String apiUrl = ApiUrl.deleteInventory(id!);
    var response = await Api().delete(apiUrl);
    var jsonObj = json.decode(response.body);
    return (jsonObj as Map<String, dynamic>)['success'];
  }
}
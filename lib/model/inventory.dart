class Inventory {
  String? id;
  String? nama;
  int? harga;
  int? jumlah;
  String? tanggalMasuk;
  
  Inventory({
    this.id,
    this.nama,
    this.harga,
    this.jumlah,
    this.tanggalMasuk,
  });
  
  factory Inventory.fromJson(Map<String, dynamic> obj) {
    return Inventory(
      id: obj['id']?.toString(),
      nama: obj['nama'],
      harga: obj['harga'] is int ? obj['harga'] : int.tryParse(obj['harga']?.toString() ?? '0'),
      jumlah: obj['jumlah'] is int ? obj['jumlah'] : int.tryParse(obj['jumlah']?.toString() ?? '0'),
      tanggalMasuk: obj['tanggal_masuk'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nama': nama,
      'harga': harga,
      'jumlah': jumlah,
      'tanggal_masuk': tanggalMasuk,
    };
  }
}
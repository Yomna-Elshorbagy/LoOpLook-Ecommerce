import 'package:hive/hive.dart';
// here hive this class can be stored in box
@HiveType(typeId: 3)
class FavoriteItem extends HiveObject {
  //==> the index using by hive for reading or writing
  @HiveField(0) final int productId;
  @HiveField(1) final String title;
  @HiveField(2) final String thumbnail;
  @HiveField(3) final double price;
  @HiveField(4) final double rating;
  // ==> create the favourite with required arguments
  FavoriteItem({required this.productId, required this.title, required this.thumbnail, required this.price, required this.rating});
}
//==> required when using hive for custom class
class FavoriteItemAdapter extends TypeAdapter<FavoriteItem> {
  @override final int typeId = 3;
  //==> called when Hive loads an object from storage.
  @override FavoriteItem read(BinaryReader reader) {
    final n = reader.readByte(); //==> read how many fields exist
    //==> read in a map
    final f = <int,dynamic>{ for (int i=0;i<n;i++) reader.readByte(): reader.read() };
    //==> create from stored data
    return FavoriteItem(
      productId: f[0] as int,
      title: f[1] as String,
      thumbnail: f[2] as String,
      price: f[3] as double,
      rating: f[4] as double,
    );
  }
  @override void write(BinaryWriter writer, FavoriteItem obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)..write(obj.productId)
      ..writeByte(1)..write(obj.title)
      ..writeByte(2)..write(obj.thumbnail)
      ..writeByte(3)..write(obj.price)
      ..writeByte(4)..write(obj.rating);
  }
}

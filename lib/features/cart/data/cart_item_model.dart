import 'package:hive/hive.dart';
//==> Hive =>  a fast NoSQL local database used for persisting objects.

// here hive this class can be stored in box
@HiveType(typeId: 2)
class CartItem extends HiveObject {
  //==> the index using by hive for reading or writing
  @HiveField(0) final int productId;
  @HiveField(1) final String title;
  @HiveField(2) final double price;
  @HiveField(3) int quantity; //=> not final because it can be changed increase or decrease
  @HiveField(4) final String thumbnail;

  // ==> create the cart with required arguments
  CartItem({required this.productId, required this.title, required this.price, required this.quantity, required this.thumbnail});
}

//==> required when using hive for custom class
class CartItemAdapter extends TypeAdapter<CartItem> {
  @override final int typeId = 2;
  //==> called when Hive loads an object from storage.
  @override CartItem read(BinaryReader reader) {
    final n = reader.readByte(); //==> read how many fields exist
    //==> read in a map
    final f = <int,dynamic>{ for (int i=0;i<n;i++) reader.readByte(): reader.read() };
    //==> create from stored data
    return CartItem(
      productId: f[0] as int,
      title: f[1] as String,
      price: f[2] as double,
      quantity: f[3] as int,
      thumbnail: f[4] as String,
    );
  }
  @override void write(BinaryWriter writer, CartItem obj) {
    writer
      ..writeByte(5)
      ..writeByte(0)..write(obj.productId)
      ..writeByte(1)..write(obj.title)
      ..writeByte(2)..write(obj.price)
      ..writeByte(3)..write(obj.quantity)
      ..writeByte(4)..write(obj.thumbnail);
  }
}

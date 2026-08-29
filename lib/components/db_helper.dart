import '../models/products_cart.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbHelper {
    static Future<Database> database() async {
    final dbPath = await getDatabasesPath();
    return openDatabase(
      join(dbPath, 'cart.db'),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE cart(id TEXT , name TEXT, imageUrl TEXT, size TEXT, sizeID INTEGER, price TEXT, color TEXT, colorID INTEGER, quantity INTEGER)',
        );
      },
      version: 4,
      onUpgrade: (db, oldVersion, newVersion){

        if (oldVersion < newVersion) {

      db.execute("DROP TABLE IF EXISTS cart");
      db.execute(
        'CREATE TABLE cart(id TEXT , name TEXT, imageUrl TEXT, size TEXT, sizeID INTEGER, price TEXT, color TEXT, colorID INTEGER, quantity INTEGER)',
      );
    }

      }
    );
  }

  static Future<void> updateQtt(ListaProdutosCart produto) async {
    final db = await DbHelper.database();


    int updateCount = await db.rawUpdate('''
    UPDATE cart 
    SET quantity = quantity + ? 
    WHERE id = ? and size = ?
    ''', 
    [produto.quantity, produto.id, produto.size]);
  }

 

  static Future<void> insert(String table, Map<String, Object> data, ListaProdutosCart produto) async {
    final db = await DbHelper.database();

    int valida = await validaExistencia(produto);

    if(valida > 0){
      final result = await updateQtt(produto);

    }else{
      final result = await db.insert(table, data);

    }


  }

    static Future<void> delete(ListaProdutosCart item) async {
    final db = await DbHelper.database();
    final result = await db.delete('cart', where: 
    '${'id'} = ? and ${'size'} = ?',
    whereArgs: [
      item.id,
      item.size
    ]
    );

  }

  static Future<void> deleteAll() async {
    final db = await DbHelper.database();
    await db.delete('cart'); 
  }



static Future<void> update(ListaProdutosCart item) async {
    final db = await DbHelper.database();
    final result = await db.update('cart', item.toMap(), where: 
    '${'id'} = ? and ${'size'} = ?',
    whereArgs: [
      item.id,
      item.size
    ]
    );

  }

  static Future<List<ListaProdutosCart>> getAllProducts() async {
    final db = await DbHelper.database();
    final result = await db.query('cart');
    return result.map((json) => ListaProdutosCart.fromMap(json)).toList();
  }

   static Future<int> validaExistencia(ListaProdutosCart item) async {
    final db = await DbHelper.database();
    final result = await db.query('cart', where: 
    '${'id'} = ? and ${'size'} = ?',
    whereArgs: [
      item.id,
      item.size
    ]
    );
    return result.length;
  }
}

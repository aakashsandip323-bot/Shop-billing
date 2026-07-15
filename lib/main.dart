    import 'package:flutter/material.dart';

    void main() {
      runApp(MyApp());
    }

    class MyApp extends StatelessWidget {
      @override
      Widget build(BuildContext context) {
        return MaterialApp(
          title: 'Shop Bill',
          theme: ThemeData(primarySwatch: Colors.green),
          home: BillScreen(),
          debugShowCheckedModeBanner: false,
        );
      }
    }

    class BillScreen extends StatefulWidget {
      @override
      _BillScreenState createState() => _BillScreenState();
    }

    class _BillScreenState extends State<BillScreen> {
      TextEditingController itemController = TextEditingController();
      TextEditingController priceController = TextEditingController();
      TextEditingController qtyController = TextEditingController();
      List<Map> items = [];
      double total = 0;

      void addItem() {
        setState(() {
          double price = double.parse(priceController.text);
          int qty = int.parse(qtyController.text);
          double itemTotal = price * qty;
          items.add({'name': itemController.text, 'price': price, 'qty': qty, 'total': itemTotal});
          total += itemTotal;
          itemController.clear();
          priceController.clear();
          qtyController.clear();
        });
      }

      @override
      Widget build(BuildContext context) {
        return Scaffold(
          appBar: AppBar(title: Text('Dukan Bill App')),
          body: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(controller: itemController, decoration: InputDecoration(labelText: 'Item Ka Naam')),
                TextField(controller: priceController, decoration: InputDecoration(labelText: 'Price'), keyboardType: TextInputType.number),
                TextField(controller: qtyController, decoration: InputDecoration(labelText: 'Quantity'), keyboardType: TextInputType.number),
                SizedBox(height: 10),
                ElevatedButton(onPressed: addItem, child: Text('Item Add Karen')),
                Expanded(
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        title: Text(items[index]['name']),
                        subtitle: Text('Qty: ${items[index]['qty']} x Rs ${items[index]['price']}'),
                        trailing: Text('Rs ${items[index]['total']}'),
                      );
                    },
                  ),
                ),
                Text('Total: Rs $total', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        );
      }
    }

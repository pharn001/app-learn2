import 'package:flutter/material.dart';
class ShopHomePage extends StatefulWidget {
  const ShopHomePage({super.key});

  @override
  State<ShopHomePage> createState() => _ShopHomePageState();
}

class _ShopHomePageState extends State<ShopHomePage> {
  // ຂໍ້ມູນສິນຄ້າ (ເພີ່ມ Description)
  List<Map<String, dynamic>> products = [
    {"name": "ອາເມກາໂນ", "price": 38000, "image": "https://cdn.pixabay.com/photo/2017/05/12/08/29/coffee-2306471_1280.jpg", "desc": "ກາເຟດຳເຂັ້ມຂຸ້ນ ສົດຊື່ນ", "qty": 0},
    {"name": "ລາເຕ", "price": 40000, "image": "https://cdn.pixabay.com/photo/2017/09/04/18/39/coffee-2714970_1280.jpg", "desc": "ກາເຟປະສົມນົມ ນຸ້ມນວນ", "qty": 0},
    {"name": "ກາປູຊິໂນ", "price": 40000, "image": "https://cdn.pixabay.com/photo/2014/12/11/02/56/coffee-563797_1280.jpg", "desc": "ກາເຟຟອງນົມໜານຸ້ມ", "qty": 0},
    {"name": "ມອກຄາ", "price": 42000, "image": "https://cdn.pixabay.com/photo/2014/12/11/02/56/coffee-563797_1280.jpg", "desc": "ກາເຟປະສົມຊັອກໂກແລັດ", "qty": 0},
  ];

  String searchQuery = ""; // ຂໍ້ຄວາມຄົ້ນຫາ

  // ຂໍ້ 1: ຄິດໄລ່ລາຄາລວມ
  int get totalPrice {
    return products.fold(0, (sum, item) => sum + (item['price'] as int) * (item['qty'] as int));
  }

  // ຂໍ້ 1: ຄິດໄລ່ຈຳນວນຊິ້ນລວມ
  int get totalItems {
    return products.fold(0, (sum, item) => sum + (item['qty'] as int));
  }

  @override
  Widget build(BuildContext context) {
    // ຂໍ້ 4: ກັ່ນຕອງລາຍການຕາມການຄົ້ນຫາ
    List filteredProducts = products.where((p) => p['name'].contains(searchQuery)).toList();

    return Scaffold(
      appBar: AppBar(
  title: const Text('Coffee Shop'),
  actions: [
    Padding(
      padding: const EdgeInsets.only(right: 16.0, top: 8.0),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          const IconButton(
            icon: Icon(Icons.shopping_cart, size: 28),
            onPressed: null, // ใส่ฟังก์ชันเปิดตะกร้าที่นี่
          ),
          if (totalItems > 0)
            Positioned(
              right: 4,
              top: 4,
              child: Container(
                padding: const EdgeInsets.all(2),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(10),
                ),
                constraints: const BoxConstraints(
                  minWidth: 18,
                  minHeight: 18,
                ),
                child: Text(
                  '$totalItems',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
        ],
      ),
    ),
  ],
),
      body: Column(
        children: [
          // ຂໍ້ 4: TextField ຄົ້ນຫາ
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "ຄົ້ນຫາຊື່ກາເຟ...",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: (value) => setState(() => searchQuery = value),
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 10, mainAxisSpacing: 10,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final item = filteredProducts[index];
                return ProductCard(
                  product: item,
                  // ຂໍ້ 5: Visual Feedback ໂດຍການສົ່ງ qty ໄປກວດສອບສີ
                  onUpdate: () => setState(() {}), 
                );
              },
            ),
          ),
        ],
      ),
      // ຂໍ້ 1: ແຖບລາຄາລວມດ້ານລຸ່ມ
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(20),
        color: Colors.orange.shade100,
        child: Text(
          'ລາຄາລວມທັງໝົດ: ${totalPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} ກີບ',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange.shade900),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final VoidCallback onUpdate;

  const ProductCard({super.key, required this.product, required this.onUpdate});

  @override
  Widget build(BuildContext context) {
    bool hasOrder = product['qty'] > 0;

    return Card(
      // ຂໍ້ 5: ປ່ຽນສີຂອບເມື່ອມີການເລືອກ
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: hasOrder ? Colors.orange : Colors.transparent, width: 2),
      ),
      child: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: GestureDetector(
                  // ຂໍ້ 3: ໄປໜ້າລາຍລະອຽດ
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => DetailPage(product: product))),
                  child: Image.network(product['image'], fit: BoxFit.cover, width: double.infinity),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(product['name'], style: TextStyle(fontWeight: FontWeight.bold, color: hasOrder ? Colors.orange.shade900 : Colors.black)),
                    Text('${product['price']} ກີບ'),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(icon: Icon(Icons.remove_circle_outline), onPressed: () {
                          if (product['qty'] > 0) { product['qty']--; onUpdate(); }
                        }),
                        Text('${product['qty']}'),
                        IconButton(icon: Icon(Icons.add_circle_outline), onPressed: () {
                          product['qty']++; onUpdate();
                        }),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
          // ຂໍ້ 2: ປຸ່ມລຶບສິນຄ້າ (Reset)
          if (hasOrder) Positioned(
            right: 0, top: 0,
            child: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () { product['qty'] = 0; onUpdate(); },
            ),
          )
        ],
      ),
    );
  }
}

// ຂໍ້ 3: ໜ້າລາຍລະອຽດສິນຄ້າ
class DetailPage extends StatelessWidget {
  final Map<String, dynamic> product;
  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product['name'])),
      body: Column(
        children: [
          Image.network(product['image'], width: double.infinity, height: 300, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(product['name'], style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                SizedBox(height: 10),
                Text('ລາຄາ: ${product['price']} ກີບ', style: TextStyle(fontSize: 20, color: Colors.orange)),
                SizedBox(height: 20),
                Text('ຄຳອະທິບາຍ:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(product['desc'], style: TextStyle(fontSize: 16)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
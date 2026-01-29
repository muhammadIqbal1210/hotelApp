import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:hotelapp/detil_hotel.dart';

class HotelPage extends StatefulWidget {
  const HotelPage({super.key});

  @override
  State<HotelPage> createState() => _HotelPageState();
}

class _HotelPageState extends State<HotelPage> {
  List<dynamic> listHotel = [];

  Future<void> getAllHotel() async {
    String url = "http://10.0.2.2/uasiqbal/allhotel.php";
    try {
      final response = await http.get(Uri.parse(url));
      setState(() {
        listHotel = jsonDecode(response.body);
      });
    } catch (exec) {
      if (kDebugMode) {
        print(exec);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    getAllHotel();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List Hotel"), centerTitle: true),
      body: SingleChildScrollView(
        child: Center(
          child: GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemCount: listHotel.length,
            itemBuilder: (context, index) {
              final hotel = listHotel[index];
              final List<Widget> bintang = [];
              for (var i = 0; i < hotel['bintang']!; i++) {
                bintang.add(Icon(Icons.star, color: Colors.amber));
              }
              return GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetilHotel(hotel: hotel),
                  ),
                ),
                child: Card(
                  elevation: 5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 5,
                    children: [
                      Image.network(
                        hotel['gambar']!,
                        height: 110,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Padding(
                        padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 5,
                          children: [
                            Text(
                              hotel['nama']!,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Row(children: bintang),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    hotel['alamat'],
                                    maxLines: 1,
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                                Text(
                                  "Rp ${hotel['harga']}",
                                  style: TextStyle(
                                    color: Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

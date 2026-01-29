import 'package:flutter/material.dart';
import 'package:hotelapp/detil_hotel.dart';

class ListHotel extends StatelessWidget {
  const ListHotel({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> listHotel = [
      {
        "nama": "DORDO HOTEL",
        "bintang": 4,
        "harga": 680567,
        "alamat": "Jakarta Selatan, Kota Jakarta",
        "gambar": "lib/images/dordo.jpg",
        "ulasan": "4,7",
        "rating": 8.1,
      },
      {
        "nama": "Grand Mercure Hotel",
        "bintang": 5,
        "harga": 589000,
        "alamat": "Sibolga, Kota Sibolga",
        "gambar": "lib/images/grandmercure.jpg",
        "ulasan": "5,2",
        "rating": 8.8,
      },
      {
        "nama": "Harper Hotel",
        "bintang": 5,
        "harga": 800000,
        "alamat": " Cangsai , Semarang",
        "gambar": "lib/images/harper.jpg",
        "ulasan": "4,7",
        "rating": 8.5,
      },
      {
        "nama": "Pangeran Hotel",
        "bintang": 4,
        "harga": 890000,
        "alamat": "Padang Barat, Kota Padang",
        "gambar": "lib/images/pangeran.jpg",
        "ulasan": "5,8",
        "rating": 8.8,
      },
      {
        "nama": "Marriot Hotel",
        "bintang": 4,
        "harga": 500000,
        "alamat": "Sukorejo, Yogyakarta",
        "gambar": "lib/images/marriot.jpg",
        "ulasan": "4,2",
        "rating": 8.0,
      },
      {
        "nama": "Solo Garden Hotel",
        "bintang": 5,
        "harga": 750000,
        "alamat": "Surakarta, Kota Surakarta",
        "gambar": "lib/images/solo.jpg",
        "ulasan": "4.9",
        "rating": 8.9,
      },
    ];
    return Scaffold(
      appBar: AppBar(title: Text("List Hotel"), centerTitle: true),
      body: ListView.builder(
        itemCount: listHotel.length,
        itemBuilder: (context, index) {
          final hotel = listHotel[index];
          final List<Widget> bintang = [];
          for (var i = 0; i < hotel['bintang']!; i++) {
            bintang.add(Icon(Icons.star, color: Colors.amber, size: 13));
          }
          return ListTile(
            title: Row(
              spacing: 10,
              children: [
                Image.asset(
                  hotel['gambar'],
                  width: 100,
                  height: 90,
                  fit: BoxFit.cover,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        hotel['nama'],
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.house_outlined,
                                color: Colors.blue,
                                size: 15,
                              ),
                              Text(
                                "Hotel",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          Row(children: bintang),
                        ],
                      ),
                      Text(
                        hotel['alamat'],
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Rp ${hotel['harga']}",
                            style: TextStyle(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      DetilHotel(hotel: hotel),
                                ),
                              );
                            },
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              minimumSize: Size(80, 30),
                            ),
                            child: const Text("Pilih Kamar"),
                          ),
                        ],
                      ),
                      Row(
                        spacing: 10,
                        children: [
                          Text(
                            "(${hotel['ulasan']}rb ulasan)",
                            style: TextStyle(
                              color: Colors.grey.shade500,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "Mengesankan",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 12,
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
            trailing: Column(
              children: [
                Text(
                  "${hotel['rating']}/10",
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

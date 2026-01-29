import 'package:flutter/material.dart';

class DetilHotel extends StatelessWidget {
  final Map<String, dynamic> hotel;
  const DetilHotel({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    final List<Widget> bintang = [];
    for (var i = 0; i < hotel['bintang']!; i++) {
      bintang.add(Icon(Icons.star, color: Colors.amber));
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          hotel['nama']!,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10,
          children: [
            Image.network(
              hotel['gambar']!,
              width: double.infinity,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 10,
                children: [
                  Text(
                    hotel['nama'],
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Row(
                    children: [
                      Text(
                        "Hotel",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                          color: Colors.blue,
                        ),
                      ),
                      Row(children: bintang),
                    ],
                  ),
                  Text(
                    hotel['alamat'],
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Check-in:",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "Dari ${hotel['check_in']}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            "Check-out:",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            "Sebelum ${hotel['check_out']}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    "Fasilitas Kamar",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),

                  Text(hotel['fasilitas'], style: TextStyle(fontSize: 15)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

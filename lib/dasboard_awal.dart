import 'package:flutter/material.dart';
import 'package:boxies/biodata.dart';
class dasboard_awal extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      "Nama": "Eza Fadlan Maulana",
      "Jurusan": "Software Engginner",
      "Hobi": "Membantu",
      "image": "assets/Eza.jpg",
      "button":  Biodata(),
    },
    {
      "Nama": "Lulu Nu'aina lutfiah",
      "Jurusan": "Software Engginner",
      "Hobi": "Membaca",
      "image": "assets/lulu.jpg",
      "button":  Biodata(),
    },
    {
      "Nama": "Mohammad Rafhi Arboxies",
      "Jurusan": "Software Engginner",
      "Hobi": "Mancing",
      "image": "assets/ardi.jpg",
      "button":  Biodata(),
    },
    {
      "Nama": "Rienaldy Davis Manurung",
      "Jurusan": "Software Engginner",
      "Hobi": "Balap motor",
      "image": "assets/Rienaldy.jpg",
      "button":  Biodata(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("BoXieS")),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Daftar Anggota Boxies",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),Text("BoXieS adalah sekumpulan orang-orang istimewa",
            style: TextStyle(fontSize: 12,fontWeight: FontWeight.w300
            ,height: 2,

            )
            ),


            SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 kolom
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 0.65,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return Card(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 20),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: product["image"] != ""
                              ? Image.asset(
                            product["image"],
                            width: 120,
                            height: 120,
                            fit: BoxFit.cover,
                          )
                              : Icon(Icons.person, size: 50),
                        ),
                        SizedBox(height: 20),
                        Text(
                          product["Nama"],
                          style: TextStyle(fontWeight: FontWeight.bold),
                          textAlign: TextAlign.center,
                        ),
                        Text(product["Jurusan"]),
                        Text("Hobi: ${product["Hobi"]}"),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => product[Biodata()],
                                  ),
                              );

                            },
                            child: Text("Lihat Detail"),
                            style: ElevatedButton.styleFrom(
                              minimumSize: Size.fromHeight(35),
                            ),
                          ),
                        ),
                        SizedBox(height: 10),
                      ],
                    ),
                  );
                },
              ),

            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: Menure()));
}

class Menure extends StatefulWidget {
  const Menure({super.key});

  @override
  State<Menure> createState() => _MenureState();
}

class _MenureState extends State<Menure> {
  int prixtotal = 0;
  int nbrcmd = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mk03 Food Express"),
        backgroundColor: Colors.blue[900],
      ),
      body: Column(
        children: [
          // --- 1. LE HEADER (FIXE) ---
          Card(
            margin: const EdgeInsets.all(20),
            color: Colors.blue[50],
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    "Articles: $nbrcmd",
                    style: const TextStyle(fontSize: 18),
                  ),
                  Text(
                    "Total: $prixtotal €",
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // --- 2. LE MILIEU (LISTE) ---
          Expanded(
            child: ListView(
              children: [
                ListTile(
                  leading: const Icon(Icons.fastfood, color: Colors.orange),
                  title: const Text("Burger Gourmet"),
                  subtitle: const Text("10 €"),
                  trailing: IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green),
                    onPressed: () {
                      setState(() {
                        prixtotal += 10;
                        nbrcmd += 1;
                      });
                    },
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.local_pizza, color: Colors.red),
                  title: const Text("Pizza Margherita"),
                  subtitle: const Text("12 €"),
                  trailing: IconButton(
                    icon: const Icon(Icons.add_circle, color: Colors.green),
                    onPressed: () {
                      setState(() {
                        prixtotal += 12;
                        nbrcmd += 1;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          // --- 3. LE BAS (BOUTON FIXE) ---
          Padding(
            padding: const EdgeInsets.all(20),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {
                  // Navigation vers Page 2git add
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PagePaiement(total: prixtotal),
                    ),
                  );
                },
                child: const Text(
                  "VALIDER LA COMMANDE",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PagePaiement extends StatelessWidget {
  final int total;
  const PagePaiement({super.key, required this.total});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Facture")),
      body: Center(
        child: Text(
          "Total à payer : $total €",
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}

class pageprofit extends StatefulWidget {
  const pageprofit({super.key});

  @override
  State<pageprofit> createState() => _pageprofitState();
}

class _pageprofitState extends State<pageprofit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue[900],
        elevation: 1,
        title: const Text(
          "mon Profit",
          style: TextStyle(
            color: Colors.black54,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(12),
            color: Colors.grey,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 10,
                    backgroundColor: Colors.lightGreen,
                    child: Icon(
                      Icons.person_2_outlined,
                      color: Colors.blueGrey,

                      size: 70,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "christian mk",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'roboto',
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "developpeur",
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'roboto',
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

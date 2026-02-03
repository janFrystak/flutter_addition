import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple), // Opraveno .fromSeed
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'List View'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  // Kontrolery musí být definovány ZDE, ne uvnitř metody build,
  // jinak se při každém překreslení (setState) smažou data.
  final TextEditingController outController = TextEditingController();
  final Map<int, TextEditingController> controllers = {
    0: TextEditingController(),
    1: TextEditingController(),
    2: TextEditingController(),
    3: TextEditingController(),
    4: TextEditingController()
  };
  final Map<int, String> map = {
    0: "datum",
    1: "stav tachometru",
    2: "množství paliva",
    3: "cena za litr",
    4: "poznámky"
  };
  int value = 0;
  void calculateValue() {
    setState(() {
      TextEditingController? kmController = controllers[1];
      TextEditingController? fuelController = controllers[2];
      if(kmController != null && fuelController != null)
      {
      try {
        int fuelAmount = int.parse(fuelController.text);
        int kmAmount = int.parse(kmController.text);
        double value = (fuelAmount/kmAmount)*100;

        outController.text = "$value";
      }
      catch(e){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Nesprávné číslo")
            )
          );
      }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Couldnt get text")
            )
          );
      }
     
    });
  }
  void addCarState(){

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column( 
        children: [
          Expanded( 
            child: ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: map.length,
              separatorBuilder: (BuildContext context, int index) => const Divider(),
              itemBuilder: (BuildContext context, int index) {
                return Container(
                    height: 50,
                    color: const Color.fromARGB(199, 110, 196, 236),
                    child: TextFormField(
                        controller: controllers[index],
                        decoration: InputDecoration(labelText: map[index])));
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextFormField( 
              controller: outController,
              decoration: const InputDecoration(
                labelText: "Průměrná spotřeba na 100km",
                border: OutlineInputBorder(), 
              ),
              readOnly: true,
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: calculateValue,
        tooltip: 'Calculate',
        child: const Icon(Icons.calculate),
      ),
    );
  }
}

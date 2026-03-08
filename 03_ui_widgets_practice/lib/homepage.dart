import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  final bool isDarkmode;
  final VoidCallback onToggleTheme;
  const Homepage({
    required this.isDarkmode,
    required this.onToggleTheme,
    Key? key,
  }) : super(key: key);
  @override
  _HomepageState createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lets Practice"),
        actions: [
          //togle buttion creation in app bar
          IconButton(
            onPressed: widget.onToggleTheme,
            icon: Icon(
              widget.isDarkmode ? Icons.wb_sunny : Icons.nightlight_round,
            ),
            tooltip: widget.isDarkmode ? 'switch to light' : 'switch to dark',
          ),
        ],
      ),

      body: Column(
        children: [
          Stack(
            children: [
              Container(
                height: MediaQuery.of(context).size.height * 0.4,
                width: MediaQuery.of(context).size.width * 0.9,

                color: Colors.blue,
              ),
              Positioned(
                bottom: 20,
                right: 20,
                child: Container(color: Colors.white, child: Text("edit")),
              ),
            ],
          ),

          Center(
            child: Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text("Flutter"),
                subtitle: Text("flutter card practice"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),
            ),
          ),

          Expanded(
            child: GridView.builder(
              itemCount: 5,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemBuilder: (_, index) {
                return Card(
                  color: Colors.amber,
                  child: Center(child: Text("Item $index")),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

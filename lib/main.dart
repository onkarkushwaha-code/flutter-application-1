import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TerraIQ Agriculture',
      theme: ThemeData(primarySwatch: Colors.green),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => WelcomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.agriculture, size: 100, color: Colors.green),
            SizedBox(height: 20),
            Text('TerraIQ', style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.green[800])),
            SizedBox(height: 10),
            Text('Smart Agriculture Solution', style: TextStyle(fontSize: 16, color: Colors.green[600])),
            SizedBox(height: 30),
            CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(Colors.green)),
          ],
        ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.green, Colors.lightGreen],
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.agriculture, size: 80, color: Colors.white),
                SizedBox(height: 20),
                Text('Welcome to', style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.w300)),
                Text('TerraIQ', style: TextStyle(fontSize: 48, color: Colors.white, fontWeight: FontWeight.bold)),
                SizedBox(height: 20),
                Text('Your Smart Agriculture Companion', style: TextStyle(fontSize: 18, color: Colors.white70)),
                SizedBox(height: 40),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MainTabsScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.green,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: Text('Get Started', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MainTabsScreen extends StatefulWidget {
  @override
  _MainTabsScreenState createState() => _MainTabsScreenState();
}

class _MainTabsScreenState extends State<MainTabsScreen> {
  int _currentIndex = 0;
  final List<Widget> _tabs = [BluetoothScreen(), ModeScreen(), AboutScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('TerraIQ Agriculture'), backgroundColor: Colors.green),
      body: _tabs[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.bluetooth), label: 'Connect'),
          BottomNavigationBarItem(icon: Icon(Icons.agriculture), label: 'Modes'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'About'),
        ],
        selectedItemColor: Colors.green,
      ),
    );
  }
}

class BluetoothScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Row(children: [
                  Icon(Icons.bluetooth_disabled, color: Colors.red),
                  SizedBox(width: 10),
                  Text('Bluetooth Connection', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ]),
              ),
            ),
            SizedBox(height: 20),
            Text('Available Devices', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Column(children: [
                  Icon(Icons.device_unknown, size: 60, color: Colors.grey),
                  SizedBox(height: 10),
                  Text('TerraIQ_ESP32', style: TextStyle(fontSize: 16)),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {}, 
                    child: Text('Connect'), 
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green)
                  ),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ModeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(20.0),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          Text('Select Your Mode', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green[800])),
          SizedBox(height: 40),
          Card(
            child: InkWell(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CategoryScreen(mode: 'Farmer Mode'))),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(children: [
                  Icon(Icons.agriculture, size: 60, color: Colors.green),
                  SizedBox(height: 15),
                  Text('Farmer Mode', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.green)),
                  SizedBox(height: 10),
                  Text('Large scale farming with multiple crops', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600])),
                ]),
              ),
            ),
          ),
          SizedBox(height: 20),
          Card(
            child: InkWell(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CategoryScreen(mode: 'Gardener Mode'))),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Column(children: [
                  Icon(Icons.local_florist, size: 60, color: Colors.orange),
                  SizedBox(height: 15),
                  Text('Gardener Mode', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange)),
                  SizedBox(height: 10),
                  Text('Small scale gardening with focus on quality', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600])),
                ]),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class CategoryScreen extends StatefulWidget {
  final String mode;
  CategoryScreen({required this.mode});

  @override
  _CategoryScreenState createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String? _selectedCategory;
  final Map<String, List<String>> _crops = {
    'Fruits': ['Apple', 'Banana', 'Orange', 'Mango', 'Strawberry'],
    'Pulses': ['Soybean', 'Chickpea', 'Lentil', 'Peas', 'Bean'],
    'Vegetables': ['Tomato', 'Potato', 'Onion', 'Carrot', 'Cabbage'],
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Select Category - ${widget.mode}'), backgroundColor: Colors.green),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Choose Crop Category:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          Wrap(spacing: 10, runSpacing: 10, children: _crops.keys.map((category) {
            return ChoiceChip(
              label: Text(category),
              selected: _selectedCategory == category,
              onSelected: (selected) => setState(() => _selectedCategory = selected ? category : null),
              selectedColor: Colors.green,
              labelStyle: TextStyle(color: _selectedCategory == category ? Colors.white : Colors.black),
            );
          }).toList()),
          SizedBox(height: 30),
          if (_selectedCategory != null) ...[
            Text('Select Crop:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            Expanded(child: ListView.builder(itemCount: _crops[_selectedCategory]!.length, itemBuilder: (context, index) {
              String crop = _crops[_selectedCategory]![index];
              return Card(
                child: ListTile(
                  leading: Icon(Icons.eco, color: Colors.green),
                  title: Text(crop),
                  trailing: Icon(Icons.arrow_forward),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => CropScreen(mode: widget.mode, category: _selectedCategory!, crop: crop))),
                ),
              );
            })),
          ],
        ]),
      ),
    );
  }
}

class CropScreen extends StatefulWidget {
  final String mode, category, crop;
  CropScreen({required this.mode, required this.category, required this.crop});

  @override
  _CropScreenState createState() => _CropScreenState();
}

class _CropScreenState extends State<CropScreen> {
  double _temp = 25.0, _humidity = 60.0, _moisture = 45.0;
  double _phosphate = 0, _iron = 0, _magnesium = 0;

  void _showNutrientDialog() {
    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text('Enter Nutrient Levels'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(decoration: InputDecoration(labelText: 'Phosphate (ppm)'), keyboardType: TextInputType.number, onChanged: (text) => setState(() => _phosphate = double.tryParse(text) ?? 0)),
        TextField(decoration: InputDecoration(labelText: 'Iron (ppm)'), keyboardType: TextInputType.number, onChanged: (text) => setState(() => _iron = double.tryParse(text) ?? 0)),
        TextField(decoration: InputDecoration(labelText: 'Magnesium (ppm)'), keyboardType: TextInputType.number, onChanged: (text) => setState(() => _magnesium = double.tryParse(text) ?? 0)),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel')),
        ElevatedButton(onPressed: () { Navigator.pop(context); _showSolution(); }, child: Text('Submit')),
      ],
    ));
  }

  void _showSolution() {
    String solution = 'Recommended for ${widget.crop}:\n\n';
    if (_phosphate < 30) solution += '• Add phosphate fertilizer (DAP)\n';
    if (_iron < 20) solution += '• Apply iron chelates\n';
    if (_magnesium < 25) solution += '• Add magnesium sulfate\n';
    if (_moisture < 30) solution += '• Increase irrigation frequency\n';
    if (_temp > 35) solution += '• Provide shade during peak hours\n';
    if (solution == 'Recommended for ${widget.crop}:\n\n') solution = 'Soil conditions are optimal for ${widget.crop}!';
    
    showDialog(context: context, builder: (context) => AlertDialog(
      title: Text('Soil Analysis'), 
      content: SingleChildScrollView(child: Text(solution)), 
      actions: [ElevatedButton(onPressed: () => Navigator.pop(context), child: Text('OK'), style: ElevatedButton.styleFrom(backgroundColor: Colors.green))],
    ));
  }

  Widget _buildGauge(String title, double value, String unit, Color color) {
    return Expanded(child: Card(child: Padding(
      padding: EdgeInsets.all(10.0),
      child: Column(children: [
        Text(title, style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 10),
        Text('${value.toStringAsFixed(1)}$unit', style: TextStyle(fontSize: 20, color: color)),
        SizedBox(height: 10),
        LinearProgressIndicator(value: value / (title == 'Temperature' ? 50 : 100), backgroundColor: Colors.grey[300], valueColor: AlwaysStoppedAnimation<Color>(color)),
      ]),
    )));
  }

  Widget _buildNutrientBar(String name, double value, double max, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.0),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('$name: ${value.toStringAsFixed(1)} ppm'),
        LinearProgressIndicator(value: value / max, backgroundColor: Colors.grey[300], valueColor: AlwaysStoppedAnimation<Color>(color)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('${widget.crop} Details'), backgroundColor: Colors.green),
      body: Padding(padding: EdgeInsets.all(16.0), child: SingleChildScrollView(child: Column(children: [
        Row(children: [
          _buildGauge('Temperature', _temp, '°C', Colors.red),
          _buildGauge('Humidity', _humidity, '%', Colors.blue),
          _buildGauge('Moisture', _moisture, '%', Colors.green),
        ]),
        SizedBox(height: 20),
        Card(child: Padding(padding: EdgeInsets.all(16.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Nutrient Levels', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          _buildNutrientBar('Phosphate', _phosphate, 50, Colors.orange),
          _buildNutrientBar('Iron', _iron, 40, Colors.purple),
          _buildNutrientBar('Magnesium', _magnesium, 45, Colors.teal),
          SizedBox(height: 15),
          ElevatedButton(
            onPressed: _showNutrientDialog, 
            child: Text('Enter Nutrient Levels'), 
            style: ElevatedButton.styleFrom(backgroundColor: Colors.green)
          ),
        ]))),
        SizedBox(height: 20),
        Card(child: Padding(padding: EdgeInsets.all(16.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Crop Information', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Text('Mode: ${widget.mode}'), 
          Text('Category: ${widget.category}'), 
          Text('Crop: ${widget.crop}'), 
          Text('Ideal pH: 6.0-7.0'), 
          Text('Harvest Time: 90-120 days'),
          SizedBox(height: 10),
          Text('Optimal Conditions:', style: TextStyle(fontWeight: FontWeight.bold)),
          Text('• Temperature: 20-30°C'),
          Text('• Moisture: 40-70%'),
          Text('• Humidity: 50-80%'),
        ]))),
      ]))),
    );
  }
}

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(padding: EdgeInsets.all(20.0), child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
        Icon(Icons.agriculture, size: 80, color: Colors.green),
        SizedBox(height: 20),
        Text('TerraIQ Agriculture', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.green[800])),
        SizedBox(height: 10), Text('Version 1.0.0', style: TextStyle(fontSize: 16, color: Colors.grey)),
        SizedBox(height: 30),
        Card(child: Padding(padding: EdgeInsets.all(16.0), child: Column(children: [
          ListTile(leading: Icon(Icons.phone_android), title: Text('Mobile App'), subtitle: Text('Flutter with Bluetooth')),
          ListTile(leading: Icon(Icons.memory), title: Text('Hardware'), subtitle: Text('ESP32 with Sensors')),
          ListTile(leading: Icon(Icons.analytics), title: Text('Features'), subtitle: Text('Real-time monitoring & Analytics')),
        ]))),
        SizedBox(height: 20),
        Text('TerraIQ helps farmers and gardeners monitor crop conditions, analyze soil nutrients, and get intelligent recommendations for better yield and plant health.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16)),
        SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {}, 
          child: Text('Contact Support'), 
          style: ElevatedButton.styleFrom(backgroundColor: Colors.green)
        ),
      ])),
    );
  }
}
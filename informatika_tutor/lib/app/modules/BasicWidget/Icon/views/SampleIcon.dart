import 'package:flutter/material.dart';

class SampleIcon extends StatefulWidget {
  const SampleIcon({super.key});

  @override
  State<SampleIcon> createState() => _SampleIconState();
}

class _SampleIconState extends State<SampleIcon> {
  double _size = 24.0;
  Color _color = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Icon Widget')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text('Size: '),
                        Expanded(
                          child: Slider(
                            value: _size,
                            min: 16.0,
                            max: 64.0,
                            onChanged: (value) => setState(() => _size = value),
                          ),
                        ),
                        Text(_size.toInt().toString()),
                      ],
                    ),
                    Row(
                      children: [
                        const Text('Color: '),
                        DropdownButton<Color>(
                          value: _color,
                          onChanged: (color) => setState(() => _color = color!),
                          items: const [
                            DropdownMenuItem(
                              value: Colors.blue,
                              child: Text('Blue'),
                            ),
                            DropdownMenuItem(
                              value: Colors.red,
                              child: Text('Red'),
                            ),
                            DropdownMenuItem(
                              value: Colors.green,
                              child: Text('Green'),
                            ),
                            DropdownMenuItem(
                              value: Colors.orange,
                              child: Text('Orange'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.count(
                crossAxisCount: 4,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  Column(
                    children: [
                      Icon(Icons.home, size: _size, color: _color),
                      const Text('home', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.favorite, size: _size, color: _color),
                      const Text('favorite', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.star, size: _size, color: _color),
                      const Text('star', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.settings, size: _size, color: _color),
                      const Text('settings', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.person, size: _size, color: _color),
                      const Text('person', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.email, size: _size, color: _color),
                      const Text('email', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.phone, size: _size, color: _color),
                      const Text('phone', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.search, size: _size, color: _color),
                      const Text('search', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.add, size: _size, color: _color),
                      const Text('add', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.delete, size: _size, color: _color),
                      const Text('delete', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.edit, size: _size, color: _color),
                      const Text('edit', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.share, size: _size, color: _color),
                      const Text('share', style: TextStyle(fontSize: 12)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

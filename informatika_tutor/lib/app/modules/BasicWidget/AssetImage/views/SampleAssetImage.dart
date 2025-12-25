import 'package:flutter/material.dart';

class SampleAssetImage extends StatefulWidget {
  const SampleAssetImage({super.key});

  @override
  State<SampleAssetImage> createState() => _SampleAssetImageState();
}

class _SampleAssetImageState extends State<SampleAssetImage> {
  BoxFit _fit = BoxFit.cover;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('AssetImage Widget')),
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
                        const Text('Fit: '),
                        DropdownButton<BoxFit>(
                          value: _fit,
                          onChanged: (fit) => setState(() => _fit = fit!),
                          items: const [
                            DropdownMenuItem(
                              value: BoxFit.cover,
                              child: Text('Cover'),
                            ),
                            DropdownMenuItem(
                              value: BoxFit.contain,
                              child: Text('Contain'),
                            ),
                            DropdownMenuItem(
                              value: BoxFit.fill,
                              child: Text('Fill'),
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
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image(
                        image: const AssetImage(
                          'assets/images/flutter_logo.png',
                        ),
                        fit: _fit,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.grey[200],
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.image, size: 48, color: Colors.grey),
                                Text(
                                  'Asset not found',
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image(
                        image: const AssetImage('assets/icons/app_icon.png'),
                        fit: _fit,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.blue[50],
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.apps, size: 48, color: Colors.blue),
                                Text(
                                  'App Icon(placeholder)',
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image(
                        image: const AssetImage('assets/images/background.jpg'),
                        fit: _fit,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.green[50],
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.landscape,
                                  size: 48,
                                  color: Colors.green,
                                ),
                                Text(
                                  'Background(placeholder)',
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image(
                        image: const AssetImage('assets/images/profile.png'),
                        fit: _fit,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.purple[50],
                            child: const Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.person,
                                  size: 48,
                                  color: Colors.purple,
                                ),
                                Text(
                                  'Profile(placeholder)',
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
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

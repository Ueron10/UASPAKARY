import 'package:flutter/material.dart';

class SampleText extends StatefulWidget {
  const SampleText({super.key});

  @override
  State<SampleText> createState() => _SampleTextState();
}

class _SampleTextState extends State<SampleText> {
  double _fontSize = 16.0;
  FontWeight _fontWeight = FontWeight.normal;
  TextAlign _textAlign = TextAlign.left;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Text Widget')),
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
                        const Text('Font Size: '),
                        Expanded(
                          child: Slider(
                            value: _fontSize,
                            min: 12.0,
                            max: 32.0,
                            onChanged: (value) =>
                                setState(() => _fontSize = value),
                          ),
                        ),
                        Text(_fontSize.toInt().toString()),
                      ],
                    ),
                    Row(
                      children: [
                        const Text('Weight: '),
                        DropdownButton<FontWeight>(
                          value: _fontWeight,
                          onChanged: (weight) =>
                              setState(() => _fontWeight = weight!),
                          items: const [
                            DropdownMenuItem(
                              value: FontWeight.normal,
                              child: Text('Normal'),
                            ),
                            DropdownMenuItem(
                              value: FontWeight.bold,
                              child: Text('Bold'),
                            ),
                            DropdownMenuItem(
                              value: FontWeight.w300,
                              child: Text('Light'),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const Text('Align: '),
                        DropdownButton<TextAlign>(
                          value: _textAlign,
                          onChanged: (align) =>
                              setState(() => _textAlign = align!),
                          items: const [
                            DropdownMenuItem(
                              value: TextAlign.left,
                              child: Text('Left'),
                            ),
                            DropdownMenuItem(
                              value: TextAlign.center,
                              child: Text('Center'),
                            ),
                            DropdownMenuItem(
                              value: TextAlign.right,
                              child: Text('Right'),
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
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Text(
                      'Customizable Text',
                      style: TextStyle(
                        fontSize: _fontSize,
                        fontWeight: _fontWeight,
                      ),
                      textAlign: _textAlign,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Default Text Style',
                      style: TextStyle(fontSize: 18),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Styled Text with Colors',
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Text with Decoration',
                      style: TextStyle(
                        fontSize: 18,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.red,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'This is a very long text that demonstrates text overflow behavior when the text exceeds the available width',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Italic Text',
                      style: TextStyle(
                        fontSize: 18,
                        fontStyle: FontStyle.italic,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

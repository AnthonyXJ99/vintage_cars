import 'package:flutter/material.dart';
import 'package:vintaje_cars/models/custom_card.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

class DetailsScreen extends StatefulWidget {
  final CustomCard card;

  const DetailsScreen({super.key, required this.card});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late Flutter3DController _controller;
  bool _isTopDownView = true;

  @override
  void initState() {
    super.initState();
    _controller = Flutter3DController();
    _setTopDownView();
  }

  void _setTopDownView() {
    _controller.setCameraOrbit(0, 90, 5);
  }

  void _setDefaultView() {
    _controller.resetCameraOrbit();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.card.title),
        actions: [
          IconButton(
            icon: Icon(_isTopDownView ? Icons.threesixty : Icons.arrow_downward),
            onPressed: () {
              setState(() {
                _isTopDownView = !_isTopDownView;
                if (_isTopDownView) {
                  _setTopDownView();
                } else {
                  _setDefaultView();
                }
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Flutter3DViewer(
              controller: _controller,
              src: widget.card.image,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              widget.card.description,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ],
      ),
    );
  }
}
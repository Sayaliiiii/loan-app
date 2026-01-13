import 'package:flutter/material.dart';

import '../../data/model/loan_application_json_model.dart';
import '../../domain/entities/recent_application.dart';
import 'back_card.dart';
import 'card_conatiner.dart';
import 'front_card.dart';

class FlipCard extends StatefulWidget {
  final LoanApplicationEntity? application;

  const FlipCard({required this.application});

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  void _flip() {
    if (_isFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    _isFront = !_isFront;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _flip,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final angle = _controller.value * 3.1416;

          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001) // perspective
              ..rotateY(angle),
            child: angle <= 1.57
                ? CardContainer(
              child: FrontCard(application: widget.application),
            )
                : Transform(
              alignment: Alignment.center,
              transform: Matrix4.rotationY(3.1416),
              child: CardContainer(
                child: BackCard(application: widget.application),
              ),
            ),
          );
        },
      ),
    );
  }
}

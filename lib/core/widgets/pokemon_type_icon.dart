import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class PokemonTypeIcon extends StatelessWidget {
  const PokemonTypeIcon({
    required this.width,
    required this.height,
    required this.primaryType,
    super.key,
  });

  final String primaryType;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (bounds) => LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white,
          Colors.white.withValues(alpha: 0),
        ],
      ).createShader(bounds),
      child: SvgPicture.asset(
        'assets/type_icons/$primaryType.svg',
        width: width,
        height: height,
      ),
    );
  }
}

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';

class NowPlayingSlider extends StatefulWidget {
  const NowPlayingSlider({super.key});

  @override
  State<NowPlayingSlider> createState() => _NowPlayingSliderState();
}

class _NowPlayingSliderState extends State<NowPlayingSlider> {
  double _value = 0.35;

  @override
  Widget build(BuildContext context) {
    return Slider(
      value: _value,
      activeColor: AppColors.accent,
      inactiveColor: AppColors.tileGradientEnd,
      onChanged: (value) => setState(() => _value = value),
    );
  }
}

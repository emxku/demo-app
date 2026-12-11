import 'package:material_ui/material_ui.dart';

import '../model/image_region.dart';

//обрезка фотки в момет редера
class RegionImage extends StatelessWidget {
  const RegionImage({super.key, required this.region, this.fit = BoxFit.cover});
  final ImageRegion region;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRect(
      child: FittedBox(
        fit: fit,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: region.rect.width,
          height: region.rect.height,
          child: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              Positioned(
                left: -region.rect.left,
                top: -region.rect.top,
                width: region.sourceSize.width,
                height: region.sourceSize.height,
                child: Image.asset(
                  region.asset,
                  fit: BoxFit.fill,
                  filterQuality: FilterQuality.medium,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

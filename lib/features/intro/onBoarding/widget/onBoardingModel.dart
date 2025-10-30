import 'package:se7ty/core/utils/assets.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.image,
    required this.title,
    required this.description,
  });
}

List<OnboardingModel> onboardingList = [
  OnboardingModel(
    image: AppAssets.on1SVG,
    title: 'ابحث عن دكتور متخصص',
    description:
        'اكتشف مجموعة واسعة من الأطباء الخبراء والمتخصصين في مختلف المجالات.',
  ),
  OnboardingModel(
    image: AppAssets.on2SVG,
    title: 'سهولة الحجز',
    description: 'احجز المواعيد بضغطة زرار في أي وقت وفي أي مكان.',
  ),
  OnboardingModel(
    image: AppAssets.on3SVG,
    title: 'آمن وسري',
    description: 'كن مطمئنًا لأن خصوصيتك وأمانك هما أهم أولوياتنا.',
  ),
];

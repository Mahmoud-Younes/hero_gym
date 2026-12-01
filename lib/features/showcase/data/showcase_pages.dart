import 'package:flutter/material.dart';

/// محتوى شاشة العرض: المشكلة ثم الحل ثم الأثر القابل للقياس.
class ShowcasePageData {
  final String kicker;
  final String title;
  final String body;
  final String proof;
  final IconData icon;

  const ShowcasePageData({
    required this.kicker,
    required this.title,
    required this.body,
    required this.proof,
    required this.icon,
  });
}

const List<ShowcasePageData> kShowcasePages = [
  ShowcasePageData(
    kicker: 'المشكلة',
    title: 'الورقة والكلام',
    body: 'العضو يعرف حالة اشتراكه من المدرب، والتاريخ في دفتر الكاشير. '
        'أي تأخير في الكلام يصبح شكوى، وأي سؤال يحتاج إجابة بشرية.',
    proof: 'ثلاثة مصادر، ولا واحد موقّع',
    icon: Icons.description_outlined,
  ),
  ShowcasePageData(
    kicker: 'الحل',
    title: 'مصدر واحد وإجراء واحد',
    body: 'رقم الأيام محسوب من تاريخ انتهاء على السيرفر، وطابع "آخر تحديث" '
        'يُعرض بصدق عند انقطاع الاتصال. إجراء واحد يُرسل للإدارة ويرجع له رد.',
    proof: 'كل تعديل باسم وسبب وأثر قابل للتحقق',
    icon: Icons.bolt_outlined,
  ),
  ShowcasePageData(
    kicker: 'الأثر',
    title: 'القياس قبل البناء',
    body: 'قواعد قرار موقّعة، ثلاث مجموعات قياس، وحد أدنى ٧ حالات مكتملة. '
        'البناء مشروط بقرار مكتوب من صاحب الجيم، لا بانطباع.',
    proof: 'تاريخ القرار ٢٠٢٧-٠١-١١',
    icon: Icons.insights_outlined,
  ),
];

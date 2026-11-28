---
version: 1
slug: "lib-features-admin-ui-admin-screen-dart"
primary_target: "lib/features/admin/ui/admin_screen.dart"
related_targets: ["lib/features/member/ui/member_screen.dart"]
---

# Admin screen

Scope: `lib/features/admin/ui/admin_screen.dart` · Mode: Operate · Device: tablet 840x1260

Audience: أحمد (مالك الشيت) ومحمود (صاحب القرار) وسارة (مالك Firebase)، يعملون عند الاستقبال على جهاز لوحي. Job: نشر الخدمات وتصحيح الاشتراكات ومراجعة الإجراء. Action: فتح الصف المضاء وختمه بحالة. Content: جدول أعضاء بحالة التحقق، صف يحتاج إجراءً، فلاتر فوق الجدول، سجل تغييرات بسبب وactor، وشريط وسيلة状态. Constraints: وضع إدارة داخل نفس تطبيق أندرويد؛ توجيه حسب الدور؛ كل تعديل معاملة مع audit؛ لا إجراء نهائي قبل ٢٠٢٧-٠١-١١؛ Material 3؛ RTL؛ أهداف ٤٨dp. Direction: اللوحة الحية. Memorable moment: صف واحد مضاء في جدول كثيف. Unresolved: من يراجع الإجراءات بعد القرار.

## Direction contract

THESIS: لوحة إدارة تعمل لا لوحة زخرفية؛ الصف المضاء هو العمل الوحيد المطلوب الآن، والباقي حقيقة ثابتة لا تُعدَّل بالصدفة.

OWN-WORLD: نفس أرضية اللوحة الحية، كثافة أعلى، أرقام جدولية في أعمدة، كهرماني للصف النشط، أحمر للمتأخر، أخضر للمتحقق. شريط الوسيلة يشرح الحالات، وقواعد رفيعة تفصل الصفوف.

STORY: الإداري يرى ما يحتاج تدخلاً فوراً، يفتحه، يسجّل سبباً، ويختمه. لا يضيع في Firestore Console.

FIRST VIEWPORT: شريط تنقل جانبي بثلاث وجهات (نظرة عامة/الأعضاء/الخدمات)؛ جدول حالة بصف مضاء واحد وفلاتر أعلى الجدول؛ مراجعة الإجراء في لوحة سفلية بخانتَي سبب وتأكيد.

FORM: Material 3 navigation rail على 840x1260، اتجاه RTL، seed:b81333a026cbcbc5.

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance

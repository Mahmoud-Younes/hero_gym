---
version: 1
slug: "lib-features-member-ui-member-screen-dart"
primary_target: "lib/features/member/ui/member_screen.dart"
related_targets: ["lib/features/admin/ui/admin_screen.dart"]
---

# Member screen

Scope: `lib/features/member/ui/member_screen.dart` · Mode: Operate · Device: phone 390x844

Audience: عضو جيم عربي على هاتف أندرويد، غالباً أثناء التنقل. Job: يعرف حالة اشتراكه وينفّذ إجراءً واحداً. Action: يضغط الصف المضاء ويؤكد. Content: نوع الاشتراك، الأيام المتبقية + آخر تحديث، حالة التحقق، فتحة إجراء قابلة للتبديل، وسيلة状态 من ثلاثة رموز. Constraints: لا يُحسم الإجراء قبل ٢٠٢٧-٠١-١١؛ لا FCM token في الواجهة؛ لا حساب بالساعة المحلية؛ Material 3؛ RTL؛ أهداف لمس ٤٨dp. Direction: اللوحة الحية. Memorable moment: صف واحد مضاء بين صفوف ساكنة. Unresolved: أي إجراء يُهيّأ في الفتحة.

## Direction contract

THESIS: شاشة العضو قناة إجراء لا كتالوج عرض. نرفض ثلاثة أزرار متساوية وبطاقة تشخيص تقنية، ونجعل الإجراء الوحيد صفاً مضاءً واحداً.

OWN-WORLD: أرضية أردوازية، سطح أفتح درجة، أرقام بيضاء جدولية، كهرماني للإجراء، أحمر للمنتهي، أخضر للمتحقق. قواعد شعرية رفيعة وتباعد متماسك، وشريط وسيلة状态 من ثلاثة swatches يشرح الألوان.

STORY: يفهم العضو في نظرة: كم بقي له، متى حدّثنا الرقم، وماذا يفعل الآن. التأكيد يختم الصف بحالة قيد المراجعة بدل أن يختفي.

FIRST VIEWPORT: شريط علوي بالاسم وحالة التحقق؛ رقم الأيام كبير مع وسم آخر تحديث؛ صف واحد مضاء يحمل زر الإجراء في النصف السفلي من الشاشة؛ شريط الوسيلة أسفله. الخدمات في وجهة تنقل ثانية لا قائمة طويلة.

FORM: Material 3 على شاشة 390x844، اتجاه RTL، seed:b81333a026cbcbc5.

FINISH: unreviewed and undocumented is unfinished; this build ends with the finish review, the verdict, DESIGN.md, and every shipping raster carrying its provenance

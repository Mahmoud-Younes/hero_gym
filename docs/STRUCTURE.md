# هيكل المشروع وسير العمل

هذا الملف هو المرجع السريع لأي تعديل في `hero_gym`. الهدف: تجد الملف الذي تريده خلال ثواني، وتضيف ميزة جديدة دون أن تلمس بقية التطبيق.

## ١. قاعدة الميزة الواحدة

كل ميزة داخل `lib/features/<feature>/` لها نفس الشكل:

```
features/<feature>/
├── data/
│   ├── models/     نماذج Firestore (fromMap / toMap)
│   └── repos/      العقد + التنفيذ الحقيقي + التنفيذ الوهمي
├── domain/
│   └── usecases/   حالة استخدام واحدة لكل فعل
├── logic/          Cubit / State (freezed)
└── ui/
    ├── <feature>_screen.dart
    └── widgets/    مكوّنات خاصة بالميزة فقط
```

أي مكوّن مشترك بين ميزتين يروح `lib/core/widgets/` لا يروح نسخة في كل ميزة. هذه هي القاعدة التي يستخدمها المرجع `doc_doc/lib/features`.

## ٢. مجلدات core

| المجلد | 내용ه |
| ------ | ----- |
| `core/di/` | `setupInjector({useMock})` — نقطة التركيب الوحيدة |
| `core/routing/` | `routes.dart` + `app_router.dart` (إنتاج) + `demo_router.dart` (عرض) |
| `core/theming/` | `GymTokens` و`GymTheme` — لا قيم hex داخل الشاشات |
| `core/widgets/` | المكوّنات المشتركة: الصف المضاء، الوسم، الرقم الكبير، حالات العرض |
| `core/helpers/` | `spacing.dart` و`app_date.dart` (عرض فقط) |
| `core/service/` | الكاش، واجهة التنبيه + تنفيذيها (إنتاج/وهمي) |
| `core/app/` | `AuthGate` للإنتاج، `DemoApp` و`DemoConfig` للعرض |

قواعد التصميم الكاملة في `DESIGN.md`، ومنطق المنتج في `PRODUCT.md`.

## ٣. مدخلان للتشغيل

```bash
# النسخة الحقيقية (Firebase)
flutter run

# العرض التجريبي الكامل — بدون Firebase وبدون إعداد إضافي
flutter run -t lib/main_demo.dart
```

المدخل الوهمي يسجّل في DI بدائل في الذاكرة لكل مستودع، فيعمل التطبيق حتى لو المشروع المشترك `sahety-ba784` غير متاح. التعديلات في العرض تبقى داخل الجلسة فقط.

## ٤. إضافة ميزة جديدة ( checklist )

1. أنشئ `data/models` ثم `data/repos` (العقد + `Firebase...` + `Mock...`).
2. أضف حالة الاستخدام في `domain/usecases`.
3. اعمل `logic/` بـ Cubit واضح، وافصل المستمع في `ui/widgets/*_bloc_listener.dart`.
4. سجّل كل شيء في `core/di/dependency_injection.dart` (فرع useMock أولاً).
5. أضف اختبار وحدة للمستودع الوهمي واختبار widget للشاشة.
6. فرع جديد، commit، ثم PR — حتى لو التغيير صغير.

## ٥. الإشعارات (مقتبسة من `asroo_store` ومكيّفة مع المشروع)

```
core/service/push_notification/
├── firebase_cloud_messaging.dart   إذن + معالجات المقدمة/الخلفية/الإغلاق + توكن الجهاز
├── push_message.dart               رسالة محايدة بين FCM والواجهة
└── push_navigation.dart            فتح صندوق الإشعارات عند النقر
features/member/data/repos/notification_repo.dart   حفظ التوكن + سجل الأحداث + الصندوق
features/notifications/                             الجرس والصندوق وCubit القائمة
firebase/functions/src/notifications.ts              رد موجّه بعد مراجعة الإجراء
```

الفرق الجوهري عن `asroo_store`: لا يوجد موضوع بث عام (`asroo-store`) ولا إرسال بالجملة. هنا الرسالة تذهب لتوكن عضو واحد في `fcm_tokens/{uid}` بعد أن يغيّر الإداري حالة طلبه، ويُسجّل الحدث في `notifications_log` مع نتيجة الإرسال. الإشعار المحلي يُعرض فقط أثناء وجود التطبيق في المقدمة، والنقر يفتح صندوق الإشعارات. في وضع العرض كل ذلك وهمي ولا يطلب إذناً.

## ٦. Git وGitHub (نمط `asroo_store`)

- `design_system` هو فرع الدمج الحالي (يؤدي دور `main` في المشروع المرجعي).
- فرع لكل وحدة عمل صغيرة، باسم يوضح الميزة:

```
feature/login-ui
feature/login-logic
feat/mock-data-layer
refactor/feature-structure
fix/claim-member-rule
docs/structure-guide
```

- commit صغير وواحد لكل خطوة، بصيغة `type(scope): what` مثل:

```
feat(demo): add standalone demo entrypoint
fix(data): scope action creation to owning member
docs: document structure and demo mode
```

- الأدوار:

```bash
git checkout design_system
git pull
git checkout -b feature/<name>
# تعديل + flutter analyze + flutter test
git add -A && git commit -m "feat(<scope>): ..."
git push -u origin feature/<name>
gh pr create --base design_system --fill
```

بعد الدمج: `git checkout design_system && git pull --ff-only` ثم ابدأ فرعاً جديداً. لا تعمل commit مباشرة على `design_system`.

> ملاحظة: على هذا الجهاز قد يختار Git بيانات دخول قديمة من Windows Credential Manager. إن ظهر `403`، استخدم `gh auth setup-git` أو مرّر توكن `gh auth token` عند الـ push.

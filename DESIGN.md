---
name: Hero Gym — Live Board
description: لوحة حالة رياضية بالعربية وRTL، صف واحد مضاء يحمل الإجراء الوحيد
colors:
  board-ground: "#121A1C"
  board-surface: "#1B2628"
  board-surface-high: "#243234"
  board-outline: "#3A4B4D"
  board-ink: "#F2F5F3"
  board-muted: "#A9BDB8"
  action-amber: "#F2B544"
  on-action: "#241A05"
  verified-green: "#6FD6A0"
  expired-red: "#FFFF7A6B"
typography:
  display:
    fontFamily: "Noto Sans Arabic"
    fontSize: "64px"
    fontWeight: 700
    lineHeight: 1.05
    letterSpacing: "-0.02em"
  title:
    fontFamily: "Noto Sans Arabic"
    fontSize: "20px"
    fontWeight: 700
    lineHeight: 1.3
  body:
    fontFamily: "Noto Sans Arabic"
    fontSize: "14px"
    fontWeight: 400
    lineHeight: 1.5
  label:
    fontFamily: "Noto Sans Arabic"
    fontSize: "12px"
    fontWeight: 600
    lineHeight: 1.4
rounded:
  sm: "8px"
  md: "12px"
  lg: "16px"
spacing:
  xs: "4px"
  sm: "8px"
  md: "12px"
  lg: "16px"
  xl: "24px"
  xxl: "32px"
components:
  button-primary:
    backgroundColor: "{colors.action-amber}"
    textColor: "{colors.on-action}"
    rounded: "{rounded.sm}"
    padding: "12px 16px"
  status-chip:
    backgroundColor: "{colors.board-surface-high}"
    textColor: "{colors.board-ink}"
    rounded: "{rounded.sm}"
    padding: "6px 12px"
  action-slot:
    backgroundColor: "{colors.board-surface-high}"
    textColor: "{colors.board-ink}"
    rounded: "{rounded.md}"
    padding: "16px"
---

# Design System: Hero Gym — Live Board

## Overview

**Creative North Star: "اللوحة الحية"**

لوحة حالة رياضية تُقرأ في نظرة: أرضية أردوازية داكنة، أرقام جدولية بيضاء، ولون كهرماني واحد لا يظهر إلا على الصف الذي يحتاج إجراءً. النظام مMaterial 3 من حيث التنقل والأدوات، لكن هويته من عالم لوحة النتائج: كثافة منضبطة، قواعد رفيعة، وصف واحد مضاء وسط صفوف ساكنة. الاتجاه RTL دائماً، واللغة عربية فقط. الوضع الفاتح ليس عكساً آلياً؛ له أرقام داكنة ولون إجراء أغمق يحافظ على التباين.

الشاشات لا تكرر بطاقات أيقونة/عنوان/نص، ولا تضع وسماً فوق العنوان. الرقم هو العنوان، والوسم تحته. الخدمات وجهة تنقل منفصلة لا قائمة تطول في شاشة الاشتراك.

**Key Characteristics:**
- صف واحد مضاء لكل شاشة — الإجراء.
- اللون يؤكد ولا يحمل المعنى وحده: نص وأيقونة مع كل حالة.
- أهداف لمس ٤٨dp، وتنقل Material حسب حجم الشاشة.

## Colors

لوحة من أربع حالات على أرضية محايدة دافئة: كهرماني للإجراء، أخضر للتحقق، أحمر للانتهاء، ورمادي مائل للأخضر للنصوص الثانوية.

### Primary
- **كهرماني الإجراء** (`{colors.action-amber}`): يظهر على الصف المضاء وزر التأكيد فقط. ندرته هي معناه.

### Secondary
- **أخضر التحقق** (`{colors.verified-green}`): حالة "متحقق منه" في الوسوم والجدول.

### Tertiary
- **أحمر الانتهاء** (`{colors.expired-red}`): الاشتراك المنتهي والبيانات غير المحدّثة، مع نص يشرح السبب.

### Neutral
- **أردواز اللوحة** (`{colors.board-ground}`): خلفية الشاشة.
- **سطح اللوحة** (`{colors.board-surface}`): شريط التنقل والأسطح المرتفعة.
- **السطح المرتفع** (`{colors.board-surface-high}`): داخل الصف المضاء والوسوم.
- **حبر اللوحة** (`{colors.board-ink}`): الأرقام والعناوين.
- **الحبر الثانوي** (`{colors.board-muted}`): التواريخ والوصف، مائل للاخضرار لا رمادي محايد.

### Named Rules
**The One Lit Row Rule.** لا يوجد صفان مضاءان في الشاشة. إن احتاج الإداري أكثر من إجراء، يُرتبّون في قائمة انتظار ويضاء أولها فقط.

**The Never-Alone Rule.** لا يُستعمل لون حالة دون نص يسمّيه وأيقونة تدعمه.

## Typography

**Display / Body / Label Font:** Noto Sans Arabic (مُضمّن محلياً في `assets/fonts/`).

**Character:** خط عربي واحد بوزن واضح؛ الأرقام الجدولية تظهر بتباعد ثابت حتى لا "ترقص" عند التحديث.

### Hierarchy
- **Display** (وزن 700، 64px، ارتفاع 1.05): رقم الأيام المتبقية، العنوان الوحيد في الشاشة.
- **Title** (وزن 700، 20px، ارتفاع 1.3): عناوين الشاشة وعنوان الصف المضاء.
- **Body** (وزن 400، 14px، ارتفاع 1.5): الوصف والتفاصيل.
- **Label** (وزن 600، 12px، ارتفاع 1.4): الوسوم والتواريخ.

### Named Rules
**The Number Is The Heading Rule.** لا يوجد وسم صغير فوق الرقم الكبير. المعنى يأتي بعد الرقم في سطر لاحق.

## Layout

شبكة رأسية بتباعد ٤/٨/١٢/١٦/٢٤/٣٢px: تجميع ضيق داخل المجموعة، فصل سخي بين المجموعات، ومساحة أكبر فوق العنوان من تحتها. على الهاتف (٣٩٠×٨٤٤) شريط تنقل سفلي بوجهتين، ويقع الصف المضاء في النصف السفلي حيث يصل إليه الإبهام. على التابلت (≥٧٢٠px) شريط تنقل جانبي وجدول كثيف مع فلاتر فوقه. لا بطاقات متساوية الأحجام كهيكل للصفحة.

## Elevation & Depth

لا ظلال في النظام. العمق يُبنى بطبقات لونية (`board-ground` ← `board-surface` ← `board-surface-high`) وحدود رفيعة ١px. الصف المضاء يرتفع بالتدرج اللوني لا بظل.

### Named Rules
**The Flat Board Rule.** أي ظل جديد يُعدّ انحرافاً عن النظام؛ استخدم درجة سطح أعلى أو حدّاً بدلاً منه.

## Shapes

زوايا ٨px للأزرار والوسوم، ١٢px للصف المضاء، ١٦px للحاويات الكبيرة. الدائرة محجوزة لرقم التحكم داخل الصف المضاء ولأيقونات الحالة؛ لا تُستخدم كبطاقات.

## Components

### Buttons
- **Shape:** 8px.
- **Primary:** خلفية كهرمانية (`{colors.action-amber}`) ونص بلون `{colors.on-action}`، ارتفاع أدنى ٤٨px.
- **States:** معطّل عند الإرسال مع مؤشر دوّار؛ لا أزرار ثانوية متساوية بجانب الإجراء.

### Chips
- **Style:** خلفية `{colors.board-surface-high}`، حدّ ١px بنسبة ٤٥٪ من لون الحالة، ونص بلون الحالة.
- **State:** محايد / إجراء / متحقق / منتهي — دائماً مع أيقونة.

### Action Slot (التوقيع)
صف مضاء بحدّ كهرماني ٢px، دائرة تحكم على اليمين، عنوان ووصف، وزر تأكيد. الحالات: جاهز / جارٍ الإرسال / تم / مقفل. هو العنصر الوحيد الذي يحمل لون الإجراء في الشاشة.

### Inputs / Fields
خلفية `{colors.board-surface-high}`، حدّ ١px بلون `{colors.board-outline}`، وحدّ كهرماني ٢px عند التركيز. التسمية بلون ثانوي، ونص الخطأ تحقق من الاتصال لا رمز تقني.

### Navigation
Material 3: NavigationBar على الهاتف، NavigationRail على التابلت، مع أهداف لمس ٤٨dp وتسميات نصية دائماً.

## Do's and Don'ts

### Do:
- **Do** استخدم `GymTokens` و`GymTheme` من `core/theming/`؛ لا قيم hex داخل الشاشات.
- **Do** ضع كل مكوّن قابل لإعادة الاستخدام في `core/widgets/`، وكل ما يخص ميزة في `features/<feature>/ui/widgets/`.
- **Do** افصل مستمع BLoC في ملف `*_bloc_listener.dart` مستقل.
- **Do** اجعل الإجراء قابلاً للتبديل من `action_slot_config.dart` واحد.

### Don't:
- **Don't** تعرض معرّف تسجيل FCM أو أي تفصيل تقني للمستخدم.
- **Don't** تحسب الأيام بساعة الجهاز؛ استخدم `endDate` من السيرفر.
- **Don't** تبني ثلاثة إجراءات قبل ٢٠٢٧-٠١-١١.
- **Don't** تضع وسماً صغيراً فوق رقم كبير (kicker)، ولا تضف ظلاً مسطّحاً بلا تدرّج.

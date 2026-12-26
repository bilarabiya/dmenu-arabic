<div align="center" dir="rtl">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="images/header-dark.png">
  <img alt="القائمة" width="420" src="images/header-light.png">
</picture>

### قائمة لسطح المكتب تقرأ العربية وتجدها

<p align="center" dir="rtl">
<a href="https://github.com/bilarabiya/dmenu-arabic/releases/latest"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/version-dark.svg"><img alt="الإصدار" src="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/version-light.svg"></picture></a>
<a href="https://github.com/bilarabiya/dmenu-arabic/actions/workflows/test.yml"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/tests-dark.svg"><img alt="الاختبارات" src="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/tests-light.svg"></picture></a>
<a href="https://github.com/bilarabiya/dmenu-arabic/blob/arabic/LICENSE"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/license-dark.svg"><img alt="الرخصة" src="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/license-light.svg"></picture></a>
<a href="https://aur.archlinux.org/packages/dmenu-arabic-git"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/aur-dark.svg"><img alt="AUR" src="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/aur-light.svg"></picture></a>
<a href="https://bilarabiya.github.io/projects/dmenu-arabic/"><picture><source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/page-dark.svg"><img alt="الشرح في الموقع" src="https://raw.githubusercontent.com/bilarabiya/.github/main/badges/dmenu-arabic/page-light.svg"></picture></a>
</p>


</div>

<div dir="rtl">

اكتب `احمد` فتجد «أَحْمَد» و«إحمد». وهي نسخة معدّلة من [dmenu](https://tools.suckless.org/dmenu/)، القائمة الصغيرة لنظام X11 من مشروع suckless.

</div>

<div align="center" dir="rtl">

<p align="center"><img alt="كتابة احمد ثم المكتبه في القائمة تجد الأسماء كيفما كُتبت" src="images/demo.gif"></p>

</div>

<div dir="rtl">

## ما الذي تغير

1. **الحروف متصلة ومرتّبة**، و«لا» حرف واحد، والتشكيل في مكانه.
2. **البحث** لا يفرق بين أ إ آ ا، ولا بين ة ه، ولا ى ي، ولا ٢٠٠٤ و 2004، ويتجاهل التشكيل والتطويل. وما طابق كتابتك تماما يأتي أولا.
3. **المؤشر** في الجهة الصحيحة. وفي القائمة العمودية (<code dir="ltr">-l</code>) يتبع السهمان النص العربي.
4. **ما تختاره يُطبع كما كُتب** دون أي تغيير، فتعمل برامجك كما كانت.

اسم الملف مثل <code dir="ltr">تقرير.pdf</code> يبقى لاحقه على اليمين، وتبقى الأسطر كلها على يسار القائمة.


## التثبيت

أسهل طريق هو [ضبط](https://github.com/bilarabiya/dabt). يضيفها بجانب dmenu التي عندك، باسم `dmenu-arabic`، ومعها خط كوكب مونو:

</div>

```sh
dabt add menu
```

<div dir="rtl">

ثم ضع `dmenu-arabic-run` مكان `dmenu_run` في اختصار لوحة المفاتيح. النسخة الجاهزة في [صفحة الإصدارات](https://github.com/bilarabiya/dmenu-arabic/releases)، لأجهزة إنتل و AMD ذات 64 بت، وجُرّبت على آرتش ودبيان وأوبنتو وفيدورا. ويبنيها الملف `release/build.sh`.

### البناء من المصدر

تحتاج ما تحتاجه dmenu، ومعه FriBidi و HarfBuzz. على آرتش:

</div>

```sh
sudo pacman -S --needed base-devel git libxft libxinerama fribidi harfbuzz ttf-dejavu
```

<div dir="rtl">

على دبيان وأوبنتو:

</div>

```sh
sudo apt install build-essential git libx11-dev libxinerama-dev libxft-dev libfribidi-dev libharfbuzz-dev fonts-dejavu
```

<div dir="rtl">

ثم:

</div>

```sh
git clone https://github.com/bilarabiya/dmenu-arabic
cd dmenu-arabic
make
ls | ./dmenu -l 10
```

<div dir="rtl">

لتثبيتها في النظام: `sudo make install`.

## الخط

يحدد `arabicfonts` في `config.h` قائمة خطوط، ويستعمل أول خط فيه كل حروف الكلمة: [كوكب مونو](https://github.com/aiaf/kawkab-mono) ثم DejaVu Sans Mono. الصورة أعلاه بخط كوكب مونو. يغير `arabicscale` حجم العربية بالنسبة إلى خطك، ويُثخَّن الخط إذا كان أصغر من `arabicthicken` بكسل، والصفر يوقف ذلك.

## حدود معروفة

1. قد يُقطع طرف الهمزة تحت إ في آخر سطر من القائمة لأن الأسطر ضيقة.
2. العبرية مرتّبة، لكنها بالخط الذي يختاره النظام.

## مشاريع قريبة

في موقع suckless [رقعة bidi](https://tools.suckless.org/dmenu/patches/bidi/) تصل الحروف وترتبها، وهي أصغر بكثير. وتزيد هذه النسخة البحث ومكان المؤشر والتشكيل و«لا» والخط.

قواعد الحروف من [يُسر](https://github.com/bilarabiya/yusr)، والطرفية من المشروع نفسه هي [st-arabic](https://github.com/bilarabiya/st-arabic).

## للمطورين

شفرة العربية في `arabic.c` و `fold.h`. ويحتاج `make test` إلى Xvfb و xdotool و xdpyinfo.

</div>

<br>

<div align="center" dir="rtl">

جزء من [بالعربية](https://github.com/bilarabiya) · رخصة MIT

</div>

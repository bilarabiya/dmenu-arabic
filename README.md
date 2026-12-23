<div dir="rtl">

# قائمة dmenu بالعربية

قائمة تعرض العربية كما تكتب، وتجد الكلمة كيفما كتبت: اكتب `احمد` فتجد «أَحْمَد» و«إحمد».

هذه نسخة معدلة من [dmenu](https://tools.suckless.org/dmenu/)، القائمة الصغيرة لنظام X11 من مشروع suckless.

</div>

![Arabic in the original dmenu, then with this version](images/before-after.png)

<div dir="rtl">

## ما الذي تغير

1. **الحروف متصلة ومرتبة**، و«لا» حرف واحد، والتشكيل في مكانه.
2. **البحث** لا يفرق بين أ إ آ ا، ولا بين ة ه، ولا ى ي، ولا ٢٠٠٤ و 2004، ويتجاهل التشكيل والتطويل. وما طابق كتابتك تماما يأتي أولا.
3. **المؤشر** في الجهة الصحيحة. وفي القائمة العمودية (`-l`) يتبع السهمان النص العربي.
4. **ما تختاره يطبع كما كتب** دون أي تغيير، فتعمل برامجك كما كانت.

اسم الملف مثل `تقرير.pdf` يبقى لاحقه على اليمين، وتبقى الأسطر كلها على يسار القائمة.

## التثبيت

تحتاج ما تحتاجه dmenu، ومعه FriBidi و HarfBuzz. على آرتش:

</div>

```sh
sudo pacman -S --needed base-devel git libxft libxinerama fribidi harfbuzz ttf-dejavu
git clone https://github.com/bilarabiya/dmenu-arabic
cd dmenu-arabic
make
ls | ./dmenu -l 10
```

<div dir="rtl">

لتثبيتها في النظام: `sudo make install`.

## الخط

يحدد `arabicfonts` في `config.h` قائمة خطوط، ويستعمل أول خط فيه كل حروف الكلمة: [كوكب مونو](https://github.com/aiaf/kawkab-mono) ثم DejaVu Sans Mono. الصورة هنا بخط كوكب مونو. يغير `arabicscale` حجم العربية بالنسبة إلى خطك، ويثخن الخط إذا كان أصغر من `arabicthicken` بكسل، والصفر يوقف ذلك.

## حدود معروفة

1. قد يقطع طرف الهمزة تحت إ في آخر سطر من القائمة لأن الأسطر ضيقة.
2. العبرية مرتبة، لكنها بالخط الذي يختاره النظام.

## مشاريع قريبة

في موقع suckless [رقعة bidi](https://tools.suckless.org/dmenu/patches/bidi/) تصل الحروف وترتبها، وهي أصغر بكثير. وتزيد هذه النسخة البحث ومكان المؤشر والتشكيل و«لا» والخط.

قواعد الحروف من [يُسر](https://github.com/bilarabiya/yusr)، والطرفية من المشروع نفسه هي [st-arabic](https://github.com/bilarabiya/st-arabic).

</div>

# dmenu with Arabic

dmenu that shows Arabic the way it is written and finds a word however it was spelled: type `احمد` and it finds "أَحْمَد" and "إحمد". Based on the latest official [dmenu](https://tools.suckless.org/dmenu/).

1. Letters are joined and in order, with diacritics in place. Persian works too.
2. Search treats أ إ آ ا as one letter, and likewise ة ه, ى ي, and Arabic and Western digits. Diacritics and tatweel are ignored. The exact spelling always comes first.
3. The cursor is on the correct side. In a vertical list (`-l`) the left and right arrows follow Arabic text.
4. The chosen line is printed exactly as it came in. Lines without Arabic are drawn by dmenu's own code.

**Build:** it needs FriBidi and HarfBuzz besides what dmenu needs, then `make`. On Debian and Ubuntu: `libx11-dev libxinerama-dev libxft-dev libfribidi-dev libharfbuzz-dev`. `make test` needs Xvfb, xdotool and xdpyinfo.

**Font:** `arabicfonts` in `config.h`, Kawkab Mono first, then DejaVu Sans Mono. `arabicscale` sets the size next to your main font, and fonts below `arabicthicken` pixels are thickened.

**Limits:** the hamza under إ can be slightly cut in the last row. Hebrew is ordered, in whatever font the system picks.

The [bidi patch](https://tools.suckless.org/dmenu/patches/bidi/) on the suckless site joins and orders letters and is much smaller. This version adds the search, the cursor, diacritics, لا as one letter, and the font settings.

MIT license, like dmenu. The code for Arabic is in `arabic.c` and `fold.h`.

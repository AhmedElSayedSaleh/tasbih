<p align="center">
  <img src="web/icons/icon-192.png" width="96" height="96" alt="Tasbih icon">
</p>

<h1 align="center">Tasbih · سبحة الذاكرين</h1>

<p align="center">
  A free digital dhikr counter for Android and the web, with a calm Islamic design.<br>
  <a href="https://ahmedelsayedsaleh.github.io/tasbih/?lang=en"><b>Website</b></a> ·
  <a href="https://ahmedelsayedsaleh.github.io/tasbih/app/?lang=en"><b>Web app</b></a> ·
  <a href="https://github.com/AhmedElSayedSaleh/tasbih/releases/latest/download/Tasbih.apk"><b>Download APK</b></a> ·
  <a href="#العربية"><b>العربية</b></a>
</p>

---

## English

### Features
- **Countdown:** pick 33, 100 or any number, and count down to zero.
- **Vibration alert:** a strong vibration when you reach your target, an optional sound, and a light tap on every count.
- **Fits your hand:** put the button on the right, left or center at any size, or tap anywhere on the screen.
- **Volume keys (Android):** count with volume up without looking, undo with volume down.
- **Adhkar:** built-in adhkar with transliteration and meaning, plus your own.
- **Night and day themes**, the screen stays on while counting, and your counts are saved.
- **Arabic and English**, chosen automatically from your device language.
- No ads, no tracking, works offline. See the [privacy policy](https://ahmedelsayedsaleh.github.io/tasbih/privacy-en.html).

### Install
- **Android 7+:** download [`Tasbih.apk`](https://github.com/AhmedElSayedSaleh/tasbih/releases/latest/download/Tasbih.apk), open it, and allow installs from this source if asked.
- **iPhone or computer:** open the [web app](https://ahmedelsayedsaleh.github.io/tasbih/app/?lang=en) and choose “Add to Home Screen”.

### Build from source
```bash
./build.sh        # builds Tasbih.apk and refreshes docs/
./build-site.sh   # refreshes the website only
```
Needs JDK 17 in `~/Android/jdk` and the Android SDK (platform 34, build-tools 34.0.0) in `~/Android/Sdk`. No Gradle required.

### Project layout
| Path | What it is |
| --- | --- |
| `app/assets/index.html` | The app UI and logic, shared by Android and the web |
| `app/src/` | Android wrapper: WebView, vibration, volume keys |
| `app/res/` | Android icon and app name (Arabic and English) |
| `web/` | Landing page, privacy policy, and web-app files (manifest, service worker, icons) |
| `docs/` | Generated website served by GitHub Pages — don't edit by hand |

### License
The Amiri font is licensed under the [SIL Open Font License 1.1](app/assets/fonts/OFL.txt).

---

<div dir="rtl">

## العربية

سبحة إلكترونية مجانية لأندرويد والويب بتصميم إسلامي هادئ، بدون إعلانات وتعمل بدون إنترنت.

- **الموقع:** https://ahmedelsayedsaleh.github.io/tasbih/
- **نسخة الويب:** https://ahmedelsayedsaleh.github.io/tasbih/app/
- **تحميل APK:** [Tasbih.apk](https://github.com/AhmedElSayedSaleh/tasbih/releases/latest/download/Tasbih.apk)

### المزايا
- **عدّ تنازلي** من أي رقم تحدده، مع **اهتزاز قوي** عند الانتهاء ونغمة اختيارية.
- **عدّ تصاعدي** بالدورات، والمجموع الكلي.
- **يناسب يدك:** الزر يمين أو يسار أو وسط بالحجم الذي تريده، أو المس أي مكان في الشاشة.
- **أزرار الصوت (أندرويد):** رفع الصوت يعدّ، وخفضه يتراجع.
- **أذكار جاهزة** وإمكانية إضافة أذكارك.
- **مظهر ليلي ونهاري**، والشاشة تبقى مضاءة، وأعدادك محفوظة.
- **عربي وإنجليزي** تلقائيًا حسب لغة الجهاز.
- لا يجمع أي بيانات. انظر [سياسة الخصوصية](https://ahmedelsayedsaleh.github.io/tasbih/privacy.html).

### البناء
```bash
./build.sh        # يبني Tasbih.apk ويحدّث مجلد docs/
./build-site.sh   # يحدّث الموقع فقط
```
يحتاج JDK 17 في `~/Android/jdk` و Android SDK (platform 34 و build-tools 34.0.0) في `~/Android/Sdk`.

</div>

[English](README.md) | [فارسی (Persian)](README.fa.md)

<div dir="rtl">

# ریوکو ترمینال — Ryoku Terminal (`.rpm` و `.deb`)

بسته‌های نصبی متن‌باز و قابل حمل برای راه‌اندازی ترمینال **Ghostty** با ظاهر **Ryoku** روی لینوکس.

</div>

![Ryoku Terminal in Ghostty](assets/ryoku-preview.png)

<div dir="rtl">

## ویژگی‌ها
- **تم و چیدمان Ghostty:** پالت دقیق Ryoku Dark (پس‌زمینه `#141212`، متن کرم `#e6dccb`، و تاکید قرمز `#e2342a`)، نوار عنوان یکپارچه و قابل جابه‌جایی، ابعاد پیش‌فرض `100×34`، مکان‌نمای مکعبی ثابت و حاشیه‌های متعادل.
- **فونت:** همراه با فونت **SpaceMono Nerd Font** (`Regular`، `Bold`، `Italic`، `BoldItalic`) و تنظیم فاصله سطر `-10%`.
- **بنر Fastfetch:** نشان Torii/力 (نمایش با کیفیت کامل `kitty-direct` در Ghostty و Kitty و جایگزین `chafa` در سایر ترمینال‌ها) به همراه بخش‌های `VITALS`، `SYSTEM` و `SESSION`.
- **پرامپت کپسولی Starship:** پالت `mythos` با کپسول‌های مسیر پوشه، شاخه گیت، مدت‌زمان اجرای دستور و نماد `λ`.
- **محیط شل Fish:** رنگ‌بندی دستورات هماهنگ با Ryoku و پشتیبانی از ابزارهای `eza`، `fzf`، `zoxide`، `bat`/`batcat`، تشخیص خودکار سیستم‌عامل و دستور `fontsize`.
- **میانبرهای بزرگ‌نمایی همگانی:** پشتیبانی هم‌زمان از کیبوردهای استاندارد US QWERTY، کیبورد آلمانی QWERTZ و کلیدهای Numpad.

</div>

![Ryoku Dark Palette and Fish Prompt](assets/ryoku-palette.png)

<div dir="rtl">

## نصب از GitHub Releases

### فدورا / RHEL / openSUSE (بسته `.rpm`)

</div>

```bash
curl -LO https://github.com/aliheidari3650-arch/ryoku-terminal/releases/download/v1.0.0/ryoku-terminal-1.0.0-1.noarch.rpm
sudo dnf install ./ryoku-terminal-1.0.0-1.noarch.rpm

# روی سیستم جدیدی که هنوز Ghostty، Fish، Starship یا Fastfetch نصب نیست:
ryoku-terminal-setup --install-deps
```

<div dir="rtl">

### دبیان / اوبونتو / لینوکس مینت (بسته `.deb`)

</div>

```bash
curl -LO https://github.com/aliheidari3650-arch/ryoku-terminal/releases/download/v1.0.0/ryoku-terminal_1.0.0-1_all.deb
sudo apt install ./ryoku-terminal_1.0.0-1_all.deb

# روی سیستم جدیدی که هنوز Fish، Starship یا ابزارهای جانبی نصب نیست:
ryoku-terminal-setup --install-deps
```

<div dir="rtl">

*(توجه: در نسخه‌هایی از دبیان یا اوبونتو که `ghostty` در مخازن پیش‌فرض APT وجود ندارد، ابتدا Ghostty را از [ghostty.org/docs/install/linux](https://ghostty.org/docs/install/linux) نصب کنید.)*

### بررسی اصالت فایل دانلودی (اختیاری)

</div>

```bash
curl -LO https://github.com/aliheidari3650-arch/ryoku-terminal/releases/download/v1.0.0/SHA256SUMS
sha256sum --ignore-missing -c SHA256SUMS
```

<div dir="rtl">

### گزینه‌های ابزار راه‌اندازی (`ryoku-terminal-setup`)
پس از نصب بسته `.rpm` یا `.deb`، کش فونت‌ها به‌صورت خودکار به‌روزرسانی شده و تنظیمات در پوشه `~/.config/` کاربر اعمال می‌شوند (در صورت وجود فایل قبلی، نسخه پشتیبان با تاریخ `.bak.<timestamp>` ساخته می‌شود). همچنین می‌توانید از دستورات زیر استفاده کنید:

</div>

```bash
ryoku-terminal-setup                 # اعمال مجدد تنظیمات برای کاربر فعلی
ryoku-terminal-setup --user <name>   # اعمال تنظیمات برای یک کاربر دیگر
ryoku-terminal-setup --force         # بازنویسی فایل شخصی ~/.config/ghostty/user.conf
ryoku-terminal-setup --install-deps  # نصب Ghostty، Fish، Starship، Fastfetch و ابزارهای جانبی
ryoku-terminal-setup --quiet         # اجرا بدون نمایش پیام‌های اضافی
```

<div dir="rtl">

## بزرگ‌نمایی و تغییر اندازه فونت

### میانبرهای صفحه‌کلید (US QWERTY، QWERTZ آلمانی و Numpad)

| عملکرد | میانبرها |
| --- | --- |
| بزرگ کردن فونت | `Ctrl + +`، `Ctrl + =`، `Ctrl + ]`، `Ctrl + Shift + ]`، `Ctrl + Shift + 0`، `Ctrl + Numpad +` |
| کوچک کردن فونت | `Ctrl + -`، `Ctrl + /`، `Ctrl + Shift + /`، `Ctrl + Numpad -` |
| بازنشانی به اندازه پیش‌فرض | `Ctrl + 0`، `Ctrl + Numpad 0` |

### دستور `fontsize` در شل Fish
در محیط Fish درون Ghostty می‌توانید اندازه فونت را مستقیماً از خط فرمان تغییر دهید یا بررسی کنید:

</div>

```fish
fontsize         # نمایش اندازه فعلی فونت و وضعیت تغییر اندازه خودکار
fontsize 12      # تنظیم اندازه فونت به 12pt
fontsize +       # یک واحد بزرگ‌تر
fontsize -       # یک واحد کوچک‌تر
fontsize auto    # فعال‌سازی تغییر اندازه خودکار فونت با تغییر سایز پنجره
fontsize off     # غیرفعال‌سازی تغییر اندازه خودکار (حالت پیش‌فرض)
fontsize reset   # بازگرداندن اندازه فونت متناسب با پنجره
```

<div dir="rtl">

### اختیاری: زوم با `Ctrl + اسکرول ماوس` در Ghostty
نسخه 1.4.0 از Ghostty تغییر اندازه با کیبورد را به‌صورت بومی پشتیبانی می‌کند. اگر مایل به زوم با `Ctrl + چرخ ماوس` روی Wayland/X11 هستید، ابزار `input-remapper` را نصب کرده و `Ctrl + Wheel Up` را به `KEY_KPPLUS` و `Ctrl + Wheel Down` را به `KEY_KPMINUS` متصل کنید.

## راهنمای تغییر رنگ‌ها

هر بخش از ترمینال رنگ‌های خود را از یک فایل پیکربندی مشخص و جداگانه می‌خواند:

### ۱. رنگ پس‌زمینه، متن، مکان‌نما و پالت ترمینال (Ghostty)
برای تغییرات شخصی که **هنگام آپدیت بسته حفظ شوند**، فایل `~/.config/ghostty/user.conf` را ویرایش کنید:

</div>

```ini
background = #141212
foreground = #e6dccb
cursor-color = #e2342a
selection-background = #2a2118
background-opacity = 0.96
```

<div dir="rtl">

اگر می‌خواهید از تم‌های آماده Ghostty استفاده کنید، فهرست تم‌ها را ببینید و نام تم را در `~/.config/ghostty/user.conf` قرار دهید:

</div>

```bash
ghostty +list-themes
```

```ini
theme = TokyoNight
```

<div dir="rtl">

برای تغییر کامل ۱۶ رنگ ANSI (`palette = 0=...` تا `15=...`) فایل `~/.config/ghostty/ryoku-colors` را ویرایش کنید. برای اعمال فوری تغییرات در Ghostty کلیدهای **`Ctrl + Shift + ,`** را فشار دهید.

### ۲. رنگ کپسول‌های پرامپت و نماد `λ` (Starship)
در فایل `~/.config/starship.toml` بخش `[palettes.mythos]` را تغییر دهید:

</div>

```toml
[palettes.mythos]
dir_bg = "#23252E"   # پس‌زمینه کپسول پوشه
git_bg = "#1A272D"   # پس‌زمینه کپسول شاخه گیت
time_bg = "#2B1E22"  # پس‌زمینه کپسول زمان اجرا

dir_fg = "#ECA75B"   # رنگ متن پوشه و نماد λ
git_fg = "#70C2A3"   # رنگ متن شاخه گیت
time_fg = "#E27B75"  # رنگ متن زمان اجرا
crimson = "#E64553"  # رنگ نماد λ هنگام خطا
```

<div dir="rtl">

تغییرات بلافاصله در خط فرمان بعدی اعمال می‌شوند.

### ۳. رنگ دستورات در شل Fish
فایل `~/.config/fish/user.fish` را بسازید یا ویرایش کنید (به‌صورت خودکار در انتهای `config.fish` بارگذاری می‌شود):

</div>

```fish
set -g fish_color_command        e2342a
set -g fish_color_keyword        e83b30
set -g fish_color_param          F1F3E4
set -g fish_color_quote          A3C293
set -g fish_color_error          FF6B6B
set -g fish_color_autosuggestion 949699
```

<div dir="rtl">

برای اعمال فوری در نشست فعلی دستور `source ~/.config/fish/config.fish` را اجرا کنید.

### ۴. رنگ بخش‌های بنر Fastfetch
فایل `~/.config/fastfetch/config.jsonc` را باز کرده و کدهای رنگی RGB با قالب `38;2;R;G;B` (برای مثال `38;2;226;52;42` معادل `#e2342a`) و مقدار `display.color.keys` را تغییر دهید.

## مسیر فایل‌های نصب‌شده

| بخش | مسیر فایل سیستمی | مسیر تنظیمات کاربر |
| --- | --- | --- |
| ابزارهای اجرایی | `/usr/bin/ryoku-fastfetch` و `/usr/bin/ryoku-terminal-setup` | — |
| تنظیمات Ghostty | `/usr/share/ryoku-terminal/config/ghostty/` | `~/.config/ghostty/{config,ryoku-colors,user.conf,autoscale.py}` |
| تنظیمات و لوگوی Fastfetch | `/usr/share/ryoku-terminal/config/fastfetch/` | `~/.config/fastfetch/{config.jsonc,fastfetch-emblem.png}` |
| تنظیمات Fish | `/usr/share/ryoku-terminal/config/fish/config.fish` | `~/.config/fish/config.fish` (+ فایل اختیاری `user.fish`) |
| پرامپت Starship | `/usr/share/ryoku-terminal/config/starship.toml` | `~/.config/starship.toml` |
| فونت SpaceMono Nerd | `/usr/share/fonts/ryoku-spacemono-nerd/` | فعال در کل سیستم با `fontconfig` |

## ساخت بسته از سورس و حذف برنامه

### ساخت مجدد بسته‌های `.rpm` و `.deb`
نیازمند ابزارهای `rpmbuild`، `dpkg-deb`، `tar` و `sha256sum`:

</div>

```bash
git clone https://github.com/aliheidari3650-arch/ryoku-terminal.git
cd ryoku-terminal
chmod +x build.sh
./build.sh
```

<div dir="rtl">

فایل‌های `.rpm`، `.deb` و `SHA256SUMS` در پوشه `dist/` ساخته می‌شوند.

### حذف بسته

</div>

```bash
# فدورا / RHEL / openSUSE
sudo dnf remove ryoku-terminal

# دبیان / اوبونتو / لینوکس مینت
sudo apt remove ryoku-terminal
```

<div dir="rtl">

*(حذف بسته سیستمی به فایل‌های تنظیمات و نسخه‌های پشتیبان داخل `~/.config/` آسیبی نمی‌رساند.)*

## منابع و مجوز انتشار
- اسکریپت‌های بسته‌بندی، ابزارهای کمکی و فایل‌های تنظیمات تحت مجوز **[MIT License](LICENSE)** منتشر شده‌اند.
- فونت همراه `SpaceMono Nerd Font` (`src/fonts/SpaceMonoNerdFont-*.ttf`) تحت مجوز **SIL Open Font License 1.1** ([OFL.txt](src/fonts/OFL.txt)) است.
- پالت Ryoku Dark، نشان Torii/力، چیدمان Fastfetch و استایل پرامپت Starship از پروژه متن‌باز **[Ryoku-dev/ryoku](https://github.com/Ryoku-dev/ryoku)** اقتباس شده‌اند.

</div>

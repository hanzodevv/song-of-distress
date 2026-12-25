# Song of Distress — Xususiyatlar spetsifikatsiyasi

- **O'yin ichidagi nomi:** `Song of Distress`
- **Proshivka sarlavhasi (lor):** `Nythera`
- **Slot:** Operatsion tizim (OS)
- **Yadro:** `Militech Canto Mk.6`
- **Holat:** joriy funksiyalar va rejalashtirilgan balans o‘zgarishlari

## Asosiy parametrlar

| Parametr | Qiymati | Izoh |
| --- | --- | --- |
| Sozlash (Overclock) | Ha | Yadrodan meros qolgan; yuklash tezligi `+300%`, faol bo‘lganda Past RAM bonusi o‘chiriladi |
| Asosiy RAM | 20 | Implantlar va perks hisobga olinmaydi |
| Skript uyalari | 10 | O'rnatilgan skript hisobga olinmaydi |
| O'rnatilgan skript | `Blackwall Gateway` | Blackwall sun'iy intellekti |
| Blackwall Gateway narxi | `12 RAM` | Barcha nishonlar, jumladan bosslar va Chimera uchun qat'iy; darajaga bog'liq narx masshtabi hisobga olinmaydi |
| Implantlardan RAM masshtabi | `×2` | OS slotidan tashqaridagi implantlarning mos doimiy RAM bonuslari ikki barobar oshiriladi |
| Implant limitiga bonus | `×2` eng yuqori darajali Berserk / Sandevistan | Rejalashtirilgan balans o‘zgarishi |

## Passivlar va qayta tiklanish

| Mexanika | Faollashtirish sharti | Ta'sir | TK |
| --- | --- | --- | --- |
| Past RAM | Joriy RAM maksimal qiymatning `25%` idan kam | Skript yuborish tezligi `+270%` (Overclock vaqtida ishlamaydi) | Yo'q (progam asosida) |
| Blackwall RAM qaytarishi | `Blackwall Gateway` tomonidan o'ldirilgan dushman | Yuborishda sarflangan RAMning `90%` qaytariladi | Yo'q |
| Ikki skript | Oddiy skriptni o'tkazish (`Blackwall Gateway` emas) | Tasodifiy o'rnatilgan skriptni yuborish `25%` ehtimoli (`Blackwall Gateway` dan bundan mustasna); proc takroriy proc chaqirmaydi | Yo'q |
| Favqulodda Blackwall | Mos hujumchining zarbasi V ning HPsini kamida `25%` dan pastga tushirsa | Hujumchiga bepul `Blackwall Gateway` darhol qo'llanadi | `55 s` |
| `Blackwall Contagion` | `Blackwall Gateway` orqali o'ldirish | Gateway har bir dushmanni o‘ldirgach, oxirgi qurbon atrofidagi `100 m` radiusda eng yaqin mos dushmanga sakraydi. Har bir sakrash `6 RAM` turadi va V dan `6 × sakrash raqami` HP ni kamaytiradi (6, 12, 18…). Har bir yakunlangan sakrash keyingi yuklash tezligini `1,25` baravar oshiradi. Bonus zanjir bo‘ylab to‘planadi va past RAM bonusi bilan birga ishlaydi. TK zanjir tugagach boshlanadi; faol zanjir yangi zanjirlarni bloklaydi. | `55 s` |
| Favqulodda "So'kilish" | V ning aniqlanishi 50% dan oshsa | Aynan `1` ta aniqlayotgan dushmanga avto-o'tkazish "So'kilish" | `35 s` |
| `Dead Man's Switch` | V o'ladi → "Ikkinchi yurak" bilan tirilish | `0.4–0.6 s` kechikish → Kerenzikov ta'siri (agar o'rnatilgan va TK da bo'lmasa) → V ga hujum qilayotgan dushmanlarga `150 m` radiusda bepul `Blackwall Gateway` to'lqini | `150 s` |

## `Dead Man's Switch` uchun qat'iy shartlar

1. "Ikkinchi yurak" V ni tiriltiradi (tirilish holati).
2. Passivning o'zi TK da bo'lmasligi kerak.
3. Kerenzikov ixtiyoriy: agar u o'rnatilgan va TK da bo'lmasa, qo'shimcha ta'sir sifatida ishga tushadi; aks holda faqat `Blackwall Gateway` to'lqini yuboriladi.
4. `150 s` TK zanjir boshlanishida, `Blackwall Gateway` to'lqinidan oldin yechib olinadi.
5. Nishonlar faqat V ga qarshi jang qilayotgan dushman NPC lar, `150 m` radiusida (fuqarolar va tasodifiy piyodalarsiz).

## Kod uchun chegaraviy holatlar

- **`90%` ni yaxlitlash:** amaliy sarfning snapshotidan `Floor(spentRam * 0.9)` hisoblash.
- **`Blackwall Contagion` ni to'xtatish:** RAM yetmasa, zanjirni uzib, resursni manfiy qiymatga tushirmaslik.
- **`Blackwall Contagion` TK si:** `55 s` TK ni faqat zanjir tugagach boshlash; muvaffaqiyatsiz birinchi sakrash (mos nishon yoki RAM yo'q) uni boshlamasligi kerak.
- **`Blackwall Contagion` HP narxi:** har bir muvaffaqiyatli sakrashda V dan `6 × sakrash raqami` HP ni kamaytirish (6, 12, 18…); muvaffaqiyatsiz sakrash (mos nishon yoki RAM yo'q) HP ni ham, RAM ni ham yechmasligi kerak.
- **Qat'iy Gateway narxi:** dastlabki `Blackwall Gateway` har qanday nishonda, jumladan bosslar va Chimera uchun `12 RAM` turadi; Contagion sakrashlari alohida `6 RAM` narxini saqlaydi.
- **Tasodifiy skript uchun uyalar:** Song of Distress kiberdekasiga o‘rnatilgan dasturlarni hisobga olish. Tanlashdan oldin `Blackwall Gateway`ni chiqarib tashlash.
- **Rushsiz Kerenzikov:** vaqt sekinlashuvini majburiy ravishda qo'llash va implantning oddiy TK sini alohida ishga tushirish.
- **TK taymerlari:** o'yin vaqtiga bog'lab, saqlash/yuklash qayta tiklanishni qayta o'rnatmasligi kerak.

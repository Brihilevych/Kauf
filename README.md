# Налаштування (один раз)
1. Зареєструйся на supabase.com і створи проєкт.
2. SQL Editor → встав увесь setup.sql → Run.
3. Authentication → Sign In / Providers → увімкни "Allow anonymous sign-ins" (для гостей чату).
4. Authentication → Users → Add user: твій email і сильний пароль (Auto Confirm).
5. Скопіюй UID цього користувача і виконай у SQL Editor:
   insert into public.admins values ('ТВІЙ-UID');
6. Візьми Project URL і Publishable key та встав у config.js (там же назва магазину).
7. Завантаж файли в GitHub і увімкни Pages (Settings → Pages → main / root).

Керування: .../admin.html

Важливо:
- secret / service_role ключ ніколи не клади на GitHub.
- Безкоштовний проєкт Supabase зупиняється після тижня без активності.
- Про нові повідомлення сповіщень немає: перевіряй admin.html.
- Гість бачить тільки свою переписку. Очистив браузер – переписка для нього зникла.

# Задание №2
## Основы работы с текстом и ссылками в Linux

<img width="708" height="193" alt="image" src="https://github.com/user-attachments/assets/12dfc4be-7d93-44cd-9ea4-b96235f62825" />

<img width="583" height="193" alt="Screenshot 2026-12-10 190457" src="https://github.com/user-attachments/assets/e8c50589-1963-4582-9e59-e752bb9656b8" />

<img width="708" height="456" alt="image" src="https://github.com/user-attachments/assets/c87deb8b-9c16-4227-b245-c4cd3af61b52" />

<img width="822" height="420" alt="image" src="https://github.com/user-attachments/assets/5133c911-bd15-4b58-8620-713b6b3371fc" />

<img width="778" height="138" alt="image" src="https://github.com/user-attachments/assets/ab677224-722f-43e6-b3bf-423a82878abd" />

<img width="762" height="150" alt="image" src="https://github.com/user-attachments/assets/c138f7ea-6a75-435f-9a57-c96915423d28" />

<img width="737" height="685" alt="image" src="https://github.com/user-attachments/assets/b95a7d1f-d71f-48ec-9523-8fd600846ce6" />


# 1. Переход в папку LAB02
cd ~/gitLabs/digital-fundamentals-tasks-2026/LAB02

# 2. Создание файла students.txt со списком студентов (перезапишет существующий)
cat << 'EOF' > students.txt
Marta Pereira
Ivanov Ivan Ivanovich
Petrov Petr Petrovich
Sidorov Aleksey Sergeevich
Smirnova Anna Dmitrievna
Kuznetsov Dmitry Andreevich
Popova Elena Viktorovna
Vasiliev Mikhail Yurievich
Novikova Olga Alexandrovna
Fedorov Andrey Nikolaevich
Morozova Tatiana Igorevna
EOF

# 3. Просмотр файла без использования cat (нажмите q для выхода)
less -F students.txt

# 4. Добавление номера группы в конец файла
echo "4731204/60003" >> students.txt

# 5. Добавление сегодняшней даты в конец файла
date >> students.txt

# 6. Вывод первых 3 строк
head -n 3 students.txt

# 7. Вывод последних 5 строк
tail -n 5 students.txt

# 8. Вывод только пятой строки
sed -n '5p' students.txt

# 9. Вывод строк, содержащих букву «a»
grep "a" students.txt

# 10. Вывод строки с вашим ФИО
grep "Marta Pereira" students.txt

# 11. Вывод ТОЛЬКО полного совпадения ФИО (флаг -x)
grep -x "Marta Pereira" students.txt

# 12. Замена имени на другое (вывод на экран, файл не меняется)
sed 's/Marta Pereira/Carla Paula/' students.txt

# 13. Создание файла studentz.txt с завтрашней датой
sed "s/$(date "+%Y-%m-%d")/$(date -d "tomorrow" "+%Y-%m-%d")/" students.txt > studentz.txt

# 14. Создание жёсткой и мягкой ссылки
ln studentz.txt hardlink.txt
ln -s studentz.txt softlink.txt

# 15. Проверка ссылок и их inode-номеров
ls -li
cat hardlink.txt
cat softlink.txt

# 16. Удаление оригинального файла studentz.txt
rm studentz.txt

# 17. Проверка, что жёсткая ссылка работает
ls -li
cat hardlink.txt

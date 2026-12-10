# Задание №3
## Основы работы с сетевой передачей данных

 **Подготовка и IP-адрес**
<img width="847" height="213" alt="image" src="https://github.com/user-attachments/assets/975e2902-94d2-4426-9b3b-a8eefa3a8bac" />


**Пинг коллеги (Ping)**
<img width="833" height="223" alt="image" src="https://github.com/user-attachments/assets/7afb32ef-16b8-473c-b92c-158febba6983" />


**Создание файла message.txt с системной информацией**
<img width="823" height="362" alt="image" src="https://github.com/user-attachments/assets/9ca95935-cb84-47f7-b1fe-60c43116037c" />


**Права доступа и переименование**
<img width="912" height="275" alt="image" src="https://github.com/user-attachments/assets/bb67f377-53b6-4867-b221-6b1d52905a6d" />


**Отправка файла коллеге (SCP) и SSH**
<img width="928" height="334" alt="image" src="https://github.com/user-attachments/assets/b1062337-9c40-4c78-be6f-ee6301eac120" />


**Копирование измененного файла обратно**
<img width="907" height="348" alt="image" src="https://github.com/user-attachments/assets/fd9a9e4b-33e3-4aec-9405-316d02d526d5" />


```bash
1. Определение своего IPv4 адреса
bash
ipconfig | grep "IPv4"

2. Создание директории network_lab/ и переход в неё
bash
mkdir network_lab
cd network_lab

3. Проверка доступности коллеги (Ping)
bash
ping 192.168.1.100

4. Создание файла message.txt
bash
cat > message.txt << EOF
Привет от Marta Pereira!

Это сообщение от пользователя $(whoami), с компьютера: $(hostname).

Сообщение находится в директории $(pwd).

Сегодняшняя дата: $(date).
EOF

5. Просмотр прав и изменение прав файла
bash
ls -l message.txt
chmod u+x message.txt
ls -l message.txt

6. Переименование файла
bash
mv message.txt message_from_pereira.txt

7. Отправка файла коллеге (SCP) и работа через SSH
bash
scp message_from_pereira.txt user@192.168.1.100:~/pereira/network_lab/
ssh user@192.168.1.100
echo "Файл был получен компьютером $(hostname)!" >> message_from_pereira.txt
exit

8. Копирование измененного файла обратно и проверка
bash
ls -l message_from_pereira.txt
cat message_from_pereira.txt

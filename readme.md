# Warcraft III Resolution Editor [Widescreen]

A simple utility for viewing and modifying Warcraft III screen resolution through the Windows Registry.

โปรแกรมสำหรับแสดงและแก้ไขความละเอียดหน้าจอของเกม Warcraft III ผ่าน Windows Registry

---

## 🇹🇭 ภาษาไทย

### คุณสมบัติ

- แสดงความละเอียดปัจจุบันของเกม
- เปลี่ยนค่าความกว้าง (Width)
- เปลี่ยนค่าความสูง (Height)
- อ่านค่าปัจจุบันจาก Registry
- บันทึกค่าความละเอียดใหม่ลง Registry
- รองรับภาษาไทยและภาษาอังกฤษ
- ตรวจสอบการติดตั้ง Warcraft III อัตโนมัติ

---

### วิธีใช้งาน

1. เปิดโปรแกรม `Warcraft III Resolution Editor`
2. โปรแกรมจะแสดงความละเอียดปัจจุบันของเกม
3. กรอกค่าความกว้าง (Width) ที่ต้องการ
4. กรอกค่าความสูง (Height) ที่ต้องการ
5. กดปุ่ม **บันทึก (Save)**
6. เปิดเกม Warcraft III ใหม่เพื่อให้ค่ามีผล

---

### ปุ่มต่าง ๆ

| ปุ่ม | รายละเอียด |
|-------|------------|
| อ่านค่าปัจจุบัน (Read Current) | โหลดค่าความละเอียดล่าสุดจาก Registry |
| บันทึก (Save) | บันทึกค่าความละเอียดใหม่ |

---

### ข้อความแจ้งเตือน

หากไม่พบ Registry ของ Warcraft III โปรแกรมจะแสดงข้อความ

```text
คุณยังไม่ติดตั้งเกม Warcraft III

Warcraft III is not installed.
````

---

### Registry ที่ใช้งาน

```text
HKEY_CURRENT_USER
 └─ Software
    └─ Blizzard Entertainment
       └─ Warcraft III
          └─ Video
```

ค่าที่แก้ไข

```text
reswidth
resheight
```

---

## 🇺🇸 English

### Features

* Display current game resolution
* Change screen width
* Change screen height
* Read current resolution from Registry
* Save new resolution settings
* Thai and English interface
* Automatic Warcraft III installation detection

---

### How to Use

1. Launch `Warcraft III Resolution Editor`
2. The current game resolution will be displayed
3. Enter the desired Width value
4. Enter the desired Height value
5. Click **Save**
6. Restart Warcraft III for changes to take effect

---

### Buttons

| Button       | Description                                    |
| ------------ | ---------------------------------------------- |
| Read Current | Reload current resolution values from Registry |
| Save         | Save new resolution values                     |

---

### Warning Message

If Warcraft III Registry entries cannot be found, the application will display:

```text
คุณยังไม่ติดตั้งเกม Warcraft III

Warcraft III is not installed.
```

---

### Registry Location

```text
HKEY_CURRENT_USER
 └─ Software
    └─ Blizzard Entertainment
       └─ Warcraft III
          └─ Video
```

Modified values:

```text
reswidth
resheight
```

---

### Disclaimer

This tool modifies Warcraft III configuration values stored in the Windows Registry.

Always close Warcraft III before changing resolution settings.

Use at your own risk.

---

## Screenshot

Program
![Program](https://raw.githubusercontent.com/millandmill/warcraft3-resolutions-widescreen/refs/heads/main/program.png)

Warcraft III 800x600
![Warcraft III 800x600](https://raw.githubusercontent.com/millandmill/warcraft3-resolutions-widescreen/refs/heads/main/01-Warcraft-III-800x600.png)

Warcraft III 1366x768
![Warcraft III 1366x768](https://raw.githubusercontent.com/millandmill/warcraft3-resolutions-widescreen/refs/heads/main/02-Warcraft-III-1366x768.png)


Frozen Throne 800x600
![Frozen Throne 800x600](https://raw.githubusercontent.com/millandmill/warcraft3-resolutions-widescreen/refs/heads/main/03-FrozenThrone-800x600.png)


Frozen Throne 1366x768
![Frozen Throne 800x600](https://raw.githubusercontent.com/millandmill/warcraft3-resolutions-widescreen/refs/heads/main/04-FrozenThrone-1366x768.png)

---

Developed with AutoHotkey v1.1.37


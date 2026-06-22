#NoEnv
#SingleInstance Force
SetWorkingDir %A_ScriptDir%

RegPath := "HKEY_CURRENT_USER\Software\Blizzard Entertainment\Warcraft III\Video"

; ตรวจสอบการติดตั้ง Warcraft III
RegRead, CurrentWidth, %RegPath%, reswidth
if ErrorLevel
{
    MsgBox, 48, Warcraft III,
    (
คุณยังไม่ติดตั้งเกม Warcraft III หรือ โปรแกรมไม่รองรับ

Warcraft III is not installed Or the program is not compatible.
    )
    ExitApp
}

RegRead, CurrentHeight, %RegPath%, resheight

Gui, Font, s9, Segoe UI
Gui, Add, Text, x10 y10 w380 vTxtCurrent, ความละเอียดปัจจุบัน (Current Resolution) : %CurrentWidth% x %CurrentHeight%

Gui, Add, Text, x10 y50 w140, ความกว้าง (Width)
Gui, Add, Edit, x160 y48 w120 vNewWidth, %CurrentWidth%

Gui, Add, Text, x10 y85 w140, ความสูง (Height)
Gui, Add, Edit, x160 y83 w120 vNewHeight, %CurrentHeight%

Gui, Add, Button, x10 y130 w150 h40 gReadCurrent, อ่านค่าปัจจุบัน`n(Read Current)
Gui, Add, Button, x170 y130 w150 h40 gSaveResolution, บันทึก`n(Save)

Gui, Show, w400 h190, Warcraft III Resolution Editor
return


ReadCurrent:
RegRead, CurrentWidth, %RegPath%, reswidth
RegRead, CurrentHeight, %RegPath%, resheight

GuiControl,, TxtCurrent, ความละเอียดปัจจุบัน (Current Resolution) : %CurrentWidth% x %CurrentHeight%
GuiControl,, NewWidth, %CurrentWidth%
GuiControl,, NewHeight, %CurrentHeight%
return


SaveResolution:
Gui, Submit, NoHide

if NewWidth is not integer
{
    MsgBox, 48, Error / ข้อผิดพลาด,
    (
กรุณากรอก Width เป็นตัวเลข

Please enter a valid Width.
    )
    return
}

if NewHeight is not integer
{
    MsgBox, 48, Error / ข้อผิดพลาด,
    (
กรุณากรอก Height เป็นตัวเลข

Please enter a valid Height.
    )
    return
}

RegWrite, REG_DWORD, %RegPath%, reswidth, %NewWidth%
RegWrite, REG_DWORD, %RegPath%, resheight, %NewHeight%

GuiControl,, TxtCurrent, ความละเอียดปัจจุบัน (Current Resolution) : %NewWidth% x %NewHeight%

MsgBox, 64, Success / สำเร็จ,
(
บันทึกค่าความละเอียดเรียบร้อยแล้ว

Resolution has been saved successfully.
)
return


GuiClose:
ExitApp
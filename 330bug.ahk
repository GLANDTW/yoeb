#NoEnv
#SingleInstance, Force
#Persistent
SendMode Input

; 預設為相對目前視窗座標（若 476,164 是全螢幕絕對座標，請把 Window 改成 Screen）
CoordMode, Pixel, Window

fastCount := 0
SetTimer, CheckColor, 1500
return

CheckColor:
    ; 搜尋範圍已整理為左上 (475, 163) 到右下 (476, 164)
    ; 色差目前設為 4（與常見抓色寫法一致），若要完全精準比對可改 0
    ; 若 0x4A6683 是標準 RGB 色碼（而非 AHK 預設的 BGR），請把 Fast 改成 Fast RGB
    PixelSearch, Px, Py,312,415, 343,427, 0xBCBCBC, 4, Fast
    if (ErrorLevel = 0)
    {

        ; 先暫停計時器，避免連按空白鍵期間重複排程
        SetTimer, CheckColor, Off

        Loop, 3
        {
            Send, {Space}
            if (A_Index < 3)
                Sleep, 500
        }

        ; 觸發後切換為每 1 秒偵測一次，持續 5 次
        fastCount := 5
        SetTimer, CheckColor, 1000
    }
    else if (fastCount > 0)
    {
        fastCount--
        if (fastCount = 0)
            SetTimer, CheckColor, 3000
    }
return
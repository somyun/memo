#Requires AutoHotkey v2.0

; 현재 Windows 사용자(HKCU)의 Edge 백그라운드 모드 정책 값을 1로 기록합니다.
; 실행 결과는 아래 메시지 상자로 확인합니다.
userPolicyKey := "HKCU\Software\Policies\Microsoft\Edge"

try {
    RegWrite(1, "REG_DWORD", userPolicyKey, "BackgroundModeEnabled")
    writtenValue := RegRead(userPolicyKey, "BackgroundModeEnabled")
    MsgBox(
        "RegWrite 성공`n`n"
        . "BackgroundModeEnabled = " writtenValue "`n"
        . "경로: " userPolicyKey,
        "Edge 백그라운드 모드 레지스트리 확인",
        "Iconi"
    )
} catch as err {
    MsgBox(
        "RegWrite 실패`n`n"
        . err.Message "`n`n"
        . "경로: " userPolicyKey,
        "Edge 백그라운드 모드 레지스트리 확인",
        "Iconx"
    )
}

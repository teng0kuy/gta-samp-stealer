.intel_syntax noprefix

.text

.globl _close_hook_stub
_close_hook_stub:
    pushad
    /* pushad layout: edi=0 esi=4 ebp=8 esp=12 ebx=16 edx=20 ecx=24 eax=28 */
    mov eax, dword ptr [esp+24]      /* original ecx = CDialog* */
    mov edx, dword ptr [esp+8]       /* original ebp */
    movzx edx, byte ptr [edx+8]      /* Close(char nProcessButton) */
    push edx
    push eax
    call _on_dialog_close
    add esp, 8
    popad
    .byte 0x64, 0xA1, 0x00, 0x00, 0x00, 0x00   /* mov eax, fs:[0] */
    push dword ptr [_close_hook_back]
    ret

.globl _chat_hook_stub
_chat_hook_stub:
    pushad
    mov eax, dword ptr [esp+36]      /* [entry_esp+4]: const char* szText */
    push eax
    call _on_chat_send
    add esp, 4
    popad
    .byte 0x64, 0xA1, 0x00, 0x00, 0x00, 0x00   /* mov eax, fs:[0] */
    push dword ptr [_chat_hook_back]
    ret

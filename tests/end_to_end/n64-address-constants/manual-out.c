s32 test(void) {
    u64 temp_v0;

    temp_v0 = *(u64 *)0x9200000001600000;
    *(u64 *)0x9000000000000090 = temp_v0;
    return (temp_v0 >> 0x28) & 0xFF;
}

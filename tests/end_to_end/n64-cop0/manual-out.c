void test(void) {
    M2C_MTC0(Config, M2C_MFC0(Config) | 7);
    M2C_DMTC0(EPC, M2C_DMFC0(EPC));
}

void test2(s32 arg0) {
    M2C_MTC0(TagLo, 0);
    M2C_CACHE(0x14, arg0);
    M2C_CACHE(0x1C, arg0 + 0x20);
    M2C_TLBWI();
}

void test3(s64 *arg0) {
    *arg0 = (s64) M2C_MFC0(EPC);
    M2C_ERET();
}

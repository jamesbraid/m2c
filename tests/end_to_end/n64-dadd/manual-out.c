s32 test(s32 arg0, s32 arg1, s32 arg2) {
    s32 temp_v0;

    temp_v0 = arg0 + arg1;
    return temp_v0 + ((temp_v0 - arg2) * 4);
}

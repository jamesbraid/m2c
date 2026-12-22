? bar(s64, s64);                                    /* extern */

void test(s64 arg1) {
    s64 sp0;

    sp0 = arg1;
    bar(0);
    bar(sp0, sp0);
}

s32 bar();                                          /* extern */

void test(void) {
    if (bar() != 0) {
        bar();
    }
}

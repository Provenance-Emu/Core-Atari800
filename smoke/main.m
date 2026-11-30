@import libatari800;

// A consumer supplies these frontend callbacks when linking the engine.
int UI_show_hidden_files;
int UI_SelectCartType(int type) { return type; }
void UI_Run(void) {}
int UI_Initialise(int *argc, char *argv[]) { return 1; }
int PLATFORM_Initialise(int *argc, char *argv[]) { return 1; }
int PLATFORM_Exit(int run_monitor) { return 0; }
int PLATFORM_PORT(int port) { return 0xff; }
int PLATFORM_TRIG(int trigger) { return 1; }
int PLATFORM_Keyboard(void) { return AKEY_NONE; }
void PLATFORM_DisplayScreen(void) {}
int PLATFORM_SoundSetup(Sound_setup_t *setup) { return 0; }
void PLATFORM_SoundExit(void) {}
void PLATFORM_SoundPause(void) {}
void PLATFORM_SoundContinue(void) {}
void PLATFORM_SoundLock(void) {}
void PLATFORM_SoundUnlock(void) {}

int main(void) {
    void (*volatile frame)(void) = Atari800_Frame;
    return frame == 0;
}

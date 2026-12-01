#if !__has_include(<libatari800/input.h>) || !__has_include(<libatari800/config.h>)
#error "The Atari800 public headers must be installed under libatari800/"
#endif
#if __has_include("input.h") || __has_include("config.h")
#error "The isolated Atari800 package must not install unqualified input.h or config.h"
#endif

@import libatari800;

// A consumer supplies these frontend callbacks when linking the engine.
int UI_is_active;
int UI_alt_function = -1;
char UI_atari_files_dir[UI_MAX_DIRECTORIES][FILENAME_MAX];
char UI_saved_files_dir[UI_MAX_DIRECTORIES][FILENAME_MAX];
int UI_n_atari_files_dir;
int UI_n_saved_files_dir;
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

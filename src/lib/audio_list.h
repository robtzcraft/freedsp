
#ifndef AUDIO_LIST_H
#define AUDIO_LIST_H

#include <stdbool.h>
#include <stdint.h>

#ifdef __cplusplus
extern "C" {
#endif

typedef struct AudioInputMonitor AudioInputMonitor;

typedef struct {
    uint32_t id;
    const char *name;
    const char *description;
} AudioInput;

typedef void ( *AudioInputCallback )( const AudioInput *input, void *user_data );

AudioInputMonitor *aim_new( void );

void aim_set_callbacks(AudioInputMonitor *m, AudioInputCallback on_added,
                       AudioInputCallback on_removed, void *user_data);
bool aim_start(AudioInputMonitor *m);
void aim_run(AudioInputMonitor *m);   /* bloquea hasta aim_quit() o Ctrl+C */
void aim_quit(AudioInputMonitor *m);
void aim_free(AudioInputMonitor *m);

#ifdef __cplusplus
}
#endif

#endif

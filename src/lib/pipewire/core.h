
#ifndef CORE_H
#define CORE_H

#ifdef __cplusplus
extern "C" {
#endif

void start_pipewire_core( void );
void stop_pipewire_core( void );

/* Used to get the current pipewire version */
const char* get_pipewire_data( void );

#ifdef __cplusplus
}
#endif

#endif

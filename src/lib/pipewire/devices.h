
#ifndef DEVICES_H
#define DEVICES_H

#ifdef __cplusplus
extern "C" {
#endif

#include <pipewire/pipewire.h>

void start_registry( struct pw_core *core );
void stop_registry( void );

#ifdef __cplusplus
}
#endif

#endif

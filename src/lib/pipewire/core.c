
/*
 *
 * */

#include <stdio.h>
#include <stdbool.h>
#include <pthread.h>                // Pipewire blocks the current thread

#include <pipewire/context.h>
#include <pipewire/core.h>
#include <pipewire/main-loop.h>
#include <pipewire/pipewire.h>

#include "core.h"
#include "devices.h"

static pthread_t pw_thread;
static bool is_pw_thread_active = false;
static struct pw_main_loop *loop = NULL;
static struct pw_context *context = NULL;
static struct pw_core *core = NULL;

void start_pipewire_core( void ) {
    pw_init( NULL, NULL );
    loop = pw_main_loop_new( NULL );
    if( !loop ) {
        fprintf( stderr, "Pipewire Debug: Error while creating pipewire event_loop\n" );
        pw_deinit( );
        return;
    }
    context = pw_context_new( pw_main_loop_get_loop( loop ), NULL, 0 );
    if( !context ) {
        fprintf( stderr, "Pipewire Debug: Error while creating app context\n" );
        pw_main_loop_destroy( loop );
        loop = NULL;
        pw_deinit( );
        return;
    }
    core = pw_context_connect( context, NULL, 0 );
    if( !core ) {
        fprintf( stderr, "Pipewire Debug: Error while connecting context\n" );
        pw_context_destroy( context );
        context = NULL;
        pw_main_loop_destroy( loop );
        loop = NULL;
        pw_deinit( );
        return;
    }

    start_registry( core );
    pw_main_loop_run( loop );
}

void stop_pipewire_core( ) {
    if( loop == NULL ) return;
    pw_main_loop_quit( loop );
    stop_registry( );
    if( core ) {
        pw_core_disconnect( core );
        core = NULL;
    }
    if( context ) {
        pw_context_destroy( context );
        context = NULL;
    }
    if( loop ) {
        pw_main_loop_destroy( loop );
        loop = NULL;
    }
    pw_deinit( );
}

const char* get_pipewire_data( void ) {
    return pw_get_library_version( );
}


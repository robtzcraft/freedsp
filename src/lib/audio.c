
#include <stdio.h>
#include <string.h>
#include <pthread.h>

#include "audio.h"
#include "./pipewire/core.h"

static pthread_t audio_thread;
static bool is_audio_thread_running = false;

void *thread_actions( void *data ) {
    ( void )data;
    
    printf( "audio_thread: running...\n" );
    start_pipewire_core( );

    return NULL;
}

int start_audio_thread( void ) {

    /* pthread_create: 0 on sucess, error code on fail ( OS variation ) */
    int thread = pthread_create( &audio_thread, NULL, thread_actions, NULL );
    if( thread != 0 ) {
        fprintf( stderr, "pthread_create failed: %s\n", strerror( thread ) );
        return thread;
    }
    is_audio_thread_running = true;
    return 0;
}

void stop_audio_thread( void ) {
    printf( "audio_thread: stopping...\n" );
    if( !is_audio_thread_running ) return;

    /* pthread_join: 0 on sucess, error code on fail ( OS variation ) */
    int thread_terminated = pthread_join( audio_thread, NULL );
    if( thread_terminated != 0 ) {
        fprintf( stderr, "pthread_join failed: %s\n", strerror( thread_terminated ) );
        return;
    }
    is_audio_thread_running = false;
}

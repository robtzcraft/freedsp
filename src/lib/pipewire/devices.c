
#include <stdint.h>
#include <pipewire/core.h>
#include <pipewire/pipewire.h>
#include <spa/utils/dict.h>

#include "devices.h"

static struct pw_registry *registry = NULL;
static struct spa_hook registry_listener;

static void on_global(
    void *data,
    uint32_t id,
    uint32_t permissions,
    const char *type,
    uint32_t version,
    const struct spa_dict *props
) {
    // printf( "[REGISTRY] Nuevo objeto: ID=%u TYPE=%s\n", id, type );

    if( strcmp( type, PW_TYPE_INTERFACE_Node ) != 0 ) return;
    const char *media_class = spa_dict_lookup( props, "media.class" );
    const char *name = spa_dict_lookup( props, "node.description" );
    if( !name ) name = spa_dict_lookup( props, "node.name" );
    if( !media_class || !name ) return;
    if( strcmp( media_class, "Audio/Source" ) == 0 ) printf( "\n[INPUT] %s", name );
}

static const struct pw_registry_events registry_events = {
    PW_VERSION_REGISTRY_EVENTS,
    .global = on_global,
};

void start_registry(struct pw_core *core) {
    registry = pw_core_get_registry( core, PW_VERSION_REGISTRY, 0 );
    if( !registry ) return;
    spa_zero(registry_listener);
    pw_registry_add_listener( registry, &registry_listener, &registry_events, NULL );
    printf("[REGISTRY] Listener registered\n");
}

void stop_registry( void ) {
    spa_hook_remove( &registry_listener );
    if( registry ) {
        pw_proxy_destroy((struct pw_proxy *)registry);
        registry = NULL;
    }
}

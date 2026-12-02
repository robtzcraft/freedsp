
#include <pipewire/pipewire.h>

#include <signal.h>
#include <stdlib.h>
#include <string.h>
#include "./audio_list.h"

typedef struct Entry {
    uint32_t id;
    char *name;
    char *description;
    struct Entry *next;
} Entry;

struct AudioInputMonitor {
    struct pw_main_loop *loop;
    struct pw_context *context;
    struct pw_core *core;
    struct pw_registry *registry;
    struct spa_hook registry_listener;

    Entry *entries;

    AudioInputCallback on_added;
    AudioInputCallback on_removed;
    void *user_data;
};

static char *dup_or_empty(const char *s) {
    return strdup(s ? s : "");
}

static void handle_global(void *data, uint32_t id, uint32_t permissions,
                          const char *type, uint32_t version,
                          const struct spa_dict *props) {
    (void)permissions; (void)version;
    AudioInputMonitor *m = data;

    if (!props || strcmp(type, PW_TYPE_INTERFACE_Node) != 0) return;

    const char *media_class = spa_dict_lookup(props, PW_KEY_MEDIA_CLASS);
    if (!media_class || strcmp(media_class, "Audio/Source") != 0) return;

    Entry *e = calloc(1, sizeof(*e));
    if (!e) return;
    e->id = id;
    e->name = dup_or_empty(spa_dict_lookup(props, PW_KEY_NODE_NAME));
    e->description = dup_or_empty(spa_dict_lookup(props, PW_KEY_NODE_DESCRIPTION));
    e->next = m->entries;
    m->entries = e;

    if (m->on_added) {
        AudioInput in = { e->id, e->name, e->description };
        m->on_added(&in, m->user_data);
    }
}

static void handle_global_remove(void *data, uint32_t id) {
    AudioInputMonitor *m = data;

    for (Entry **pp = &m->entries; *pp; pp = &(*pp)->next) {
        Entry *e = *pp;
        if (e->id != id) continue;

        if (m->on_removed) {
            AudioInput in = { e->id, e->name, e->description };
            m->on_removed(&in, m->user_data);
        }
        *pp = e->next;
        free(e->name);
        free(e->description);
        free(e);
        return;
    }
}

static void handle_signal(void *data, int signal_number) {
    (void)signal_number;
    aim_quit(data);
}

AudioInputMonitor *aim_new(void) {
    pw_init(NULL, NULL);
    return calloc(1, sizeof(AudioInputMonitor));
}

void aim_set_callbacks(AudioInputMonitor *m, AudioInputCallback on_added,
                       AudioInputCallback on_removed, void *user_data) {
    m->on_added = on_added;
    m->on_removed = on_removed;
    m->user_data = user_data;
}

bool aim_start(AudioInputMonitor *m) {
    m->loop = pw_main_loop_new(NULL);
    if (!m->loop) return false;

    struct pw_loop *l = pw_main_loop_get_loop(m->loop);
    pw_loop_add_signal(l, SIGINT, handle_signal, m);
    pw_loop_add_signal(l, SIGTERM, handle_signal, m);

    m->context = pw_context_new(l, NULL, 0);
    if (!m->context) return false;

    m->core = pw_context_connect(m->context, NULL, 0);
    if (!m->core) return false;

    m->registry = pw_core_get_registry(m->core, PW_VERSION_REGISTRY, 0);
    if (!m->registry) return false;

    static const struct pw_registry_events events = {
        .version = PW_VERSION_REGISTRY_EVENTS,
        .global = handle_global,
        .global_remove = handle_global_remove,
    };
    pw_registry_add_listener(m->registry, &m->registry_listener, &events, m);
    return true;
}

void aim_run(AudioInputMonitor *m)  { pw_main_loop_run(m->loop); }
void aim_quit(AudioInputMonitor *m) { pw_main_loop_quit(m->loop); }

void aim_free(AudioInputMonitor *m) {
    if (!m) return;

    if (m->registry) {
        spa_hook_remove(&m->registry_listener);
        pw_proxy_destroy((struct pw_proxy *)m->registry);
    }
    if (m->core)    pw_core_disconnect(m->core);
    if (m->context) pw_context_destroy(m->context);
    if (m->loop)    pw_main_loop_destroy(m->loop);

    while (m->entries) {
        Entry *e = m->entries;
        m->entries = e->next;
        free(e->name);
        free(e->description);
        free(e);
    }
    free(m);
    pw_deinit();
}

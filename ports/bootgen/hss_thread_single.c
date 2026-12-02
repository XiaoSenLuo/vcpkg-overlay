/*
 * Single-threaded build of the interface declared in hss_thread.h, for hosts
 * without pthreads (MSVC). hss_thread_init returns 0, which the callers treat
 * as "run everything on the calling thread", so each work item issued by the
 * LMS code is executed inline.
 */

#include "hss_thread.h"

struct thread_collection *hss_thread_init(int num_thread) {
    (void)num_thread;
    return 0;
}

void hss_thread_issue_work(struct thread_collection *col,
            void (*function)(const void *detail,
                             struct thread_collection *col),
            const void *detail, size_t size_detail_structure) {
    (void)size_detail_structure;
    function(detail, col);
}

void hss_thread_done(struct thread_collection *col) {
    (void)col;
}

void hss_thread_before_write(struct thread_collection *col) {
    (void)col;
}

void hss_thread_after_write(struct thread_collection *col) {
    (void)col;
}

unsigned hss_thread_num_tracks(int num_thread) {
    (void)num_thread;
    return 1;
}

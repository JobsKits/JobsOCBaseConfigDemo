//  jmdb_demo.h
//  JobsMobileDB
//
//  Created by Jobs on 2026年12月15日，星期二.
//

#pragma once
#ifdef __cplusplus
extern "C" {
#endif

// Blocking. Pass NUL-terminated UTF-8 and release the returned buffer once.
__attribute__((visibility("default"))) char *jmdb_demo_run(const char *json);
__attribute__((visibility("default"))) void jmdb_demo_release(char *result);

#ifdef __cplusplus
}
#endif

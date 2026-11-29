// macos_compat.h
// Workaround fuer Qt 6.x mit macOS-26-SDK (Xcode 26) auf Apple Silicon:
// qyieldcpu.h ruft __yield() auf, ohne <arm_acle.h> einzubinden
// ("implicitly declaring library function '__yield'").
// Wird per -include vor jeder Uebersetzungseinheit eingebunden (siehe pihk3.pro).
#ifndef MACOS_COMPAT_H
#define MACOS_COMPAT_H
#if defined(__APPLE__) && defined(__aarch64__)
#include <arm_acle.h>
#endif
#endif

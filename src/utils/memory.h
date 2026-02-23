#pragma once
#include <iostream>
// clang-format off
#include <windows.h>
#include <psapi.h>
// clang-format on

size_t constexpr KB(const size_t x) {
    return x * 1024ull;
}
size_t constexpr MB(const size_t x) {
    return KB(x) * 1024ull;
}
float constexpr BYTES_TO_MB(const size_t x) {
    return static_cast<float>(x) / (1024.f * 1024.f);
}

inline void printStackUsage() {
#ifdef _M_X64
    auto tib = reinterpret_cast<NT_TIB *>(NtCurrentTeb());
#else
    NT_TIB *tib = (NT_TIB *)__readfsdword(0x18);
#endif
    void *stackBase = tib->StackBase;
    void *stackLimit = tib->StackLimit;
    char dummy;
    void *currentStackPtr = &dummy;
    const SIZE_T used =
        reinterpret_cast<SIZE_T>(stackBase) - reinterpret_cast<SIZE_T>(currentStackPtr);
    const SIZE_T total = reinterpret_cast<SIZE_T>(stackBase) - reinterpret_cast<SIZE_T>(stackLimit);
    const float percent = static_cast<float>(used) / static_cast<float>(total) * 100.0f;
    std::cout << "Stack usage: " << percent << "% (" << BYTES_TO_MB(used) << " MB of "
              << BYTES_TO_MB(total) << " MB)\n";
}

inline void printMemoryUsage() {
    PROCESS_MEMORY_COUNTERS pmc;
    GetProcessMemoryInfo(GetCurrentProcess(), &pmc, sizeof(pmc));
    std::cout << "Working set: " << pmc.WorkingSetSize / (1000 * 1000) << " Mb\n";
}

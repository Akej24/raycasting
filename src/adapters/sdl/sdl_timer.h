#pragma once
#include <SDL3/SDL.h>
#include "engine/contracts.h"

struct SdlTimer final : Timer {
    double now() const override {
        return static_cast<double>(SDL_GetPerformanceCounter()) /
               static_cast<double>(SDL_GetPerformanceFrequency());
    }
};

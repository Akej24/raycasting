#pragma once
#include <SDL3/SDL.h>
#include "engine/contracts.h"

struct SdlInput : Input {
    void processInput(const SDL_Event &event) override {
        if (event.type == SDL_EVENT_KEY_DOWN || event.type == SDL_EVENT_KEY_UP) {
            const bool pressed = event.type == SDL_EVENT_KEY_DOWN;
            switch (event.key.key) {
            case SDLK_W:
            case SDLK_UP:
                up = pressed;
                break;
            case SDLK_S:
            case SDLK_DOWN:
                down = pressed;
                break;
            case SDLK_A:
            case SDLK_LEFT:
                left = pressed;
                break;
            case SDLK_D:
            case SDLK_RIGHT:
                right = pressed;
                break;
            case SDLK_Q:
                q = pressed;
                break;
            case SDLK_E:
                e = pressed;
                break;
            case SDLK_SPACE:
                space = pressed;
                break;
            }
        }
    }
};

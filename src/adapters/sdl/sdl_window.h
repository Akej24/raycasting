#pragma once
#include <SDL3/SDL.h>
#include <stdexcept>
#include <string>
#include "adapters/sdl/sdl_input.h"
#include "engine/contracts.h"

struct SdlWindow final : Window {
    SdlWindow(const std::string &title, const int w, const int h) : width(w), height(h) {
        if (SDL_Init(SDL_INIT_VIDEO) < 0) throw std::runtime_error(SDL_GetError());

        window = SDL_CreateWindow(title.c_str(), w, h, SDL_WINDOW_RESIZABLE);
        if (!window) throw std::runtime_error(SDL_GetError());

        renderer = SDL_CreateRenderer(window, nullptr);
        if (!renderer) throw std::runtime_error(SDL_GetError());

        SDL_Delay(16);
        running = true;
    }

    ~SdlWindow() override {
        SDL_DestroyRenderer(renderer);
        SDL_DestroyWindow(window);
        SDL_Quit();
    }

    int getWidth() const override { return width; }
    int getHeight() const override { return height; }
    void resetResizeFlag() override { resized = false; }
    bool isResized() const override { return resized; }
    bool isOpen() const override { return running; }
    void close() override { running = false; }
    SDL_Renderer *getRendererHandle() const { return renderer; }

    void pollEvents(Input &input) override {
        SDL_Event e;
        while (SDL_PollEvent(&e)) {
            if (e.type == SDL_EVENT_QUIT) { running = false; }
            if (e.type == SDL_EVENT_WINDOW_RESIZED) {
                resized = true;
                SDL_GetWindowSize(window, &width, &height);
            }
            input.processInput(e);
        }
    }

  private:
    SDL_Renderer *renderer;
    SDL_Window *window;
    int width, height;
    bool running, resized;
};

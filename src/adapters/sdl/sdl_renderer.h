#pragma once
#include <SDL3/SDL.h>
#include <cmath>
#include "engine/contracts.h"

struct SdlRenderer final : Renderer {
    explicit SdlRenderer(SDL_Renderer *r) : renderer(r) {}

    void setDrawColor(const Color &color) override {
        SDL_SetRenderDrawColor(renderer, color.r, color.g, color.b, color.a);
    }

    void clear() override { SDL_RenderClear(renderer); }
    void present() override { SDL_RenderPresent(renderer); }
    void drawRect(const FPoint &p, const float w, const float h) override {
        const SDL_FRect rect{p.x, p.y, w, h};
        SDL_RenderFillRect(renderer, &rect);
    }

    void drawLine(const FPoint &p1, const FPoint &p2) override {
        SDL_RenderLine(renderer, p1.x, p1.y, p2.x, p2.y);
    }

    void drawLine(const IPoint &p1, const IPoint &p2) override {
        SDL_RenderLine(renderer, p1.x, p1.y, p2.x, p2.y);
    }

    void drawPixel(const IPoint &p, const Color &color) override {
        SDL_SetRenderDrawColor(renderer, color.r, color.g, color.b, color.a);
        SDL_RenderPoint(renderer, p.x, p.y);
    }

    void drawColumnBuffer(
            const FPoint &p, const float width, const std::vector<Color> &buffer) override {
        SDL_Texture *columnTexture = SDL_CreateTexture(
                renderer, SDL_PIXELFORMAT_RGBA8888, SDL_TEXTUREACCESS_STREAMING, 1, buffer.size());
        void *pixels;
        int pitch;
        SDL_LockTexture(columnTexture, nullptr, &pixels, &pitch);
        Uint32 *texPixels = static_cast<Uint32 *>(pixels);
        for (size_t i = 0; i < buffer.size(); i++) {
            const Color &c = buffer[i];
            texPixels[i] = (c.r << 24) | (c.g << 16) | (c.b << 8) | c.a;
        }
        SDL_UnlockTexture(columnTexture);
        SDL_FRect dstRect{p.x, p.y, width, (static_cast<float>(buffer.size()))};
        SDL_RenderTexture(renderer, columnTexture, nullptr, &dstRect);
        SDL_DestroyTexture(columnTexture);
    }

    void drawTexture(const FPoint &p,
            const float width,
            const float height,
            const TexturesManager::Texture &texture) override {
        SDL_Texture *sdlTexture = SDL_CreateTexture(renderer,
                SDL_PIXELFORMAT_RGBA8888,
                SDL_TEXTUREACCESS_STREAMING,
                texture.width,
                texture.height);
        void *pixels;
        int pitch;
        SDL_LockTexture(sdlTexture, nullptr, &pixels, &pitch);
        Uint32 *texPixels = static_cast<Uint32 *>(pixels);
        for (int y = 0; y < texture.height; y++) {
            for (int x = 0; x < texture.width; x++) {
                const Color &c = texture.sample({x, y});
                texPixels[y * texture.width + x] = (c.r << 24) | (c.g << 16) | (c.b << 8) | c.a;
            }
        }
        SDL_UnlockTexture(sdlTexture);
        SDL_FRect dstRect{p.x, p.y, width, height};
        SDL_RenderTexture(renderer, sdlTexture, nullptr, &dstRect);
        SDL_DestroyTexture(sdlTexture);
    }

    void fillCircle(const FPoint &p, const float radius) override {
        for (int y = -radius; y <= radius; y++) {
            int dx = static_cast<int>(std::sqrt(radius * radius - y * y));
            SDL_RenderLine(renderer, p.x - dx, p.y + y, p.x + dx, p.y + y);
        }
    }

    SDL_Renderer *get() const { return renderer; }

  private:
    SDL_Renderer *renderer;
};

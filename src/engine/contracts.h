#pragma once
#include <SDL3/SDL.h>
#include <vector>
#include "utils/color.h"
#include "utils/geometry.h"

struct Timer {
    virtual ~Timer() = default;
    virtual double now() const = 0;
};

struct Input {
    bool up = false;
    bool down = false;
    bool left = false;
    bool right = false;
    bool space = false;
    bool q = false;
    bool e = false;
    bool a_left = false;
    bool a_right = false;
    virtual void processInput(const SDL_Event &event) = 0; // TODO
};

struct Window {
    virtual ~Window() = default;
    virtual int getWidth() const = 0;
    virtual int getHeight() const = 0;
    virtual void resetResizeFlag() = 0;
    virtual bool isResized() const = 0;
    virtual bool isOpen() const = 0;
    virtual void close() = 0;
    virtual void pollEvents(Input &input) = 0;
};

struct TexturesManager {
    struct Texture {
        int width, height;
        std::vector<Color> pixels;
        const Color &sample(const IPoint &p) const { return pixels[p.y * width + p.x]; }
    };
    virtual ~TexturesManager() = default;
    virtual const Texture &getTextureForValue(int value) const = 0;
};

struct Renderer {
    virtual ~Renderer() = default;
    virtual void setDrawColor(const Color &color) = 0;
    virtual void clear() = 0;
    virtual void present() = 0;
    virtual void drawRect(const FPoint &p, float w, float h) = 0;
    virtual void drawLine(const FPoint &p1, const FPoint &p2) = 0;
    virtual void drawLine(const IPoint &p1, const IPoint &p2) = 0;
    virtual void drawPixel(const IPoint &p, const Color &color) = 0;
    virtual void drawColumnBuffer(
            const FPoint &p, float width, const std::vector<Color> &buffer) = 0;
    virtual void fillCircle(const FPoint &p, float r) = 0;
    virtual void drawTexture(const FPoint &p,
            float width,
            float height,
            const TexturesManager::Texture &texture) = 0;
};

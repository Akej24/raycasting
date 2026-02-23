#pragma once
#include <cstdint>

struct Color {
    uint8_t r, g, b, a;
    constexpr Color() noexcept : r(0), g(0), b(0), a(255) {}
    constexpr Color(
            const uint8_t r_, const uint8_t g_, const uint8_t b_, const uint8_t a_ = 255) noexcept :
        r(r_), g(g_), b(b_), a(a_) {}
    void darken(const float factor) {
        r = r * factor;
        g = g * factor;
        b = b * factor;
    }
    static constexpr Color black() { return Color(0, 0, 0); }
    static constexpr Color white() { return Color(255, 255, 255); }
    static constexpr Color red() { return Color(255, 0, 0); }
    static constexpr Color green() { return Color(0, 255, 0); }
    static constexpr Color blue() { return Color(0, 0, 255); }
    static constexpr Color lightGray() { return Color(180, 180, 180); }
    static constexpr Color gray() { return Color(128, 128, 128); }
    static constexpr Color darkGray() { return Color(50, 50, 50); }
    static constexpr Color yellow() { return Color(255, 255, 0); }
};

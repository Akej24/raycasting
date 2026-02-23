#pragma once
#include <cmath>

constexpr int sign(const float v) noexcept {
    return (v < 0.0f) ? -1 : 1;
}
constexpr int floorToInt(const float v) noexcept {
    return static_cast<int>(std::floor(v));
}
constexpr float safeInverse(const float value, const float defaultIfZero = 1e30f) noexcept {
    return value == 0.0f ? defaultIfZero : std::fabs(1.0f / value);
}
constexpr int clamp(const int value, const int minVal, const int maxVal) {
    return value < minVal ? minVal : value > maxVal ? maxVal : value;
}

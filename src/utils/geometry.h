#pragma once
template <typename T> class Circle {
    T centerX, centerY, radius;
    Circle() : centerX(0), centerY(0), radius(0) {}
    Circle(T cx_, T cy_, T r_) : centerX(cx_), centerY(cy_), radius(r_) {}
};

using FCircle = Circle<float>;
using ICircle = Circle<int>;

template <typename T> struct Vec2 {
    T x, y;
    constexpr Vec2() : x(0), y(0) {}
    constexpr Vec2(T x_, T y_) : x(x_), y(y_) {}
    Vec2 operator+(const Vec2 &other) const { return Vec2{x + other.x, y + other.y}; }
    Vec2 operator-(const Vec2 &other) const { return Vec2{x - other.x, y - other.y}; }
    Vec2 operator*(T scalar) const { return Vec2{x * scalar, y * scalar}; }
    Vec2 operator/(T scalar) const { return Vec2{x / scalar, y / scalar}; }
    Vec2 &operator+=(const Vec2 &other) {
        x += other.x;
        y += other.y;
        return *this;
    }
    Vec2 &operator-=(const Vec2 &other) {
        x -= other.x;
        y -= other.y;
        return *this;
    }
    Vec2 &operator*=(T scalar) {
        x *= scalar;
        y *= scalar;
        return *this;
    }
};

using FPoint = Vec2<float>;
using IPoint = Vec2<int>;

using FVec2 = Vec2<float>;
using IVec2 = Vec2<int>;

template <typename T> struct Rect {
    Vec2<T> start, size;
    constexpr Rect() : start({0, 0}), size({0, 0}) {}
    constexpr Rect(Vec2<T> start_, Vec2<T> size_) : start(start_), size(size_) {}
};

using FRect = Rect<float>;
using IRect = Rect<int>;

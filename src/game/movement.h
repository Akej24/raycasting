#pragma once
#include <cmath>
#include "engine/contracts.h"
#include "game/map.h"
#include "utils/geometry.h"

struct Movement {
    explicit Movement(const float moveSpeed_, const float rotationSpeed_) :
        speed(moveSpeed_), rotationSpeed(rotationSpeed_) {}

    void move(FPoint &pos,
        const FVec2 &dir,
        const Input &input,
        const WorldView &worldView,
        const float dt) const {
        if (dt <= 0.0f) return;

        const FVec2 forward{dir.x, dir.y};
        const FVec2 strafe{-dir.y, dir.x};
        FVec2 delta{0.0f, 0.0f};
        if (input.up) delta += forward;
        if (input.down) delta -= forward;
        if (input.left) delta -= strafe;
        if (input.right) delta += strafe;
        delta *= speed * dt;

        const FPoint nextPos = pos + delta;
        const int cellSize = worldView.getCellSize();
        if (!worldView.isWall(FPoint{(nextPos.x / cellSize), (pos.y / cellSize)}))
            pos.x = nextPos.x;
        if (!worldView.isWall(FPoint{(pos.x / cellSize), (nextPos.y / cellSize)}))
            pos.y = nextPos.y;
    }

    void rotate(FVec2 &dir, const Input &input, const float dt) const {
        if (dt <= 0.0f) return;
        if (input.q) rotateDir(dir, -rotationSpeed * dt);
        if (input.e) rotateDir(dir, rotationSpeed * dt);
    }

  private:
    float speed, rotationSpeed;

    static void rotateDir(FVec2 &dir, const float angle) {
        const float newX = dir.x * std::cos(angle) - dir.y * std::sin(angle);
        const float newY = dir.x * std::sin(angle) + dir.y * std::cos(angle);
        dir.x = newX;
        dir.y = newY;
    }
};

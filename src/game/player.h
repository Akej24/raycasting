#pragma once
#include "engine/contracts.h"
#include "game/camera.h"
#include "game/map.h"
#include "game/movement.h"
#include "utils/geometry.h"

struct Player {
    FPoint pos;
    FVec2 dir;
    Camera camera;

    explicit Player(const FPoint &pos_, const Movement &movement_, const Camera &camera_) :
        pos(pos_), dir{1.0f, 0.0f}, camera(camera_), movement(movement_) {}

    void updatePos(const Input &input, const WorldView &worldView, const float dt) {
        movement.move(pos, dir, input, worldView, dt);
        movement.rotate(dir, input, dt);
    }

  private:
    Movement movement;
};

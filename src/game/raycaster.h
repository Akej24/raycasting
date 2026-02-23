#pragma once
#include "game/map.h"
#include "utils/geometry.h"
#include "utils/numeric.h"

// DDA - Digital Differential Analyzer
namespace RayCaster {
    constexpr int MAX_CHECKS = 1000;

    struct Hit {
        IPoint mapTile;
        FPoint hitPos;
        float perpDist, wallPercentage;
        bool side, hit;
    };

    inline Hit castRay(const FPoint &pos, const FVec2 &rayDir, const WorldView &worldView) {
        const FVec2 deltaDist = {safeInverse(rayDir.x), safeInverse(rayDir.y)};
        IPoint mapTile = {floorToInt(pos.x), floorToInt(pos.y)};
        FVec2 sideDist = {rayDir.x < 0 ? (pos.x - mapTile.x) * deltaDist.x
                                       : (mapTile.x + 1.0f - pos.x) * deltaDist.x,
                rayDir.y < 0 ? (pos.y - mapTile.y) * deltaDist.y
                             : (mapTile.y + 1.0f - pos.y) * deltaDist.y};
        bool side = false;
        for (size_t ignore = 0; ignore < MAX_CHECKS; ignore++) {
            if (sideDist.x < sideDist.y) {
                sideDist.x += deltaDist.x;
                mapTile.x += sign(rayDir.x);
                side = false;
            } else {
                sideDist.y += deltaDist.y;
                mapTile.y += sign(rayDir.y);
                side = true;
            }
            if (worldView.isWall(mapTile)) {
                const float perpDist = side ? sideDist.y - deltaDist.y : sideDist.x - deltaDist.x;
                float wallX = side ? pos.x + perpDist * rayDir.x : pos.y + perpDist * rayDir.y;
                wallX -= static_cast<int>(wallX);
                const FPoint hitPos = {pos.x + rayDir.x * perpDist, pos.y + rayDir.y * perpDist};
                return {mapTile, hitPos, perpDist, wallX, side, true};
            }
        }
        return {mapTile, {0.0f, 0.0f}, 0.0f, 0.0f, false, false};
    }
}

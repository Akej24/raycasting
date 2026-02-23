#pragma once
#include <algorithm>
#include <cmath>
#include <vector>
#include "engine/contracts.h"
#include "game/map.h"
#include "game/raycaster.h"
#include "utils/color.h"
#include "utils/geometry.h"

struct Sprite {
    FPoint pos;
    int textureNumber;
};

struct Camera {
    explicit Camera(const IRect &cameraWindow_,
            TexturesManager &texturesManager_,
            const float fov_,
            const float fog_,
            const int rays_) :
        cameraWindow(cameraWindow_),
        texturesManager(texturesManager_),
        columnBuffer(static_cast<int>(cameraWindow_.size.y)),
        fov(fov_),
        fog(fog_),
        rays(rays_) {}

    void updatePovWindowSize(const int newWidth, const float aspectRatio) {
        cameraWindow.size.x = newWidth;
        cameraWindow.size.y = newWidth / aspectRatio;
    }

    void resizeColumnBuffer() { columnBuffer.resize(cameraWindow.size.y); }

    std::vector<FPoint> renderPov(Renderer &renderer,
            const FVec2 &playerDir,
            const FPoint &playerPos,
            const WorldView &worldView,
            std::vector<Sprite> &sprites) {
        const int cellSize = worldView.getCellSize();
        const int width = cameraWindow.size.x;
        const int height = cameraWindow.size.y;
        const float columnWidth =
                static_cast<float>(cameraWindow.size.x) / static_cast<float>(rays);
        const FPoint pos = {playerPos.x / cellSize, playerPos.y / cellSize};
        std::vector<FPoint> hitPositions;
        for (size_t ray = 0; ray < rays; ray++) {
            FVec2 rayDir = computeRayDir(playerDir, computeCameraX(ray));
            RayCaster::Hit hit = RayCaster::castRay(pos, rayDir, worldView);
            if (isHitInvalid(hit, worldView)) continue;
            hitPositions.push_back(hit.hitPos);
            const float lineLength = height / hit.perpDist;
            const float drawStart = clamp((height - lineLength) / 2, 0.0f, height);
            const float drawEnd = clamp(drawStart + lineLength, drawStart, height);
            fillBufferWithFloorAndCeiling(rayDir, pos, drawEnd, height);
            fillBufferWithWall(hit, worldView, lineLength, drawStart, drawEnd, height);
            fillBufferWithSprites(static_cast<int>(ray * columnWidth),
                    hit.perpDist,
                    playerDir,
                    playerPos,
                    cellSize,
                    width,
                    height,
                    sprites);
            const FPoint columnCorner{ray * columnWidth + cameraWindow.start.x,
                    static_cast<float>(cameraWindow.start.y)};
            renderer.drawColumnBuffer(columnCorner, columnWidth, columnBuffer);
        }
        drawSword(renderer);
        return hitPositions;
    }

  private:
    IRect cameraWindow;
    TexturesManager &texturesManager;
    std::vector<Color> columnBuffer;
    float fov, fog;
    int rays;

    void fillBufferWithWall(const RayCaster::Hit &hit,
            const WorldView &worldView,
            const float lineLength,
            const float drawStart,
            const float drawEnd,
            const int height) {
        const TexturesManager::Texture &texture =
                texturesManager.getTextureForValue(worldView.getTileValue(hit.mapTile));
        const float textureStep = texture.height / lineLength;
        const float textureX = hit.side ? (1 - hit.wallPercentage) * texture.width
                                        : hit.wallPercentage * texture.width;
        float textureY = (drawStart - (height - lineLength) / 2) * textureStep;
        for (int y = drawStart; y < drawEnd; y++) {
            Color wallSample =
                    texture.sample(IPoint{static_cast<int>(textureX), static_cast<int>(textureY)});
            wallSample.darken(shade(hit.perpDist));
            columnBuffer[y] = wallSample;
            textureY += textureStep;
        }
    }

    void fillBufferWithFloorAndCeiling(
            const FVec2 &rayDir, const FPoint &pos, const float drawEnd, const int height) {
        const TexturesManager::Texture &floorTexture = texturesManager.getTextureForValue(6);
        const TexturesManager::Texture &ceilingTexture = texturesManager.getTextureForValue(7);
        for (size_t y = drawEnd; y < height; y++) {
            const float cameraZ = height / 2.0f;
            const float distance = cameraZ / (y - cameraZ);
            const FPoint worldPos{pos.x + rayDir.x * distance, pos.y + rayDir.y * distance};
            const IPoint texturePixel{
                    static_cast<int>(worldPos.x * floorTexture.width) % floorTexture.width,
                    static_cast<int>(worldPos.y * floorTexture.height) % floorTexture.height};
            Color floorSample = floorTexture.sample({texturePixel.x, texturePixel.y});
            Color ceilingSample = ceilingTexture.sample({texturePixel.x, texturePixel.y});
            floorSample.darken(shade(distance));
            ceilingSample.darken(shade(distance));
            columnBuffer[y] = floorSample;
            columnBuffer[height - y - 1] = ceilingSample;
        }
    }

    void fillBufferWithSprites(const int screenX,
            const float wallDepth,
            const FVec2 &playerDir,
            const FPoint &playerPos,
            const int cellSize,
            const float screenWidth,
            const float screenHeight,
            std::vector<Sprite> &sprites) {
        const FVec2 plane{-playerDir.y * fov, playerDir.x * fov};
        for (const auto &[spritePos, spriteTextureNumber] : sprites) {
            const FVec2 spriteRel{spritePos.x - playerPos.x, spritePos.y - playerPos.y};
            const float invDet = 1.0f / (plane.x * playerDir.y - playerDir.x * plane.y);
            const FVec2 transform{invDet * (playerDir.y * spriteRel.x - playerDir.x * spriteRel.y),
                    invDet * (-plane.y * spriteRel.x + plane.x * spriteRel.y)};
            if (transform.y <= 0 || transform.y >= wallDepth * cellSize) continue;
            const int spriteScreenX = screenWidth / 2 * (1 + transform.x / transform.y);
            const float spriteSize = (cellSize / transform.y) * 400.0f;

            const int startX = spriteScreenX - spriteSize / 2;
            const int endX = spriteScreenX + spriteSize / 2;
            if (screenX < startX || screenX >= endX) continue;
            const int startY = std::max(0.0f, screenHeight / 2);
            const int endY = std::min(screenHeight, startY + spriteSize);

            const TexturesManager::Texture &spriteTexture =
                    texturesManager.getTextureForValue(spriteTextureNumber);
            const int textureX = (screenX - startX) * spriteTexture.width / spriteSize;
            const float shadeFactor = std::hypot(spriteRel.x, spriteRel.y) / cellSize;
            for (int y = startY; y < endY; y++) {
                const int textureY = (y - startY) * spriteTexture.height / spriteSize;
                Color spriteSample = spriteTexture.sample({textureX, textureY});
                if (fullBlackOrAlphaZero(spriteSample)) continue;
                spriteSample.darken(shade(shadeFactor));
                columnBuffer[y] = spriteSample;
            }
        }
    }

    void drawSword(Renderer &renderer) const {
        const int swordWidth = 0.4 * cameraWindow.size.x;
        const int swordHeight = 0.4 * cameraWindow.size.x;
        renderer.drawTexture(
                FPoint{static_cast<float>(cameraWindow.start.x + cameraWindow.size.x - swordWidth),
                        static_cast<float>(
                                cameraWindow.start.y + cameraWindow.size.y - swordHeight)},
                swordWidth,
                swordHeight,
                texturesManager.getTextureForValue(11));
    }

    static bool isHitInvalid(const RayCaster::Hit &hit, const WorldView &worldView) {
        return !hit.hit || !worldView.inBounds(hit.mapTile) || hit.wallPercentage < 0.0f ||
               hit.wallPercentage > 1.0f || worldView.getTileValue(hit.mapTile) == 0;
    }

    static bool fullBlackOrAlphaZero(const Color &color) {
        return color.a == 0 || (color.r == 0 && color.g == 0 && color.b == 0);
    }

    constexpr float shade(const float distance) const { return 1.0f / brightness(distance); }

    constexpr float brightness(const float distance) const { return distance * fog + 1.0f; }

    constexpr float computeCameraX(const int ray) const {
        return 2.0f * ray / static_cast<float>(rays) - 1.0f;
    }

    constexpr FVec2 computeRayDir(const FVec2 &dir, const float cameraX) const {
        return {dir.x - dir.y * fov * cameraX, dir.y + dir.x * fov * cameraX};
    }
};

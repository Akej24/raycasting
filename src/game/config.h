#pragma once
#include <string>
#include <unordered_map>
#include "camera.h"
#include "game/map.h"
#include "utils/geometry.h"

namespace Config {
    static constexpr auto texturesDir = "textures/";
    static constexpr auto atlasFilePath = "atlas.png";

    inline std::unordered_map<int, std::string> Textures{{
            {1, "redbrick.png"},
            {2, "eagle.png"},
            {3, "dungeon150.png"},
            {4, "greystone.png"},
            {5, "bluestone.png"},
            {6, "mossy.png"},
            {7, "wood.png"},
            {8, "colorstone.png"},
            {9, "pillar.png"},
            {10, "barrel.png"},
            {11, "sworda.png"},
    }};

    inline std::vector sprites = {Sprite{FPoint{394.0f, 758.0f}, 9},
            Sprite{FPoint{394.0f, 658.0f}, 10},
            Sprite{FPoint{3.0f, 3.0f}, 9}};

    inline Map<8, 16> World{160.0f,
            {{1, 5, 1, 1, 1, 5, 1, 1},
                    {5, 0, 0, 0, 5, 0, 0, 1},
                    {6, 0, 3, 0, 6, 0, 0, 1},
                    {5, 0, 0, 0, 3, 1, 0, 5},
                    {4, 0, 0, 0, 0, 0, 0, 5},
                    {4, 0, 0, 0, 0, 0, 0, 5},
                    {4, 0, 3, 0, 0, 0, 0, 5},
                    {4, 0, 3, 0, 0, 0, 0, 5},
                    {4, 0, 3, 0, 0, 0, 0, 5},
                    {4, 0, 3, 0, 0, 0, 0, 5},
                    {4, 0, 3, 0, 0, 5, 0, 5},
                    {4, 0, 3, 0, 0, 5, 0, 5},
                    {4, 0, 3, 0, 0, 5, 0, 5},
                    {4, 0, 3, 0, 0, 5, 0, 5},
                    {4, 0, 3, 0, 0, 5, 0, 5},
                    {1, 3, 3, 3, 1, 5, 5, 1}}};

    struct Camera {
        static constexpr float cameraAspectRatio = 4.0f / 3.0f;
        static constexpr float cameraWindowSizeFactor = 0.5f;
        static constexpr IPoint cameraMargin{30, 30};
        static constexpr float fov = 0.66f;
        static constexpr float fog = 0.96f;
        static constexpr int rays = 300;
        static constexpr int targetFps = 120;
    };

    struct Window {
        static constexpr auto windowName = "Ray caster";
        static constexpr int windowWidth = 1100;
        static constexpr int windowHeight =
                static_cast<int>(windowWidth / Camera::cameraAspectRatio);
    };

    struct Player {
        static constexpr FPoint playerStartPos{280.0f, 350.0f};
        static constexpr float playerSpeed = 300.0f;
        static constexpr float playerRotationSpeed = 2.0f;
    };
}

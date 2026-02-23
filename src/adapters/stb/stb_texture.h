#pragma once
#include <cstring>
#include <stdexcept>
#include <string>
#include <unordered_map>
#include <vector>
#include "engine/contracts.h"

#define STB_IMAGE_IMPLEMENTATION
#include <bits/atomic_base.h>

#include "libs/stb/stb_image.h"

inline TexturesManager::Texture loadFromPng(const std::string &path) {
    int w, h, channels;
    unsigned char *data = stbi_load(path.c_str(), &w, &h, &channels, 4);
    if (!data) throw std::runtime_error("Failed to load image: " + path);
    TexturesManager::Texture texture{w, h, std::vector<Color>(w * h)};
    for (size_t i = 0; i < texture.pixels.size(); i++)
        texture.pixels[i] = Color{data[i * 4], data[i * 4 + 1], data[i * 4 + 2], data[i * 4 + 3]};
    stbi_image_free(data);
    return texture;
}

struct StbAtlasManager final : TexturesManager {
    explicit StbAtlasManager(const std::string &dir, const std::string &atlasPath_) {
        atlas = loadFromPng(dir + atlasPath_);
        temp.pixels.resize(cellSize * cellSize);
    }

    const Texture &getTextureForValue(const int value) const override {
        const int cellX = value % (atlas.width / cellSize);
        const int cellY = value / (atlas.width / cellSize);
        for (int y = 0; y < cellSize; ++y) {
            const Color *src =
                    &atlas.pixels[(cellY * cellSize + y) * atlas.width + cellX * cellSize];
            Color *dst = &temp.pixels[y * cellSize];
            std::memcpy(dst, src, cellSize * sizeof(Color));
        }
        return temp;
    }

  private:
    static constexpr int cellSize = 64;
    Texture atlas;
    mutable Texture temp{cellSize, cellSize, {}};
};

struct StbTexturesManager final : TexturesManager {
    explicit StbTexturesManager(
            const std::string &dir, const std::unordered_map<int, std::string> &textures_) {
        for (auto &[value, path] : textures_)
            textures.emplace(value, loadFromPng(dir + path));
    }

    const Texture &getTextureForValue(const int value) const override {
        const auto it = textures.find(value);
        if (it == textures.end())
            throw std::runtime_error("Texture not found: " + std::to_string(value));
        return it->second;
    }

  private:
    std::unordered_map<int, Texture> textures;
};

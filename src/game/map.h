#pragma once
#include <array>
#include <initializer_list>
#include "utils/geometry.h"

struct WorldView {
    virtual ~WorldView() = default;
    virtual bool isWall(const IPoint &p) const = 0;
    virtual bool isWall(const FPoint &p) const = 0;
    virtual int getTileValue(const IPoint &p) const = 0;
    virtual int getTileValue(const FPoint &p) const = 0;
    virtual bool inBounds(const IPoint &v) const = 0;
    virtual float getCellSize() const = 0;
    virtual int getWidth() const = 0;
    virtual int getHeight() const = 0;
};

struct Tile {
    int value;

    Tile() : value(0) {}

    explicit Tile(const int value_) : value(value_) {}
};

template <int WIDTH, int HEIGHT> struct Map final : WorldView {
    explicit Map(const float cellSize_,
            const std::initializer_list<std::initializer_list<int>> &layout) :
        cellSize(cellSize_) {
        for (int y = 0; y < HEIGHT; y++)
            for (int x = 0; x < WIDTH; x++)
                grid[y][x] = Tile(layout.begin()[y].begin()[x]);
    }

    ~Map() override = default;

    bool isWall(const FPoint &p) const override {
        return isWall(IPoint{static_cast<int>(p.x), static_cast<int>(p.y)});
    }

    bool isWall(const IPoint &p) const override {
        return p.x < 0 || p.y < 0 || p.x >= WIDTH || p.y >= HEIGHT ||
               grid.at(p.y).at(p.x).value != 0;
    }

    int getTileValue(const IPoint &p) const override { return grid.at(p.y).at(p.x).value; }
    int getTileValue(const FPoint &p) const override { return grid.at(p.y).at(p.x).value; }

    bool inBounds(const IPoint &v) const override {
        return v.x >= 0 && v.y >= 0 && v.x < WIDTH && v.y < HEIGHT;
    }

    float getCellSize() const override { return cellSize; }
    int getWidth() const override { return WIDTH; }
    int getHeight() const override { return HEIGHT; }

  private:
    std::array<std::array<Tile, WIDTH>, HEIGHT> grid;
    float cellSize;
};

#pragma once
#include "engine/contracts.h"
#include "game/map.h"

struct Minimap {
    explicit Minimap(WorldView &worldView_) : worldView(worldView_) {}

    void renderMinimap(Renderer &renderer,
            const FPoint &playerPos,
            const std::vector<FPoint> &hitPositions) const {

        constexpr float scale = 5.0f;
        const float scaledCellSize = worldView.getCellSize() / scale;
        float startPosX = 1000 - worldView.getWidth() * scaledCellSize;
        float startPosY = 0; // worldView.getHeight() * scaledCellSize;
        for (int y = 0; y < worldView.getHeight(); ++y) {
            for (int x = 0; x < worldView.getWidth(); ++x) {
                worldView.isWall(IPoint{x, y}) ? renderer.setDrawColor(Color::gray())
                                               : renderer.setDrawColor(Color::lightGray());
                renderer.drawRect(
                        FPoint(startPosX + x * scaledCellSize, startPosY + y * scaledCellSize),
                        scaledCellSize,
                        scaledCellSize);
            }
        }
        renderer.setDrawColor(Color::green());
        for (auto &hitPos : hitPositions)
            renderer.drawLine((playerPos / scale) + FPoint{startPosX, startPosY},
                    hitPos * scaledCellSize + FPoint{startPosX, startPosY});
        renderer.setDrawColor(Color::red());
        renderer.fillCircle((playerPos / scale) + FPoint{startPosX, startPosY}, 5.0f);
        renderer.setDrawColor(Color::black());
    }

  private:
    WorldView &worldView;
};

struct Panel {
    FRect rect;
    int width, height, mx, my;
    FRect drawArea() const {
        return FRect{FPoint{rect.start.x + mx / 2, rect.start.y + my / 2},
                FPoint{rect.size.x - 2 * mx, rect.size.y - 2 * my}};
    }
};
struct InventoryPanel : Panel {
    
}

struct LeftPanel {
    InventoryPanel inventoryPanel;
    MapPanel mapPanel;
};
struct UI {
    Minimap minimap;
    Panel leftPanel, middlePanel, rightPanel;
    LeftPanel leftPanel;
    MiddlePanel middlePanel;
    RightPanel rightPanel;
};

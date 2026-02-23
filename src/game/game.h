#pragma once
#include "engine/contracts.h"
#include "game/map.h"
#include "game/player.h"
#include "game/ui.h"

struct Frame {
    explicit Frame(Player &player_,
            UI &ui_,
            WorldView &worldView_,
            const std::vector<Sprite> &sprites_,
            Renderer &renderer_,
            Input &input_,
            Timer &timer_,
            const int fps_) :
        player(player_),
        ui(ui_),
        worldView(worldView_),
        sprites(sprites_),
        renderer(renderer_),
        timer(timer_),
        input(input_),
        lastTime(0),
        fps(fps_) {}

    void update() {
        renderer.clear();
        player.updatePos(input, worldView, calculateDeltaTime(timer));
        const std::vector<FPoint> hitPositions =
                player.camera.renderPov(renderer, player.dir, player.pos, worldView, sprites);
        ui.minimap.renderMinimap(renderer, player.pos, hitPositions);

        renderer.present();
        // printStackUsage(); printMemoryUsage();
    }

    void updatePovWindowSize(const int width, const float aspectRatio) const {
        player.camera.updatePovWindowSize(width, aspectRatio);
        player.camera.resizeColumnBuffer();
    }

    Input &getInput() const { return input; }

  private:
    Player &player;
    UI &ui;
    WorldView &worldView;
    std::vector<Sprite> sprites;
    Renderer &renderer;
    Timer &timer;
    Input &input;
    double lastTime;
    int fps;

    float calculateDeltaTime(const Timer &timer) {
        double now;
        float dt;
        do {
            now = timer.now();
            dt = now - lastTime;
        } while (dt < 1.0f / fps);
        lastTime = now;
        return dt;
    }
};

struct Game {
    explicit Game(Window &window_, Frame &frame_) : window(window_), frame(frame_) {}

    void start(const float povWindowSizeFactor, const float aspectRatio) const {
        frame.updatePovWindowSize(window.getWidth() * povWindowSizeFactor, aspectRatio);
        while (window.isOpen()) {
            if (window.isResized()) {
                frame.updatePovWindowSize(window.getWidth() * povWindowSizeFactor, aspectRatio);
                window.resetResizeFlag();
            }
            window.pollEvents(frame.getInput());
            frame.update();
        }
    }

  private:
    Window &window;
    Frame &frame;
};

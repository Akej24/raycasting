#include <iostream>
#include <string>
#include "adapters/sdl/sdl_input.h"
#include "adapters/sdl/sdl_renderer.h"
#include "adapters/sdl/sdl_timer.h"
#include "adapters/sdl/sdl_window.h"
#include "adapters/stb/stb_texture.h"
#include "game/config.h"
#include "game/game.h"

static int s_AllocationCount = 0;

void *operator new(const size_t size) {
    std::cout << "Allocated " << size << " bytes\n";
    s_AllocationCount++;
    return malloc(size);
}

int main() {
    SdlWindow window{
            Config::Window::windowName, Config::Window::windowWidth, Config::Window::windowHeight};
    SdlRenderer renderer{window.getRendererHandle()};
    SdlInput input;
    SdlTimer timer;
    StbAtlasManager texturesManager{Config::texturesDir, Config::atlasFilePath};

    const IPoint cameraSize{window.getWidth(),
            static_cast<int>(window.getWidth() / Config::Camera::cameraAspectRatio)};
    const IRect cameraRect{Config::Camera::cameraMargin, cameraSize};

    Camera camera{cameraRect,
            texturesManager,
            Config::Camera::fov,
            Config::Camera::fog,
            Config::Camera::rays};
    Movement movement{Config::Player::playerSpeed, Config::Player::playerRotationSpeed};
    Player player{Config::Player::playerStartPos, movement, camera};
    UI ui{Minimap{Config::World}};
    Frame frame(player,
            ui,
            Config::World,
            Config::sprites,
            renderer,
            input,
            timer,
            Config::Camera::targetFps);
    Game{window, frame}.start(
            Config::Camera::cameraWindowSizeFactor, Config::Camera::cameraAspectRatio);
    return 0;
}

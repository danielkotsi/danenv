import { initLoop } from "./core/loop.js";
import { initInput } from "./systems/input.js";
import { render } from "./systems/render.js";
import { update } from "./systems/gameplay.js";
import { GameState } from "./core/state.js";

// Initialize world state
export const world = {
	player: { x: 50, y: 50, speed: 0.2 }
};

function bootstrap() {
	initInput();
	initLoop();
}

bootstrap();


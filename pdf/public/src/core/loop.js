import { update } from "../systems/gameplay.js";
import { render } from "../systems/render.js";
import { GameState } from "./state.js";

let lastTime = 0;
const FIXED_STEP = 1000 / 60; // 60 FPS

export function initLoop() {
	requestAnimationFrame(loop);
}

function loop(time) {
	const delta = time - lastTime;
	lastTime = time;

	if (GameState.mode === "PLAYING") {
		update(delta);
	}

	render();
	requestAnimationFrame(loop);
}


import { GameState } from "../core/state.js";
import { world } from "../main.js";

const keys = {};

export function initInput() {
	window.addEventListener("keydown", e => {
		keys[e.key] = true;
		console.log(e.key);

		// simple pause toggle
		if (e.key === "Escape") {
			GameState.mode = GameState.mode === "PLAYING" ? "PAUSED" : "PLAYING";
		}
	});

	window.addEventListener("keyup", e => {
		keys[e.key] = false;
	});
}

export function isKeyDown(key) {
	return !!keys[key];
}


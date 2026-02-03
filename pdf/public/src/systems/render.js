import { world } from "../main.js";
import { GameState } from "../core/state.js";

let canvas, ctx;

export function render() {
	if (!canvas) {
		canvas = document.getElementById("game");
		ctx = canvas.getContext("2d");
		canvas.width = 800;
		canvas.height = 600;
	}

	ctx.clearRect(0, 0, canvas.width, canvas.height);

	// Draw player
	const p = world.player;
	ctx.fillStyle = "blue";
	ctx.fillRect(p.x, p.y, 30, 30);

	// Overlay if paused
	if (GameState.mode === "PAUSED") {
		ctx.fillStyle = "rgba(0,0,0,0.5)";
		ctx.fillRect(0, 0, canvas.width, canvas.height);
		ctx.fillStyle = "white";
		ctx.font = "30px Arial";
		ctx.fillText("PAUSED", 350, 300);
	}
}


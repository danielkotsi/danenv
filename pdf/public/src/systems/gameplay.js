import { world } from "../main.js";
import { isKeyDown } from "./input.js";

export function update(dt) {
	const p = world.player;

	if (isKeyDown("ArrowUp")) p.y -= p.speed * dt;
	if (isKeyDown("ArrowDown")) p.y += p.speed * dt;
	if (isKeyDown("ArrowLeft")) p.x -= p.speed * dt;
	if (isKeyDown("ArrowRight")) p.x += p.speed * dt;
	if (isKeyDown(" ")) p.x += p.speed * dt, p.y += p.speed * dt;
}


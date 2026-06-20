package dotmaster

import "core:fmt"
import rl "vendor:raylib"

main::proc(){
		cfg: map[string]i32; defer delete(cfg)
		cfg["window_w"] = 800
		cfg["window_h"] = 600

		thm: map[string]rl.Color; defer delete(cfg)
		thm["background"] = rl.Color{28, 28, 28, 255}

		rl.InitWindow(cfg["window_w"], cfg["window_h"], ".master")

		for !rl.WindowShouldClose(){
			rl.BeginDrawing()
			rl.ClearBackground(thm["background"])
			rl.EndDrawing()
		}

		rl.CloseWindow()
}

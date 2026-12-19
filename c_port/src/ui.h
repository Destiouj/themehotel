#pragma once

void ui_render(float mouse_sx, float mouse_sy, int mouse_down);
void ui_on_mouse_move(float sx, float sy);
int  ui_on_mouse_down(float sx, float sy, int button); // returns 1 if consumed by UI
void ui_on_mouse_up(float sx, float sy, int button);
void ui_on_char(char ch);
void ui_on_key_down(int vk);

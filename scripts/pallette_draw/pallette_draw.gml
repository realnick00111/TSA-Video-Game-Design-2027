/// @desc Draws a sprite recolored with row `_row` of a palette sprite (gray key shades -> palette columns).
function pallette_draw(_spr, _sub, _x, _y, _row, _xs = 1, _ys = 1, _rot = 0, _col = c_white, _alpha = 1, _pallet = sp_astroid_color_pallette) {
    if (!shader_is_compiled(sh_palette)) {
        draw_sprite_ext(_spr, _sub, _x, _y, _xs, _ys, _rot, _col, _alpha);
        return;
    }
    // uvs: [0]=left [1]=top [2]=right [3]=bottom [4]=x crop offset [5]=y crop offset [6]=x ratio [7]=y ratio
    // The texture page crops transparent space, so the sprite's pixel (col,row) must be shifted by the crop offset.
    var _uv = sprite_get_uvs(_pallet, 0);
    var _cw = sprite_get_width(_pallet) * _uv[6];
    var _ch = sprite_get_height(_pallet) * _uv[7];
    var _old_filter = gpu_get_tex_filter();
    gpu_set_tex_filter(false); // linear filtering would blend gray keys and palette colors
    shader_set(sh_palette);
    texture_set_stage(shader_get_sampler_index(sh_palette, "u_pal"), sprite_get_texture(_pallet, 0));
    shader_set_uniform_f(shader_get_uniform(sh_palette, "u_palUV"), _uv[0], _uv[1], _uv[2] - _uv[0], _uv[3] - _uv[1]);
    shader_set_uniform_f(shader_get_uniform(sh_palette, "u_palCrop"), _uv[4], _uv[5], _cw, _ch);
    shader_set_uniform_f(shader_get_uniform(sh_palette, "u_row"), _row);
    draw_sprite_ext(_spr, _sub, _x, _y, _xs, _ys, _rot, _col, _alpha);
    shader_reset();
    gpu_set_tex_filter(_old_filter);
}

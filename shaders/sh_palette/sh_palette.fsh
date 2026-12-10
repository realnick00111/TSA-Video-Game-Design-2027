varying vec2 v_vTexcoord;
varying vec4 v_vColour;

uniform sampler2D u_pal;   // palette sprite texture
uniform vec4 u_palUV;      // left, top, width, height of the (cropped) palette sprite on its texture page
uniform vec4 u_palCrop;    // x offset, y offset, width, height of the cropped region, in sprite pixels
uniform float u_row;       // palette row

void main()
{
    vec4 base = texture2D(gm_BaseTexture, v_vTexcoord);
    // Key color: gray level picks the column. White = column 0 ... black = column 7
    float col = floor((1.0 - base.r) * 7.0 + 0.5);
    vec2 px = vec2(col + 0.5, u_row + 0.5);               // pixel position in the full sprite
    vec2 uv = u_palUV.xy + (px - u_palCrop.xy) / u_palCrop.zw * u_palUV.zw;
    vec4 c = texture2D(u_pal, uv);
    gl_FragColor = vec4(c.rgb, base.a * c.a) * v_vColour;
}

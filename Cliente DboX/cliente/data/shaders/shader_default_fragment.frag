uniform float u_Time;
uniform sampler2D u_Tex0;
varying vec2 v_TexCoord;

void main()
{
    vec4 col = texture2D(u_Tex0, v_TexCoord);
    float d = u_Time * 2.0;
    col.rgb += (1.0 + sin(d)) * 0.25; // Variação suave de brilho para todas as componentes de cor
    col.rgb = clamp(col.rgb, 0.0, 1.0);
    gl_FragColor = col;
}

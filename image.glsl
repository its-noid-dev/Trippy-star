
void mainImage(out vec4 c, vec2 p)
{
    vec2 uv=(p-iResolution.xy*.5)/iResolution.y;
    float t=iTime;
    float a=atan(uv.y,uv.x);
    float d=length(uv);
    float v=sin(12.*d-t*3.+sin(a*6.+t));
    vec3 col=.5+.5*cos(v*3.-t+vec3(0,2,4));
    col*=smoothstep(.8,.2,abs(fract(d*5.-t*.3)-.5));
    c=vec4(col,1.);
}

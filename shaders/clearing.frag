#version 460 core

// Moves the painted clearing on the pixel grid: pine crowns lean in the
// gusts and the lake rows slide in turn. Painted pixels are displaced, never
// blended, so the art stays crisp at every scale.

#include <flutter/runtime_effect.glsl>

precision highp float;

uniform vec2 uSize;
// Seconds, wrapped by the caller to keep the phases precise.
uniform float uTime;
// Strength of the wind, from a breeze (0) to a gust (1).
uniform float uGust;
uniform sampler2D uImage;
// Red marks the pines, green the open water.
uniform sampler2D uMask;

out vec4 fragColor;

// SkSL does not accept samplers as parameters, hence one reader for each.
vec4 painting(vec2 pixel) {
  return texture(uImage, (pixel + 0.5) / uSize);
}

vec4 moving(vec2 pixel) {
  return texture(uMask, (pixel + 0.5) / uSize);
}

void main() {
  vec2 pixel = floor(FlutterFragCoord().xy);
  vec4 kind = moving(pixel);
  vec2 from = pixel;
  if (kind.r > 0.5) {
    // A wave crosses the forest from the north-west, stronger in a gust.
    float wave = sin(uTime * 2.1 - pixel.x * 0.045 - pixel.y * 0.028);
    if (wave * (0.45 + 0.55 * uGust) > 0.5) {
      from.x -= 1.0;
    }
    if (moving(from).r < 0.5) {
      from = pixel;
    }
  } else if (kind.g > 0.5) {
    // Each row of water sways on its own beat.
    float swell = sin(uTime * 1.5 + pixel.y * 0.61) + 0.4 * sin(uTime * 0.7 - pixel.x * 0.05);
    from.x -= floor(swell * 0.75 + 0.5);
    if (moving(from).g < 0.5) {
      from = pixel;
    }
  }
  fragColor = painting(from);
}

//
// Simple passthrough vertex shader
//

// Receive the vertex position, color, and texture coordinates from the vertex data.
attribute vec3 in_Position;       // (x, y, z)
// attribute vec3 in_Normal;      // Unused because this shader does not calculate lighting.
attribute vec4 in_Colour;         // (r, g, b, a)
attribute vec2 in_TextureCoord;   // (u, v)

// Pass the vertex color and texture coordinates to the fragment shader.
varying vec2 v_vTexcoord;
varying vec4 v_vColour;

void main()
{
    // Convert the vertex position into a 4D vector for matrix transformations.
    vec4 object_space_pos = vec4(in_Position.x, in_Position.y, in_Position.z, 1.0);

    // Transform the vertex from object space into clip space using the camera and projection matrices.
    // This determines where the vertex appears on the screen.
    gl_Position = gm_Matrices[MATRIX_WORLD_VIEW_PROJECTION] * object_space_pos;

    // Pass the original vertex color and texture coordinates to the fragment shader.
    v_vColour = in_Colour;
    v_vTexcoord = in_TextureCoord;
}
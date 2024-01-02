*This is a auto-generated listing of all tooltips used within this asset* 

## God Ray Light Source

### Common
 * `Color`: The color that is used for the light. Adjust the intensity to adjust the light range.
 * `Highlight Softness`: How much the highlight is allowed to be bright beyond 100% of the chosen color. Use this to control the attenuation or falloff of the light.A value of 0.0 is the closest to be physically plausible, but might introduce firefly artefacts or light leaking through objects (at higher softness values).
 * `Beam Softness`: How strongly the rays are softened. 
 * `Blur Range`: How far the rays reach into the scene.
 * `Fade Towards Screen Edge`: If enabled, the lights will lose intensity towards the screen edge. Use this to prevent the abrupt disappearance of lights when occluding objects go off-screen.

### Custom Mask
 * `Masking Renderer`: If set, will use the renderer as the color source, as if it were a projection.Note that this will slightly decrease performance.
 * `Fill Intensity`: Controls how much fill light is used. Might need to be set to 0 when using a Masking Renderer.

### 2D specific
 * `Maximal Depth`: At what depth the light should be composited back in to the scene. This setting is only useful in 2D Mode and should be 0.0 for 3D.

### Advanced
 * `Projection Offset`: Offset of the light origin. Compared to just moving the light source, this won't affect the attenuation. Use this to simulate moving spotlights or a moving light behind a translucent material.
 * `Additional Light Pruning`: By how much, additional to the global setting, the light should be reduced in range. Very useful for masked lights, since their reach is often smaller than rendered. Increasing the pruning mostly improves performance without any visual difference.
 * `Extra Beam Samples`: How many additional samples should be used to reduce stepping artefacts for individual lights.

## Screen Space God Ray Render Feature

### Common
 * `Light Range Prune`: At what level of brightness the light is considered fully dark. Higher values will reduce the range of lights, increasing performance. A value of 0.0 however equals physically correct behaviour, at maximal GPU cost. Medium performance impact.
 * `High Quality Filtering`: Reduce the amount of shimmering and flickering by applying a bicubic filtering when downsampling. These issues may be introduced by features that are too small, especially at edges or when using a custom mask.
 * `High Color Precision`: Will use 16-bits per pixel (instead of 8-bit) for uniform colored lights, to reduce banding artifacts in certain lighting conditions. Doesn't affect lights with customs masks, as they will always use more than 10-bits per channel (R11G11B10). Low GPU Performance impact.
 * `Resolution Scale`: How detailed/sharp light rays are rendered. The higher, the sharper, but also more demanding the light rays will be. High GPU performance impact.
 * `Compose Lights In Scaled Res`: Will compose all lights in a lower scaled render target before composing to the camera. Can increase performance, especially if many lights are drawn on top of each other and the resolution scale is low. If only a few lights are visible however, this might be counter productive.Doesn't work with 2D Mode. (Because that requires the camera depth-buffer, but downscaled.) 

### 2D
 * `Enable 2 D Mode`: Will use Z-Testing when drawing lights into the scene. For more control over compositing, this should be enabled for 2D, but disabled for 3D, since it will cause visual artefacts. 
 * `Depth Pre Pass Enabled`: Enables a render pass that draws all objects in the scene with their depth only. (As a side-effect, in 2D this will improve performance on many platforms, because the GPU can skip occluded pixels.)Since this asset uses the depth buffer to calculate shadows, you should only disable this feature if you are in 3D or populating the depth buffer otherwise.
 * `Depth Pre Pass Layer Mask`: Which objects are considered for the depth buffer. Objects not drawn into this buffer will not cast shadows.

### In-depth settings
 * `Blurring Passes`: How often the blurring process is repeated. Higher values will lead to more smearing, but also use fewer beam and diffusion samples, allowing for better performance. Medium GPU performance impact.
 * `Softness Iterations`: How many additional iterations the blurring uses for diffusion/penumbra. Higher values will make the light rays softer (if the penumbra setting is used), but more demanding. Note that the amount of samples per pass is SoftnessIterations * BeamSamples. High GPU performance impact.
 * `Beam Samples`: How many samples the blurring uses. Higher values lead to smoother gradients along the light rays, but are more demanding. Medium GPU performance impact.
 * `Render Pass Event`: At which stage in the rendering process the light rays are composited into the screen.

### In-Depth Resources
 * `Volumetric Material`: The material that contains the passes that are used for the computation of each light.
 * `Depth Shader Material`: The material that is used for the (2D) depth pre-pass.

## Screen Space God Rays Volume Control
 * `Tint`: A color that is multiplied with all light sources. Can be used for globally dimming or tinting lights for atmosphere purpose.
 * `Extra Highlight Softness`: Additional global highlight softness.
 * `Extra Beam Softness`: Additional extra beam softness. Note that this is not distance dependent, as in contrast to the per-object setting.
 * `Extra Blur Range`: Additional global blur range factor.

## Directional Light To Position
 * `Reference Light`: (Required) The light to reference from.
 * `Distance`: How far the light should be placed from the origin of the scene. This should be a reasonably high value, but not higher than the main camera's far clipping plane.

## Mesh Renderer 2 D Workaround
 * `Source Mesh Filter`: (Required) The source mesh filter to clone from.
 * `Source Mesh Renderer`: (Required) The source mesh renderer to clone from.
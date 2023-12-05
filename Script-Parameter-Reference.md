*This is a auto-generated listing of all tooltips used within this asset* 

## Light Source

### Common
 * `Color`: The color that is used for the light. Adjust the intensity to adjust the light range.
 * `Highlight Softness`: How much the highlight is allowed to be bright beyond 100% of the chosen Color. Use this to control the attenuation or falloff of the light. A value of 0.0 is the closest to be physically plausibly, but might introduce light leaking trough objects (with higher softness values) or unwanted firefly artefacts.
 * `Beam Softness`: How strongly the rays get softer, the further away they are from the light source. This is similar to shadow mapping terms like penumbra or percentage-closer.

### 2D specific
 * `Maximal Depth`: At what depth the light should be composited back in to the scene. This setting is only useful in 2D Mode and should be 0.0 for 3D.

### Masking
 * `Masking Renderer`: If set, will use the renderer as the color source, as if it was an projection.Note that this will have a slightly worse performance.
 * `Fill Intensity`: Controls how much fill light is used. Might need to be set to 0 when using a Masking Renderer

### Advanced
 * `Projection Offset`: Offset of the light origin. Compared to just moving the light source, this won't affect the attenuation. Use this to simulate moving spotlights or a moving light behind a translucent material.
 * `Range`: How far the rays reach into the scene.
 * `Additional Light Range Cutoff`: How much, additional to the global setting, the light should be reduced in range. Very usefully for masked lights.

## Screen Space God Ray Render Feature

### Common
 * `Enable 2 D Mode`: Will use Z-Testing when drawing the final lights into the scene. For more control over compositing, this should be enabled for 2D scenarios, but disabled for 3D, since it will cause visual artefacts. 
 * `Fade Towards Screen Edge`: If enabled, any lights will loose intensity towards the screen edge. Use this to prevent abrupt ending of shadows when occluding objects go off-screen. Minimal GPU Performance Impact.

### Visuals and Performance
 * `Resolution Scale`: How detailed/sharp light rays are rendered. The higher, the sharper, but more demanding the light rays will be. <i>High GPU performance impact.</i>
 * `Reduce Banding`: Will use 16-Bits per channel for uniform colored lights, to reduce banding artifacts in certain lightening conditions. <i>Low GPU Performance impact.</i>
 * `Reduce Flickering`: Massively reduce the amount of shimmering and flickering, introduced by features that are too small, especially at edges or when using a custom mask.
 * `Light Range Cutoff`: At what level of brightness the light is considered full-dark. Higher values will reduce the range of lights, increasing performance. A value of 0.0 however equals physically correct behaviour, at maximal GPU cost. <i>Medium performance impact.</i>

### 2D Depth Pre-Pass
 * `Enabled`: Enables a render pass that draws all objects in the scene with their depth only. (As a side-effect, in 2D this will improve performance on many platforms, because the GPU can skip occluded pixels.)Since this asset uses the depth buffer to calculate shadows, you should only disable this feature if you are in 3D or populating the depth buffer otherwise.
 * `Depth Layer Mask`: What objects are considered for the depth buffer. Objects not drawn into this buffer will not cast shadows.

### In-depth settings
 * `Blurring Passes`: How often the blurring process is repeated. Higher values will lead to more smearing, but allow for fewer beam and diffusion samples to be used, allowing for better performance. <i>Medium GPU performance impact.</i>
 * `Softness Iterations`: How many additional iterations the blurring uses for diffusion/penumbra. Higher values will make the light rays softer (if the penumbra setting is uses), but more demanding. Note that the amount of samples per pass is SoftnessIterations * BeamSamples. <i>High GPU performance impact.</i>
 * `Beam Samples`: How many samples the blurring uses. Higher values lead to smoother gradients along the light rays, but are more demanding. <i>Medium GPU performance impact.</i>
 * `Render Pass Event`: On which stage in the rendering the light rays are composited into the screen.
 * `Statistics`: Insights into the current usage of the asset.

### In-Depth Resources
 * `Volumetric Material`: The material that contains the passes that are used for the computation of each light.
 * `Depth Shader Material`: The material that is used for the (2D) depth pre-pass.

## Clone Mesh And Material
 * `Source Mesh Filter`: (Required) The source mesh filter to clone from.
 * `Source Mesh Renderer`: (Required) The source mesh renderer to clone from.


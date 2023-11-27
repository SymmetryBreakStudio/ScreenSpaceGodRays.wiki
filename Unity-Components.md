# God Ray Light Source
`Symmetry Break/Scren Space God Rays/Light Source`

![grafik](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/d6e54dae-1b7f-4b12-bc99-81f1123e414a)

Create an volumetric light source.

Parameters:
* `Color`: The color of the light. The brightness also affects the attenuation.
* `HighlightSoftness`: How much the highlight is allowed to be bright beyond 100% of the chosen Color. Use this to control the attenuation or falloff of the light. A value of 0.0 is the closest to be physically plausibly, but might introduce light leaking (with higher softness values) or unwanted firefly artefacts.
* `BeamSoftness`: How strongly the rays get softer, the further away they are from the light source. This is similar to shadow mapping terms like penumbra or percentage-closer.
* `MaximalDepth`: At what depth the light should be composited back in to the scene. This setting only usefully in 2D and should be 0.0 for 3D.
* `MaskingRenderer`: If set, will use the renderer as the color source, as if it was an projection. Note that this will have a slightly worse performance.
* `FillIntensity`:Controls how much fill light is used. Might need to be set to 0 when using a Masking Renderer
* `ProjectionOffset`: Offset of the light origin. Use this to simulate moving spotlights or a moving light behind a translucent material.
* `Range`: How far the rays reach into the scene.
* `Screen Area Reduction Bias`: How aggresive the minimalization of the light area should be. Especially with the use of masking renderer, this values might be increased drastically. Note that there is also a global setting of this, found in the VolumetricLightRenderFeature.cs.
# God Ray Render Feature
![grafik](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/d1918829-41dd-4fea-8511-ca5753a1b388)



* `ResolutionScale`: How detailed/sharp light rays are rendered. The higher, the sharper, but more demanding the light rays will be. High GPU performance impact.
* `ReduceBanding`: Will use 16-Bits per channel for uniform colored lights, to reduce banding artifacts in certain lightening conditions. <i>Low GPU Performance impact.</i>
* `ReduceFlickering`: Additionally uses a 13-Sample Bicubic downsampling. This massivly reduces the amount of flickering, especially at edges or when using a custom mask. 
* `ScreenAreaSizeReduction`: How much the asset tries to shrink the area of the light to reduce fillrate. The resulting size is based on this value, the lights intensity and highlight suppression. 0.0 equals physically correct behaviour, at maximal GPU cost. Medium performance impact.
* `FadeTowardsScreenEdge`: If enabled, any lights will loose intensity towards the screen edge. Use this to prevent abrupt ending of shadows when occluding objects go off-screen.
* `Enabled`: Enables a render pass that draws all objects in the scene with their depth only. (As a side-effect, in 2D this will improve performance on many platforms, because the GPU can skip occluded pixels.)\n\nSince this asset uses the depth buffer to calculate shadows, you should only disable this feature if you are in 3D or populating the depth buffer otherwise.
* `DepthLayerMask`: What objects are considered for the depth buffer. Objects not drawn into this buffer will not cast shadows.
* `BlurringPasses`: How often the blurring process is repeated. Higher values will lead to more smearing, but allow for fewer beam and diffusion samples to be used, allowing for better performance. Medium GPU performance impact.
* `SoftnessIterations`: How many additional iterations the blurring uses for diffusion/penumbra. Higher values will make the light rays softer (if the penumbra setting is uses), but more demanding. Note that the amount of samples per pass is SoftnessIterations * BeamSamples. High GPU performance impact.
* `BeamSamples`: How many samples the blurring uses. Higher values lead to smoother gradients along the light rays, but are more demanding. Medium GPU performance impact.
* `RenderPassEvent`: On which stage in the rendering the light rays are composited into the screen.
* `Statistics`: Insights into the current usage of the asset.
* `VolumetricMaterial`: The material that contains the passes that are used for the computation of each light.
* `DepthShaderMaterial`: The material that is used for the (2D) depth pre-pass.


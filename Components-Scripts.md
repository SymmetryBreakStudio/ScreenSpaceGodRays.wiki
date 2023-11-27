# VolumetricLightSource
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
# VolumetricLightRenderFeature


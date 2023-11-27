# VolumetricLightSource
`Symmetry Break/Scren Space God Rays/Light Source`

![grafik](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/d6e54dae-1b7f-4b12-bc99-81f1123e414a)

Create an volumetric light source.
Parameters:
* `Color`: The color of the light. The brightness also affects the attenuation.
* `HighlightSoftness`: How much the highlight is allowed to be bright beyond 100% of the chosen Color. Use this to control the attenuation or falloff of the light. A value of 0.0 is the closest to be physically plausibly, but might introduce light leaking (with higher softness values) or unwanted firefly artefacts.
* `BeamSoftness`: How strongly the rays get softer, the further away they are from the light source. This is similar to shadow mapping terms like penumbra or percentage-closer.
* `MaximalDepth`: At what depth the light should be composited back in to the scene. This setting only usefully in 2D and should be 0.0 for 3D.
* ``:
* ``:
* ``:
* ``:
# VolumetricLightRenderFeature


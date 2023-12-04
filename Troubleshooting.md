# Firefly artefacts
Increase the ``Highlight Softness`` inside the ``Light Source`` component. Especially values close to 0.0 may cause this issues. This will make the light appear broader and more dimmed.

# Steping artefacts
![grafik](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/9a4f908f-01b2-4564-b2e7-88f52490cfbe)

* Increase the amount of beam samples or iterations inside the Volumetric Light Rendering Feature. 
* Reduce the ``Range`` on the indivuall Light Source.

# Flickering beams
![ssgr_flickering_light](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/dd443da5-7102-497a-a2ff-07427cb7fcf4)

* Enable ``Reduce Flickering`` inside the Rendering Feature.
* Increase the ``Resolution Scale`` inside the Rendering Feature. 

Note that if you use 2D Sprites, they likely have no Mip-Mapping enabled which can cause severe flickering. Either enabled it inside the sprites import settings or add the sprite to an [Unity Sprite Atlas](https://docs.unity3d.com/Manual/class-SpriteAtlas.html) (which we genreally recommended), with Mip-Mapping enabled.

## Performance Issues
> The performance in this asset is generally dependent on the amount of pixels the GPU has to calculate. That includes the intenal resolution, the amount of iterations and samples as well as the rendered area of an light on the screen.

First, make sure that the performance issues is actually caused by this asset. You can do so by using the [Unity profiler](https://docs.unity3d.com/Manual/Profiler.html). 
1. Increase the ``Screen Area Reducion Bias`` for individual light sources, until they appear visibily cut-off. The higher the value, the smaller the area of the light is on screen Especially for light sources with masking, this values can be set to higher values.
2. Reduce the ``Resolution Scale`` inside the Volumetric Light Rendering Feature.
3. Reduce the amount of ``Blurring Passes`` and/or samples inside the Rendering Feature.

# No shadows on transparent objects
* Make sure that the ``2D Depth Pre-Pass`` is enabled and is targeting the correct layers. 
* Make sure ``Depth Priming Mode`` in the ``Universal Render Data`` is set to ``Disabled``.

If this doesn't resolve the issue, read below.
## For Custom Shaders (for example Spine)
Unfortunatly, this effect doesn't work out-of-the-box with some custom shaders. The issue is that Unity, for unknown reasons, doesn't set the ``_MainTex`` parameter during the execution of the depth pre-pass. You may need to use the ``Mirror Mesh And Material`` Component/Script to create a mirror of that particualar game object, but with your custom shader in place.

# My issue is not listed here/I need further help
Please open an issue or send us an mail at support@symmetrybreak.com.

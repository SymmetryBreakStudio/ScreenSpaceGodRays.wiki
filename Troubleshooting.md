# Firefly Artefacts

Increase the ``Highlight Softness`` inside the ``Light Source`` component. Especially values close to 0.0 may cause these issues. This will make the light appear broader and more dimmed.

# Stepping Artefacts
![grafik](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/9a4f908f-01b2-4564-b2e7-88f52490cfbe)

* Increase the amount of beam samples or iterations inside the Volumetric Light Rendering Feature. 
* Reduce the ``Range`` on the individual Light Source.

# Flickering Beams
![ssgr_flickering_light](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/dd443da5-7102-497a-a2ff-07427cb7fcf4)

* Enable ``Reduce Flickering`` inside the Rendering Feature.
* Increase the ``Resolution Scale`` inside the Rendering Feature. 
* Increase the ``Beam Softness`` on the God Ray Light Source. 

Note that if you use 2D Sprites, they likely have no Mip-Mapping enabled which can cause severe flickering. Either enable it inside the sprite's import settings, or add the sprite to an [Unity Sprite Atlas](https://docs.unity3d.com/Manual/class-SpriteAtlas.html) (which we generally recommended), with Mip-Mapping enabled.

# Performance Issues
> The performance of this asset is generally dependent on the amount of pixels the GPU has to calculate. That includes the intenal resolution, the amount of iterations and samples, as well as the rendered area of a light on the screen.

First, make sure that the performance issues are actually caused by this asset. You can do so by using the [Unity Profiler](https://docs.unity3d.com/Manual/Profiler.html). 

If you've determined this asset to be the source of performance issues, follow these steps:
1. Increase the ``Additional Light Pruning`` for individual light sources, until they appear visibly cut off. The higher the value, the smaller the area of the light is on screen. Especially for light sources with masking, this value can be set to a higher amount.
2. Reduce the ``Resolution Scale`` inside the Volumetric Light Rendering Feature.
3. Reduce the amount of ``Blurring Passes`` and/or samples inside the Rendering Feature.

# Light shines trough objects
![grafik](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/73e198f9-c1f7-4e61-b615-509e81299b26)
> SSGR relies on the depth buffer. Issues therefore are releated to the depth buffer not representing the scene accuratly or missing entirely due to misconfiguration or bugs.

## For opaque objects
* With Unity 2021.3 LTS (and its version of the URP), there seems to be a bug that the depth buffer is not passed to the internal rendering pass of SSGR. As a workaround, set the ``Depth-Priming-Mode`` to ``Auto`` or ``Forced``.
* If the issues persist, please create an issue or get in contact with us otherwise.

## For transparent objects
* Make sure that the ``2D Depth Pre-Pass`` is enabled and is targeting the correct layers. 
* Make sure that ``Depth Priming Mode`` in the ``Universal Render Data`` is set to ``Disabled``.
* Currently, there is a bug that some shaders (like ``Universal Render Pipeline/Unlit``) will not be "picked up" by our depth-pre-pass. In that case, you have workaround the issue by creating a copy of the material that has ``Surface Type`` set to ``Opaque``. This is done in the ``Example3D`` scene on the ``Clouds``. A more advanced soloution can be found below.

## No Shadows With Custom Shaders Or Mesh Renderers (for example Spine)
Unfortunatly, this effect doesn't work out-of-the-box with some custom shaders. The issue is that Unity, for unknown reasons, doesn't set the ``_MainTex`` parameter during the execution of the depth pre-pass. You may need to use the ``Mirror Mesh And Material`` Component/Script to create a mirror of that particualar game object, but with your custom shader in place that writes to the depth buffer.

# My Issue Is Not Listed Here/I Need Further Help
Please [open an issue](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/issues) or send us an email at support@symmetrybreak.com.

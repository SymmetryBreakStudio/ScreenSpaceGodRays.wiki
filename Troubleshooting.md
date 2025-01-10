# Light Shines Through Objects
![grafik](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/f904b823-42d6-433a-aae9-cb137f734a25)
> SSGR relies on the depth buffer. This issue is therefore caused by the depth buffer not representing the scene accurately or missing entirely due to misconfiguration or bugs.

## For Opaque Objects
* With Unity 2021.3 LTS (and its version of the URP), there seems to be a bug that the depth buffer is not passed to the internal rendering pass of SSGR. As a workaround, set the ``Depth-Priming-Mode`` to ``Forced``.
* If the issues persist, please create a GitHub issue or get in contact with us otherwise.

## For Transparent Objects
### For 2D Mode only
* Make sure that the ``2D Depth Pre-Pass`` is enabled and is targeting the correct layers. 
* Make sure that ``Depth Priming Mode`` in the ``Universal Render Data`` is set to ``Disabled``.
* For Spine: you may need to use the ``Mesh And Material Cloner`` script to mirror the skeleton mesh to a different game object, but with a material in place that is opaque.

### For both 2D and 3D mode
* Objects in 3D that are transparent do not write to the depth-buffer, therefore are not "visible" to the SSGR. If you're using transparent objects, you have to work around by creating a copy of the material that has ``Surface Type`` set to ``Opaque``. This is done in the ``Example3D`` scene on the ``Clouds``. 

### Notes On Custom Shaders & Unity Shader Graph

SSGR is fine with any type of shader, as long as it writes into the depth buffer. 

This is not the case if you are using Shader Graph together with the ``Sprite Lit``, ``Sprite Unlit`` and ``Sprite Custom Lit`` template. Unfortunately, Shader Graph does not expose the appropriate flag (``ZWrite On``). **Therefore, we do not recommend using Shader Graph.** 

If you are still able to switch, we recommend something like [Amplify Shader Editor](https://assetstore.unity.com/packages/tools/visual-scripting/amplify-shader-editor-68570) or any other editor which gives you control over the ``ZWrite`` flag. 

If your shaders are already generated, you still have the ability to change the ZWrite flag, at the cost of huge iteration overhead:
1. Locate and select the shader graph you want fix.
2. In the Inspector, click "View Generated Shader". A new window with your default IDE will open. 
3. Copy all code and paste it into a new file.
4. Alter the internal name of the shader slighty (the very first line ``Shader "Shader Graph/My Shader"`` to something like ``Shader "Shader Graph/My Shader ZWrite fix"``) to avoid name conflicts.
5. Replace all instances of ``ZWrite Off`` with``ZWrite On``
6. Replace all materials that use the old shader with the new one.


# Stepping Artifacts
![grafik](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/9a4f908f-01b2-4564-b2e7-88f52490cfbe)

* Increase ``Beam Samples`` or ``Softness Iterations`` inside the Volumetric Light Rendering Feature. 
* Reduce ``Blur Range`` on the individual Light Source.

# Flickering Beams
![ssgr_flickering_light](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/assets/18037091/dd443da5-7102-497a-a2ff-07427cb7fcf4)

* Enable ``Reduce Flickering`` inside the Rendering Feature.
* Increase ``Resolution Scale`` inside the Rendering Feature. 
* Increase ``Beam Softness`` on the God Ray Light Source. 

Note that if you use 2D Sprites, they likely have no Mip-Mapping enabled which can cause severe flickering. Either enable it inside the sprite's import settings, or add the sprite to a [Unity Sprite Atlas](https://docs.unity3d.com/Manual/class-SpriteAtlas.html) (which we generally recommended), with Mip-Mapping enabled.

# Performance Issues
> The performance of this asset is generally dependent on the amount of pixels the GPU has to calculate. That includes the internal resolution, the amount of iterations and samples, as well as the rendered area of a light on the screen.

First, make sure that the performance issues are actually caused by this asset. You can do so by using the [Unity Profiler](https://docs.unity3d.com/Manual/Profiler.html). 

If you've determined this asset to be the source of performance issues, try these steps:
* Increase the ``Additional Light Pruning`` for individual light sources, until they appear visibly cut off. The higher the value, the smaller the area of the light is on screen. Especially for light sources with masking, this value can be set to a higher amount.
* Increase ``Light Range Pruning`` inside the Screen Space God Rays Rendering Feature.
* Reduce the ``Resolution Scale`` inside the Screen Space God Rays Rendering Feature.
* Reduce the amount of ``Blurring Passes`` and/or samples inside the Rendering Feature.

# My Issue Is Not Listed Here / I Need Further Help
Please [open an issue](https://github.com/SymmetryBreakStudio/ScreenSpaceGodRays/issues) or send us an email at support@symmetrybreak.com.

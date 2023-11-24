### My light source has firefly artefacts
Increase the ``Highlight Softness`` inside the ``Light Source`` component. This will reduce 

### My lightrays have steping artefacts
Increase the amount of beam samples or iterations inside the volumetric light feature, found in your URP renderer asset.

### My game runs slower, what can I do to improve performance?
> The performance in this asset is generally dependent on the amount of pixels the GPU has to calculate. That includes the intenal resolution, the amount of iterations and samples as well as the rendered area of an light on the screen.

First, make sure that the performance issues is actually caused by this asset. You can do so by using the [Unity profiler](https://docs.unity3d.com/Manual/Profiler.html). 
1. Increase the ``Screen Area Reducion Bias`` for individual light sources, until they appear visibily cut-off. The higher the value, the smaller the area of the light is on screen Especially for light sources with masking, this values can be set to higher values.
2. Reduce the ``Resolution Scale`` inside the Volumetric Light Rendering Feature.
3. Reduce the amount of ``Blurring Passes`` and/or samples inside the Rendering Feature.


## How do I mask 

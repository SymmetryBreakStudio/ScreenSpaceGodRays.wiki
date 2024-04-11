[You may also check out the video version.](https://youtu.be/aUN30Z-rPsA)
# Installing 
1. Install the package from the Unity Package Manager.
2. Add "Screen Space God Rays" to your renderer data feature, by clicking the ``Add Renderer Feature`` at the bottom of the Renderer Data Asset.
> To locate the Renderer Data asset:
> 1. Open the Project Settings Window (Edit -> Project Settings).
> 2. Click on Graphics and double-click on the ``Scriptable Renderer Pipeline Settings`` so that the Unity Inspector focuses the asset.
> 3. Inside the Scriptable Renderer Asset, double-click on the first item in the ``Renderer List``.
### For 2D-only:
3. Make sure you are using the URP 2D Renderer. 
4. Click "Setup for 2D".

Done!

# Placing a Light
Add the "Light Source" component (Symmetry Break/Screen Space God Rays/Light Source) to a game object. 
* Adjust the HDR Intensity of ``Color`` to control the light range.
  * If too bright, you may also adjust the ``Highlight Softness``. Note that values above 1.0 might require you to reduce the light intensity.
* You may also add additional softness to the beams with the ``Beam Softness`` field.

## Using a Custom Renderer as a Source
1. Drag a sprite or mesh renderer into the ``MaskingRenderer`` field.
2. Reduce the ``Fill Intensity`` to 0.0.
3. Adjust placement and other parameters to your liking.
# Installing 
1. Install the package from the Unity Package Manager.
2. Add "Screen Space God Ray" to your renderer data feature, by clicking the ``Add Renderer Feature`` below.
> To locate the Renderer Data asset:
> 1. Open the Project Settings Tab (Edit -> Project Settings)
> 2. Click on Graphics and double click on the ``Scriptable Renderer Pipeline Settings`` so that the Unity inspector focuses the asset.
> 3. Inside the Scriptable Renderer Asset, double click on the first item in the ``Renderer List``.
3. Unless your are using the 2D mode, you are ready to go!

## 2D Only
Additionaly, ensure that the following checkboxes are set:
1. ``(Common) Enable 2D Mode``
1. ``(Common) Fade Towards Screen Edge``
1. ``(Depth Pre-Pass) Enable``

You're now ready to go!


# Placing a light
To create a light source, simply add the "Light Source" component (Symmetry Break/Screen Space God Rays/Light Source) on a game object. 
* Adjust the HDR Intensity of ``Color`` to control the range.
  * If too birght, you may also adjust the ``Highlight Softness``. Note that values above 1.0 might requiere you to reduce the light intensity.
* You may also add additional softness to the beams with the ``Beam Softness`` field.
## Using a custom rendere as a source
1. Drag a sprite or mesh renderer into the ``MaskingRenderer`` field.
2. Reduce the ``Fill Intensity`` to 0.0.
3. Adjust placement and other paramters to further liking.
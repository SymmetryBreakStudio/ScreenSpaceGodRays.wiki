> You may also look at the example project at /Examples.

1. Install the package from the Unity Package Manager.
2. Add the "Volumetric light Rendering feature" to your renderer data feature.
> To locate the Renderer Data asset:
> 1. Open the Project Settings Tab (Edit -> Project Settings)
> 2. Click on Graphics and double click on the ``Scriptable Renderer Pipeline Settings`` so that the Unity inspector focuses the asset.
> 3. Inside the Scriptable Renderer Asset, double click on the first item in the ``Renderer List``.
3. (2D only) Check ``Enable`` under the 2D Depth-Prepass section.

To create a light source, simply add the "Light Source" component (Symmetry Break/Screen Space God Rays/Light Source) on a game object. 
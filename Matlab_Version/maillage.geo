// Geometry: irregular quadrilateral
lc = 0.02; // Characteristic length for boundary points
Point(1) = {0, 0, 0, lc};
Point(2) = {0.5, 0, 0, lc};
Point(3) = {1.5, 1, 0, lc};
Point(4) = {0, 1, 0, lc};

Line(1) = {1, 2};
Line(2) = {2, 3};
Line(3) = {3, 4};
Line(4) = {4, 1};

Line Loop(5) = {1, 2, 3, 4};
Plane Surface(6) = {5};

// Target edge length for equilateral triangles with area ~0.0002
h = Sqrt(4 * 0.01 / Sqrt(3));

// Uniform mesh size field
Field[1] = MathEval;
Field[1].F = h;
Background Field = 1;

// Mesh options
Mesh.CharacteristicLengthFromPoints = 1; // Allow boundary influence
Mesh.CharacteristicLengthExtendFromBoundary = 1;
Mesh.CharacteristicLengthFactor = 1.2; // Slight relaxation near boundaries
Mesh.CharacteristicLengthFromCurvature = 0;

Mesh.Algorithm = 6; // Frontal-Delaunay (stable for triangles)
Mesh.ElementOrder = 1; // Linear triangles
Mesh.MeshSizeMin = h;
Mesh.MeshSizeMax = h;
Mesh.Smoothing = 10; // Laplacian smoothing (fixed from Mesh.Smooth)
Mesh.Optimize = 1; // Standard optimization
// Mesh.OptimizeNetgen = 0; // Disabled to avoid potential crashes
Mesh.QualityType = 2; // Radius ratio for quality check
Mesh.Format = 1; // Gmsh 2 ASCII format for MATLAB compatibility

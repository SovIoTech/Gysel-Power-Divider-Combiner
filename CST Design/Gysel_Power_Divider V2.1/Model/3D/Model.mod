'# MWS Version: Version 2020.1 - Oct 21 2019 - ACIS 29.0.1 -

'# length = mm
'# frequency = GHz
'# time = ns
'# frequency range: fmin = 0.5 fmax = 4
'# created = '[VERSION]2020.1|29.0.1|20191021[/VERSION]


'@ use template: Planar Coupler & Divider_5.cfg

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
'set the units
With Units
    .Geometry "mm"
    .Frequency "GHz"
    .Voltage "V"
    .Resistance "Ohm"
    .Inductance "H"
    .TemperatureUnit  "Kelvin"
    .Time "ns"
    .Current "A"
    .Conductance "Siemens"
    .Capacitance "F"
End With

'----------------------------------------------------------------------------

'set the frequency range
Solver.FrequencyRange "0.5", "4"

'----------------------------------------------------------------------------

Plot.DrawBox True

With Background
     .Type "Normal"
     .Epsilon "1.0"
     .Mu "1.0"
     .Rho "1.204"
     .ThermalType "Normal"
     .ThermalConductivity "0.026"
     .HeatCapacity "1.005"
     .XminSpace "0.0"
     .XmaxSpace "0.0"
     .YminSpace "0.0"
     .YmaxSpace "0.0"
     .ZminSpace "0.0"
     .ZmaxSpace "0.0"
End With

With Boundary
     .Xmin "electric"
     .Xmax "electric"
     .Ymin "electric"
     .Ymax "electric"
     .Zmin "electric"
     .Zmax "electric"
     .Xsymmetry "none"
     .Ysymmetry "none"
     .Zsymmetry "none"
End With

' optimize mesh settings for planar structures

With Mesh
     .MergeThinPECLayerFixpoints "True"
     .RatioLimit "20"
     .AutomeshRefineAtPecLines "True", "6"
     .FPBAAvoidNonRegUnite "True"
     .ConsiderSpaceForLowerMeshLimit "False"
     .AnisotropicCurvatureRefinement "True"
     .AnisotropicCurvatureRefinementFSM "True"
End With

With MeshSettings
     .SetMeshType "Hex"
     .Set "RatioLimitGeometry", "20"
     .Set "EdgeRefinementOn", "1"
     .Set "EdgeRefinementRatio", "6"
End With

With MeshSettings
     .SetMeshType "Tet"
     .Set "VolMeshGradation", "1.5"
     .Set "SrfMeshGradation", "1.5"
End With

With MeshSettings
     .SetMeshType "HexTLM"
     .Set "StepsPerWaveNear", "20"
     .Set "StepsPerBoxNear", "10"
     .Set "StepsPerWaveFar", "20"
     .Set "StepsPerBoxFar", "10"
     .Set "RatioLimitGeometry", "20"
End With

' change mesh adaption scheme to energy
' 		(planar structures tend to store high energy
'     	 locally at edges rather than globally in volume)

MeshAdaption3D.SetAdaptionStrategy "Energy"

'----------------------------------------------------------------------------

With MeshSettings
     .SetMeshType "Hex"
     .Set "Version", 1%
End With

With Mesh
     .MeshType "PBA"
End With

'set the solver type
ChangeSolverType("HF Time Domain")

'----------------------------------------------------------------------------




'@ define material: Rogers RT6035HTC (lossy)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Material
     .Reset
     .Name "Rogers RT6035HTC (lossy)"
     .Folder ""
.FrqType "all"
.Type "Normal"
.SetMaterialUnit "GHz", "mm"
.Epsilon "3.6"
.Mu "1.0"
.Kappa "0.0"
.TanD "0.0013"
.TanDFreq "10.0"
.TanDGiven "True"
.TanDModel "ConstTanD"
.KappaM "0.0"
.TanDM "0.0"
.TanDMFreq "0.0"
.TanDMGiven "False"
.TanDMModel "ConstKappa"
.DispModelEps "None"
.DispModelMu "None"
.DispersiveFittingSchemeEps "General 1st"
.DispersiveFittingSchemeMu "General 1st"
.UseGeneralDispersionEps "False"
.UseGeneralDispersionMu "False"
.Rho "0.0"
.ThermalType "Normal"
.ThermalConductivity "0.60"
.SetActiveMaterial "all"
.Colour "0.94", "0.82", "0.76"
.Wireframe "False"
.Transparency "0"
.Create
End With 


'@ define material: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Material
     .Reset
     .Name "Copper (pure)"
     .Folder ""
.FrqType "all"
.Type "Lossy metal"
.MaterialUnit "Frequency", "GHz"
.MaterialUnit "Geometry", "mm"
.MaterialUnit "Time", "s"
.MaterialUnit "Temperature", "Kelvin"
.Mu "1.0"
.Sigma "5.96e+007"
.Rho "8930.0"
.ThermalType "Normal"
.ThermalConductivity "401.0"
.SpecificHeat "390", "J/K/kg"
.MetabolicRate "0"
.BloodFlow "0"
.VoxelConvection "0"
.MechanicsType "Isotropic"
.YoungsModulus "120"
.PoissonsRatio "0.33"
.ThermalExpansionRate "17"
.ReferenceCoordSystem "Global"
.CoordSystemType "Cartesian"
.NLAnisotropy "False"
.NLAStackingFactor "1"
.NLADirectionX "1"
.NLADirectionY "0"
.NLADirectionZ "0"
.FrqType "static"
.Type "Normal"
.SetMaterialUnit "Hz", "mm"
.Epsilon "1"
.Mu "1.0"
.Kappa "5.96e+007"
.TanD "0.0"
.TanDFreq "0.0"
.TanDGiven "False"
.TanDModel "ConstTanD"
.KappaM "0"
.TanDM "0.0"
.TanDMFreq "0.0"
.TanDMGiven "False"
.TanDMModel "ConstTanD"
.DispModelEps "None"
.DispModelMu "None"
.DispersiveFittingSchemeEps "Nth Order"
.DispersiveFittingSchemeMu "Nth Order"
.UseGeneralDispersionEps "False"
.UseGeneralDispersionMu "False"
.Colour "1", "1", "0"
.Wireframe "False"
.Reflection "False"
.Allowoutline "True"
.Transparentoutline "False"
.Transparency "0"
.Create
End With 


'@ import dxf file: E:\Work\TMR\Gysel Power Divider_combiner\DXFs\Gysel PWD V2p1.dxf

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With DXF
     .Reset 
     .FileName "*Gysel PWD V2p1.dxf" 
     .AddAllShapes "False" 
     .PreserveHoles "True" 
     .CloseShapes "True" 
     .AsCurves "False" 
     .HealSelfIntersections "False" 
     .Id "1" 
     .SetSimplifyActive "True" 
     .SetSimplifyAngle "5.0" 
     .SetSimplifyRadiusTol "5.0" 
     .SetSimplifyEdgeLength "0.0" 
     .ScaleToUnit "False" 
     .ImportFileUnits "m" 
     .UseModelTolerance "False" 
     .ModelTolerance "0.0001" 
     .ConsiderPolylineStartAndEndWidth "True" 
     .Version "11.3" 
     .DiscardElevationsReadFromDXFFile "True" 
     .AddLayer "bound", "Rogers RT6035HTC (lossy)", "mt", "h", "0" 
     .AddLayer "cond", "Copper (pure)", "mt+h", "mt", "0" 
     .AddLayer "cond2", "Copper (pure)", "0", "mt", "0" 
     .AddLayer "hole", "Copper (pure)", "0", "2*mt+h", "0" 
     .Read
End With


'@ boolean subtract shapes: bound:import_1, bound:import_2

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Subtract "bound:import_1", "bound:import_2" 


'@ boolean subtract shapes: bound:import_1, bound:import_3

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Subtract "bound:import_1", "bound:import_3" 


'@ boolean subtract shapes: cond2:import_19, cond2:import_20

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Subtract "cond2:import_19", "cond2:import_20" 


'@ boolean subtract shapes: cond2:import_19, cond2:import_21

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Subtract "cond2:import_19", "cond2:import_21" 


'@ switch working plane

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Plot.DrawWorkplane "false" 


'@ boolean subtract shapes: cond:import_5, cond:import_6

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Subtract "cond:import_5", "cond:import_6" 

'@ delete shapes

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "cond:import_10" 
Solid.Delete "cond:import_11" 
Solid.Delete "cond:import_12" 
Solid.Delete "cond:import_13" 
Solid.Delete "cond:import_4" 
Solid.Delete "cond:import_7" 
Solid.Delete "hole:import_24" 
Solid.Delete "hole:import_27" 


'@ delete shapes

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "hole:import_22" 
Solid.Delete "hole:import_23" 
Solid.Delete "hole:import_25" 
Solid.Delete "hole:import_28" 
Solid.Delete "hole:import_30" 
Solid.Delete "hole:import_31" 
Solid.Delete "hole:import_32" 
Solid.Delete "hole:import_33" 
Solid.Delete "hole:import_34" 
Solid.Delete "hole:import_35" 
Solid.Delete "hole:import_36" 
Solid.Delete "hole:import_37" 
Solid.Delete "hole:import_38" 
Solid.Delete "hole:import_39" 
Solid.Delete "hole:import_40" 
Solid.Delete "hole:import_41" 


'@ boolean insert shapes: bound:import_1, hole:import_26

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_26" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_29

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_29" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_42

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_42" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_43

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_43" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_44

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_44" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_45

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_45" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_46

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_46" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_47

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_47" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_48

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_48" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_49

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_49" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_50

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_50" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_51

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_51" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_52

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_52" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_53

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_53" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_54

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_54" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_55

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_55" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_56

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_56" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_57

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_57" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_58

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_58" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_59

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_59" 
     .Version 1
End With

'@ boolean insert shapes: bound:import_1, hole:import_60

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With Solid
     .Version 10
     .Insert "bound:import_1", "hole:import_60" 
     .Version 1
End With

'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_5", "30" 


'@ define port:1

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
' Port constructed by macro Solver -> Ports -> Calculate port extension coefficient


With Port
  .Reset
  .PortNumber "1"
  .NumberOfModes "1"
  .AdjustPolarization False
  .PolarizationAngle "0.0"
  .ReferencePlaneDistance "0"
  .TextSize "50"
  .Coordinates "Picks"
  .Orientation "Positive"
  .PortOnBound "True"
  .ClipPickedPortToBound "False"
  .XrangeAdd "0", "0"
  .YrangeAdd "1.524*7.51", "1.524*7.51"
  .ZrangeAdd "1.524", "1.524*7.51"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With



'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_5", "25" 


'@ define port:2

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
' Port constructed by macro Solver -> Ports -> Calculate port extension coefficient


With Port
  .Reset
  .PortNumber "2"
  .NumberOfModes "1"
  .AdjustPolarization False
  .PolarizationAngle "0.0"
  .ReferencePlaneDistance "0"
  .TextSize "50"
  .Coordinates "Picks"
  .Orientation "Positive"
  .PortOnBound "True"
  .ClipPickedPortToBound "False"
  .XrangeAdd "1.524*7.51", "1.524*7.51"
  .YrangeAdd "0", "0"
  .ZrangeAdd "1.524", "1.524*7.51"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With



'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_5", "11" 


'@ define port:3

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
' Port constructed by macro Solver -> Ports -> Calculate port extension coefficient


With Port
  .Reset
  .PortNumber "3"
  .NumberOfModes "1"
  .AdjustPolarization False
  .PolarizationAngle "0.0"
  .ReferencePlaneDistance "0"
  .TextSize "50"
  .Coordinates "Picks"
  .Orientation "Positive"
  .PortOnBound "True"
  .ClipPickedPortToBound "False"
  .XrangeAdd "1.524*7.51", "1.524*7.51"
  .YrangeAdd "0", "0"
  .ZrangeAdd "1.524", "1.524*7.51"
  .Shield "PEC"
  .SingleEnded "False"
  .Create
End With



'@ pick center point

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickCenterpointFromId "cond:import_5", "16" 


'@ pick center point

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickCenterpointFromId "cond:import_15", "8" 


'@ define lumped element: Folder1:element1

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With LumpedElement
     .Reset 
     .SetName "element1" 
     .Folder "Folder1" 
     .SetType "RLCSerial" 
     .SetR  "100" 
     .SetL  "0" 
     .SetC  "0" 
     .SetGs "0" 
     .SetI0 "1e-14" 
     .SetT  "300" 
     .SetP1 "True", "45.82", "57.455", "1.5495" 
     .SetP2 "True", "55.82", "57.455", "1.5495" 
     .SetInvert "False" 
     .SetMonitor "True" 
     .SetRadius "0.0" 
     .Wire "" 
     .Position "end1" 
     .CircuitFileName "" 
     .CircuitId "1" 
     .UseCopyOnly "True" 
     .UseRelativePath "False" 
     .Create
End With


'@ pick center point

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickCenterpointFromId "cond:import_5", "20" 


'@ pick center point

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickCenterpointFromId "cond:import_14", "8" 


'@ define lumped element: Folder1:element2

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With LumpedElement
     .Reset 
     .SetName "element2" 
     .Folder "Folder1" 
     .SetType "RLCSerial" 
     .SetR  "100" 
     .SetL  "0" 
     .SetC  "0" 
     .SetGs "0" 
     .SetI0 "1e-14" 
     .SetT  "300" 
     .SetP1 "True", "45.82", "20.355", "1.5495" 
     .SetP2 "True", "55.82", "20.355", "1.5495" 
     .SetInvert "False" 
     .SetMonitor "True" 
     .SetRadius "0.0" 
     .Wire "" 
     .Position "end1" 
     .CircuitFileName "" 
     .CircuitId "1" 
     .UseCopyOnly "True" 
     .UseRelativePath "False" 
     .Create
End With


'@ define time domain solver parameters

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Mesh.SetCreator "High Frequency" 

With Solver 
     .Method "Hexahedral"
     .CalculationType "TD-S"
     .StimulationPort "All"
     .StimulationMode "All"
     .SteadyStateLimit "-40"
     .MeshAdaption "False"
     .AutoNormImpedance "False"
     .NormingImpedance "50"
     .CalculateModesOnly "False"
     .SParaSymmetry "False"
     .StoreTDResultsInCache  "False"
     .FullDeembedding "False"
     .SuperimposePLWExcitation "False"
     .UseSensitivityAnalysis "False"
End With


'@ set PBA version

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Discretizer.PBAVersion "2019102120"


'# MWS Version: Version 2020.1 - Oct 21 2019 - ACIS 29.0.1 -

'# length = mm
'# frequency = GHz
'# time = ns
'# frequency range: fmin = 0.5 fmax = 4
'# created = '[VERSION]2020.1|29.0.1|20191021[/VERSION]


'@ use template: Planar Coupler & Divider_4.cfg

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




'@ import dxf file: E:\Work\TMR\Gysel Power Divider_combiner\DXFs\Gysel PWD V2.dxf

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With DXF
     .Reset 
     .FileName "*Gysel PWD V2.dxf" 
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
     .AddLayer "bound", "bound", "mt", "h", "0" 
     .AddLayer "cond", "cond", "mt+h", "mt", "0" 
     .AddLayer "cond2", "cond2", "0", "mt", "0" 
     .AddLayer "hole", "hole", "0", "2*mt+h", "0" 
     .Read
End With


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


'@ change material: bound:import_1 to: Rogers RT6035HTC (lossy)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "bound:import_1", "Rogers RT6035HTC (lossy)" 


'@ change material: bound:import_2 to: Rogers RT6035HTC (lossy)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "bound:import_2", "Rogers RT6035HTC (lossy)" 


'@ change material: bound:import_3 to: Rogers RT6035HTC (lossy)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "bound:import_3", "Rogers RT6035HTC (lossy)" 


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


'@ change material: cond2:import_19 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond2:import_19", "Copper (pure)" 


'@ change material: cond2:import_20 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond2:import_20", "Copper (pure)" 


'@ change material: cond2:import_21 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond2:import_21", "Copper (pure)" 


'@ change material: cond:import_10 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_10", "Copper (pure)" 


'@ change material: cond:import_11 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_11", "Copper (pure)" 


'@ change material: cond:import_12 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_12", "Copper (pure)" 


'@ change material: cond:import_13 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_13", "Copper (pure)" 


'@ change material: cond:import_14 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_14", "Copper (pure)" 


'@ change material: cond:import_15 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_15", "Copper (pure)" 


'@ change material: cond:import_16 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_16", "Copper (pure)" 


'@ change material: cond:import_17 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_17", "Copper (pure)" 


'@ change material: cond:import_18 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_18", "Copper (pure)" 


'@ change material: cond:import_4 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_4", "Copper (pure)" 


'@ change material: cond:import_5 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_5", "Copper (pure)" 


'@ change material: cond:import_6 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_6", "Copper (pure)" 


'@ change material: cond:import_7 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_7", "Copper (pure)" 


'@ change material: cond:import_8 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_8", "Copper (pure)" 


'@ change material: cond:import_9 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "cond:import_9", "Copper (pure)" 


'@ change material: hole:import_22 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_22", "Copper (pure)" 


'@ change material: hole:import_23 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_23", "Copper (pure)" 


'@ change material: hole:import_24 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_24", "Copper (pure)" 


'@ change material: hole:import_25 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_25", "Copper (pure)" 


'@ change material: hole:import_26 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_26", "Copper (pure)" 


'@ change material: hole:import_27 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_27", "Copper (pure)" 


'@ change material: hole:import_28 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_28", "Copper (pure)" 


'@ change material: hole:import_29 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_29", "Copper (pure)" 


'@ change material: hole:import_30 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_30", "Copper (pure)" 


'@ change material: hole:import_31 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_31", "Copper (pure)" 


'@ change material: hole:import_32 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_32", "Copper (pure)" 


'@ change material: hole:import_33 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_33", "Copper (pure)" 


'@ change material: hole:import_34 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_34", "Copper (pure)" 


'@ change material: hole:import_35 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_35", "Copper (pure)" 


'@ change material: hole:import_36 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_36", "Copper (pure)" 


'@ change material: hole:import_37 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_37", "Copper (pure)" 


'@ change material: hole:import_38 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_38", "Copper (pure)" 


'@ change material: hole:import_39 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_39", "Copper (pure)" 


'@ change material: hole:import_40 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_40", "Copper (pure)" 


'@ change material: hole:import_41 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_41", "Copper (pure)" 


'@ change material: hole:import_42 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_42", "Copper (pure)" 


'@ change material: hole:import_43 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_43", "Copper (pure)" 


'@ change material: hole:import_44 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_44", "Copper (pure)" 


'@ change material: hole:import_45 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_45", "Copper (pure)" 


'@ change material: hole:import_46 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_46", "Copper (pure)" 


'@ change material: hole:import_47 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_47", "Copper (pure)" 


'@ change material: hole:import_48 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_48", "Copper (pure)" 


'@ change material: hole:import_49 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_49", "Copper (pure)" 


'@ change material: hole:import_50 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_50", "Copper (pure)" 


'@ change material: hole:import_51 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_51", "Copper (pure)" 


'@ change material: hole:import_52 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_52", "Copper (pure)" 


'@ change material: hole:import_53 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_53", "Copper (pure)" 


'@ change material: hole:import_54 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_54", "Copper (pure)" 


'@ change material: hole:import_55 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_55", "Copper (pure)" 


'@ change material: hole:import_56 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_56", "Copper (pure)" 


'@ change material: hole:import_57 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_57", "Copper (pure)" 


'@ change material: hole:import_58 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_58", "Copper (pure)" 


'@ change material: hole:import_59 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_59", "Copper (pure)" 


'@ change material: hole:import_60 to: Copper (pure)

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.ChangeMaterial "hole:import_60", "Copper (pure)" 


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


'@ boolean subtract shapes: cond:import_17, cond:import_18

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Subtract "cond:import_17", "cond:import_18" 

'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_8", "4" 


'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_10", "4" 


'@ offset selected faces

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With LocalModification
     .Reset 
     .Name "cond:import_10" 
     .AddName "cond:import_8" 
     .EnableInvertedFaceRemoval "True" 
     .SetConsiderBlends "False" 
     .OffsetSelectedFaces "-offset" 
End With 


'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_5", "1" 


'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_4", "1" 


'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_11", "2" 


'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_9", "2" 


'@ offset selected faces

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
With LocalModification
     .Reset 
     .Name "cond:import_11" 
     .AddName "cond:import_4" 
     .AddName "cond:import_5" 
     .AddName "cond:import_9" 
     .EnableInvertedFaceRemoval "True" 
     .SetConsiderBlends "False" 
     .OffsetSelectedFaces "-offset" 
End With 


'@ pick face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickFaceFromId "cond:import_17", "30" 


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
Pick.PickFaceFromId "cond:import_17", "25" 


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
Pick.PickFaceFromId "cond:import_17", "11" 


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
Pick.PickCenterpointFromId "cond:import_17", "16" 


'@ pick center point

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickCenterpointFromId "cond:import_13", "8" 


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
     .SetP1 "True", "50.948", "67.252", "1.5495" 
     .SetP2 "True", "60.948", "67.252", "1.5495" 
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
Pick.PickCenterpointFromId "cond:import_17", "20" 


'@ pick center point

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.PickCenterpointFromId "cond:import_12", "8" 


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
     .SetP1 "True", "50.948", "21.392", "1.5495" 
     .SetP2 "True", "60.948", "21.392", "1.5495" 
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

'@ delete shapes

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "cond:import_10" 
Solid.Delete "cond:import_8" 


'@ delete shapes

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "cond:import_4" 
Solid.Delete "cond:import_5" 


'@ delete shape: cond:import_11

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "cond:import_11" 


'@ delete shape: cond:import_9

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "cond:import_9" 


'@ delete shapes

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "hole:import_33" 
Solid.Delete "hole:import_34" 
Solid.Delete "hole:import_35" 
Solid.Delete "hole:import_39" 
Solid.Delete "hole:import_40" 
Solid.Delete "hole:import_41" 


'@ delete shapes

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "hole:import_22" 
Solid.Delete "hole:import_23" 
Solid.Delete "hole:import_24" 
Solid.Delete "hole:import_25" 
Solid.Delete "hole:import_27" 
Solid.Delete "hole:import_28" 


'@ delete shapes

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Solid.Delete "hole:import_30" 
Solid.Delete "hole:import_31" 
Solid.Delete "hole:import_32" 
Solid.Delete "hole:import_36" 
Solid.Delete "hole:import_37" 
Solid.Delete "hole:import_38" 


'@ align wcs with face

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Pick.ForceNextPick 
Pick.PickFaceFromId "bound:import_1", "17" 
WCS.AlignWCSWithSelected "Face"


'@ activate global coordinates

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
WCS.ActivateWCS "global"


'@ switch bounding box

'[VERSION]2020.1|29.0.1|20191021[/VERSION]
Plot.DrawBox "False" 



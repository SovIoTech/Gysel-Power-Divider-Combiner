# Gysel Power Divider and Combiner

A Gysel topology power divider and combiner. CST Microwave Studio schematic and full wave EM simulation, ADS Momentum cross check, fabricated V2.0 boards, retuned V2.1 boards, gerbers, DXFs, BOM, data sheets and the project presentation.

Read `CASE_STUDY.pdf` first for the engineering write up.

## What it solves

The project sits in high power RF transmit. A radar or broadcast transmit chain that combines two amplifier outputs into a single load needs a combiner that gives high isolation between the two amplifier ports, because a failure on one amplifier should not push reflected power back into the other one. The textbook part for this is a Wilkinson combiner, which works fine at low power because the isolation resistor sits between the two output traces and dissipates the imbalance. At high power that resistor has to handle real watts, which usually means the Wilkinson is the wrong topology. The Gysel keeps the isolation but moves the dissipating resistor to a high power tolerant location off the main line. This design is the Gysel for the client frequency band, simulated in CST, cross checked in ADS Momentum, manufactured at V2.0, retuned at V2.1 with the bench shift matching the simulation prediction.

## Folders

| Folder | What it is |
|---|---|
| `CST Design/` | The CST Microwave Studio project files. |
| `Gysel_Power_Combiner/` | The EasyEDA Pro project. Schematic, PCB, layers. |
| `Gerbers V2.0/` | The fabricated gerber set for V2.0. The V2.1 retune layer adjustments live in the EasyEDA project. |
| `DXFs/` | DXF outlines for mechanical work. |
| `data sheets/` | Vendor data sheets for the SMA connectors and the isolation resistor. |
| `Visuals/` | S parameter plots, layout renders, fabricated board photos. |
| `Gysel Power Divider.pptx`, `Gysel Power Divider BOM.docx` | The client presentation and the BOM. |

## Stack

Gysel topology on microstrip on Rogers laminate, CST Microwave Studio for the schematic and the EM solve, Keysight ADS Momentum for the cross check, EasyEDA Pro for the manufacturable PCB.

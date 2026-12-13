# FIXGRID — Electrical Fixture Placement Grid Generator

**FIXGRID** is an AutoLISP utility for AutoCAD developed to automate the generation of evenly spaced internal grid lines within a selected rectangular area for electrical fixture placement layouts.

The tool simplifies repetitive drafting work by calculating grid divisions and generating internal horizontal and vertical lines automatically.

## 1. Project Background

FIXGRID was originally developed around December 2025 to solve a specific electrical drafting requirement involving grid generation for fixture placements.

The objective was to reduce repetitive manual drafting, simplify grid spacing calculations and make the generation process faster and more consistent.

This repository preserves the original implementation as the first published version.

## 2. Problem It Solves

Creating evenly spaced internal grid lines manually requires repeated calculations and drawing operations.

FIXGRID addresses this requirement by automating the grid-generation process using:

- Two opposite corner selections.
- X-point count input.
- Y-point count input.
- Automatic division calculation.
- Automatic generation of internal grid lines.

## 3. Features

- **Rectangular Area Selection:** Select two opposite corners to define the working area.
- **X/Y Point Inputs:** Specify the required point counts along both axes.
- **Automatic Division Calculation:** Doubles the entered X and Y point counts to determine grid divisions.
- **Internal Vertical Lines:** Generates evenly spaced vertical grid lines.
- **Internal Horizontal Lines:** Generates evenly spaced horizontal grid lines.
- **Current Layer Support:** Places generated geometry on the currently active AutoCAD layer.
- **Command-Based Execution:** Runs through the `FIXGRID` AutoCAD command.

## 4. Installation

1. Download `fixgrid.lsp` from the FIXGRID folder in this repository.
2. Open AutoCAD.
3. Type `APPLOAD` in the command line.
4. Browse to the downloaded `fixgrid.lsp` file.
5. Load the file into AutoCAD.

## 5. How to Use

1. Type `FIXGRID` in the AutoCAD command line.
2. Select the first corner of the rectangular working area.
3. Select the opposite corner.
4. Enter the X-point count (integer greater than or equal to 1).
5. Enter the Y-point count (integer greater than or equal to 1).
6. The program calculates the divisions and generates the internal grid lines.

## 6. Working Example

Consider the following inputs:

| Input | Value |
|---|---:|
| X-point count | 2 |
| Y-point count | 3 |
| Calculated X divisions | 4 |
| Calculated Y divisions | 6 |
| Internal vertical lines | 3 |
| Internal horizontal lines | 5 |

The result is a rectangular internal grid with evenly spaced lines along both axes.

## 7. Technical Information

| Property | Details |
|---|---|
| Project | FIXGRID |
| Source file | `fixgrid.lsp` |
| Programming language | AutoLISP |
| CAD platform | AutoCAD |
| Execution command | `FIXGRID` |
| Input | Two opposite corners and X/Y point counts |
| Output | Internal horizontal and vertical LINE entities |
| Layer handling | Current AutoCAD layer |
| Geometry | 2D |

## 8. Limitations

- Designed for rectangular, axis-aligned working areas.
- Does not generate the external rectangle boundary.
- Generated lines are placed on the current layer.
- X and Y point inputs are doubled to calculate the respective divisions.
- The original implementation creates geometry at Z = 0.
- This repository contains the original implementation, not a redesigned or extended version.

## 9. Development History

FIXGRID is an early engineering automation project developed around December 2025.

The original implementation was created to address a practical electrical fixture-placement drafting requirement.

The source code is

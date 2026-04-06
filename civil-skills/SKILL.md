---
name: civil-skills
description: "Use this skill whenever the user asks about civil engineering topics. Triggers include: structural analysis, beam or column design, foundation design, concrete or steel calculations, slab design, load combinations, reinforcement detailing, hydraulics, hydrology, geotechnical analysis, soil mechanics, retaining walls, traffic engineering, road design, drainage, quantity takeoff, or any request involving civil engineering formulas, standards (ABNT, ACI, AISC, Eurocode), or design checks. Also use when the user provides structural drawings, cross-sections, or engineering data and wants calculations or design verification. Do NOT use for mechanical, electrical, or software engineering tasks."
license: Proprietary. LICENSE.txt has complete terms
---

# Civil Engineering Skills Guide

## Overview

This guide covers common civil engineering calculations, design checks, and analysis tasks. It includes structural, geotechnical, hydraulic, and transportation engineering topics with references to Brazilian (ABNT), American (ACI/AISC/ASCE), and European (Eurocode) standards.

---

## Structural Engineering

### Load Combinations

#### ABNT NBR 6118 (Concrete) / NBR 7190 (Timber)
```
Ultimate Limit State (ELU):
  Fd = γf · Fk
  γf = γf1 · γf3

Combination types:
  Normal:    Fd = γg·Fgk + γq·(Fq1k + Σψ0j·Fqjk)
  Special:   Fd = γg·Fgk + γq·(Fq1k + Σψ0j·Fqjk)  [with reduced γ]
  Exceptional: Fd = γg·Fgk + Fexck + Σψ2j·Fqjk

γg (permanent loads): 1.4 (unfavorable), 1.0 (favorable)
γq (variable loads):  1.4
ψ0 (combination factor): depends on load type
```

#### ASCE 7 Load Combinations (LRFD)
```
1.4D
1.2D + 1.6L + 0.5(Lr or S or R)
1.2D + 1.6(Lr or S or R) + (L or 0.5W)
1.2D + 1.0W + L + 0.5(Lr or S or R)
0.9D + 1.0W
0.9D + 1.0E
```

#### Eurocode (EN 1990)
```
STR/GEO: Σγg,j·Gk,j + γq,1·Qk,1 + Σγq,i·ψ0,i·Qk,i
γG = 1.35 (unfavorable), 1.0 (favorable)
γQ = 1.5 (variable actions)
```

---

### Beam Design

#### Simply Supported Beam — Key Formulas
```python
# Maximum bending moment
M_max = w * L**2 / 8          # uniform load (kN·m)
M_max = P * L / 4             # midspan point load

# Maximum shear
V_max = w * L / 2             # uniform load
V_max = P / 2                 # midspan point load

# Maximum deflection (EI = flexural rigidity)
delta_max = 5 * w * L**4 / (384 * E * I)   # uniform load
delta_max = P * L**3 / (48 * E * I)         # midspan point load
```

#### Cantilever Beam
```python
M_max = w * L**2 / 2          # at fixed end, uniform load
M_max = P * L                 # at fixed end, tip point load
delta_max = w * L**4 / (8 * E * I)
delta_max = P * L**3 / (3 * E * I)
```

#### Section Properties
```python
# Rectangular section (b × h)
I = b * h**3 / 12             # moment of inertia (mm⁴)
S = b * h**2 / 6              # section modulus (mm³)
r = (I / A)**0.5              # radius of gyration

# Circular section (diameter d)
I = math.pi * d**4 / 64
S = math.pi * d**3 / 32
A = math.pi * d**2 / 4
```

---

### Reinforced Concrete Design (ABNT NBR 6118)

#### Material Properties
```
Concrete:
  fck (characteristic compressive strength): 20–80 MPa
  fcd = fck / γc   (γc = 1.4)
  fctm = 0.3 · fck^(2/3)           [fck ≤ 50 MPa]
  Ecs = 5600 · fck^0.5  (MPa)      [initial modulus]
  αE = Ecs / Eci  (depends on aggregate)

Steel (CA-50 most common):
  fyk = 500 MPa
  fyd = fyk / γs   (γs = 1.15)
  fyd = 500 / 1.15 ≈ 434.8 MPa
  Es = 210,000 MPa
```

#### Beam Flexural Design
```python
# Rectangular stress block (simplified)
# Given: Md (design moment), b (width), d (effective depth)

fcd = fck / 1.4       # design compressive strength
fyd = fyk / 1.15      # design yield strength

# Normalized moment
Kmd = Md / (b * d**2 * fcd)

# Check if singly reinforced (Kmd ≤ Klim)
# For CA-50 steel: εyd = fyd/Es
# Klim ≈ 0.259 (for εcu = 3.5‰, εs ≥ 10‰)

# Required steel area
# Solve: As = Md / (fyd * z)
# where z = d * (1 - 0.4*x/d)  and  x = (As*fyd)/(0.8*b*fcd)

# Minimum steel ratio
rho_min = 0.0015   # for CA-50, rectangular beams (Table 17.3 NBR 6118)
As_min = rho_min * b * d
```

#### Column Design (Combined Axial + Bending)
```python
# Relative normal force
nu = Nd / (Ac * fcd)

# Slenderness (λ)
lambda_ = le / i    # le = effective length, i = radius of gyration

# Limit slenderness (λ1)
lambda1 = 25 + 12.5 * (e1/h)   # e1 = first-order eccentricity

# For λ > λ1: must apply second-order effects
# Use P-delta analysis or moment magnification
```

#### Shear Design
```python
# Design shear force
Vd = ...

# Concrete contribution (Model I, NBR 6118 §17.4.2.2)
Vc = 0.6 * fctd * bw * d         # fctd = fctk,inf / γc

# Strut capacity check
VRd2 = 0.27 * αv2 * fcd * bw * d
αv2 = 1 - fck/250

# Required stirrup area
# Asw/s = (Vd - Vc) / (fyd * z * cot(θ))
# θ = 45° (standard truss angle)
```

---

### Reinforced Concrete Design (ACI 318)

```python
# Material
phi_flexure = 0.90
phi_shear   = 0.75
phi_axial   = 0.65  # tied columns

# Flexure — rectangular section
a = As * fy / (0.85 * fc_prime * b)   # stress block depth
phi_Mn = phi_flexure * As * fy * (d - a/2)

# Minimum steel
rho_min = max(3 * fc_prime**0.5 / fy, 200 / fy)   # psi units
As_min = rho_min * b * d

# Shear
Vc = 2 * (fc_prime**0.5) * bw * d        # lb, psi
Vs = Av * fy * d / s
phi_Vn = phi_shear * (Vc + Vs)

# Maximum stirrup spacing
s_max = min(d/2, 600)    # mm  (ACI 9.7.6.2.2)
```

---

### Steel Design (AISC 360 — LRFD)

```python
# Tension member
phi_t = 0.90
phi_Pn_yield = phi_t * Fy * Ag
phi_Pn_rupture = 0.75 * Fu * Ae    # Ae = effective area

# Compression member (column)
# Slenderness ratio: KL/r ≤ 200
lambda_c = KL/r * (Fy / (pi**2 * E))**0.5

if lambda_c <= 1.5:
    Fcr = (0.658 ** lambda_c**2) * Fy
else:
    Fcr = (0.877 / lambda_c**2) * Fy

phi_c = 0.90
phi_Pn = phi_c * Fcr * Ag

# Beam (compact section, full lateral support)
phi_b = 0.90
phi_Mn = phi_b * Fy * Zx           # plastic moment
```

---

## Foundation Engineering

### Bearing Capacity (Terzaghi)

```python
import math

# General bearing capacity equation
# qu = c·Nc·sc·dc·ic + q·Nq·sq·dq·iq + 0.5·γ·B·Nγ·sγ·dγ·iγ

def bearing_capacity_factors(phi_deg):
    phi = math.radians(phi_deg)
    Nq = math.exp(math.pi * math.tan(phi)) * math.tan(math.radians(45 + phi_deg/2))**2
    Nc = (Nq - 1) / math.tan(phi) if phi_deg > 0 else 5.14
    Ng = 2 * (Nq + 1) * math.tan(phi)   # Nγ (Meyerhof)
    return Nc, Nq, Ng

# Strip footing (sc=sq=sγ=1, dc=dq=dγ=1, ic=iq=iγ=1)
# qu = c·Nc + q·Nq + 0.5·γ·B·Nγ

# Factor of safety
FS = qu / q_applied    # typically FS ≥ 3.0
q_allow = qu / FS
```

### Settlement (Consolidation)

```python
# Primary consolidation settlement
# Sc = Cc / (1 + e0) * H * log10((σ'v0 + Δσ) / σ'v0)

def consolidation_settlement(Cc, e0, H, sigma_v0, delta_sigma):
    """
    Cc: compression index
    e0: initial void ratio
    H: layer thickness (m)
    sigma_v0: initial effective vertical stress (kPa)
    delta_sigma: stress increase (kPa)
    Returns: settlement in meters
    """
    return (Cc / (1 + e0)) * H * math.log10((sigma_v0 + delta_sigma) / sigma_v0)

# Time factor (Terzaghi 1D consolidation)
# Tv = Cv · t / Hdr²
# U = 90%: Tv ≈ 0.848
# U = 50%: Tv ≈ 0.197
```

### Pile Capacity

```python
# Static formula
# Qu = Qs + Qp   (skin friction + tip resistance)
# Qs = Σ(fs,i · As,i)   [unit skin friction × lateral area per layer]
# Qp = qp · Ap           [unit tip resistance × tip area]

# Factor of safety
FS = Qu / Q_design    # typically FS = 2.5–3.0

# Driven pile (SPT-based, Décourt & Quaresma — Brazilian practice)
# Qs = α · U · Σ(N̄spt,i · Δli)   (kN)
# Qp = Ap · (Kb · Nspt,p)          (kN)
```

---

## Hydraulics & Hydrology

### Manning's Equation (Open Channel Flow)

```python
def manning_flow(n, A, R, S):
    """
    n: Manning's roughness coefficient
    A: cross-sectional area (m²)
    R: hydraulic radius = A/P (m), P = wetted perimeter
    S: channel slope (m/m)
    Returns: flow rate Q (m³/s)
    """
    V = (1.0 / n) * R**(2/3) * S**0.5    # velocity (m/s)
    Q = V * A
    return Q, V

# Common Manning's n values:
# Concrete pipe:        0.011–0.013
# PVC pipe:             0.009–0.011
# Natural earth channel: 0.020–0.035
# Grass-lined channel:  0.025–0.040
```

### Rational Method (Peak Runoff)

```python
def rational_method(C, i, A):
    """
    C: runoff coefficient (dimensionless)
    i: rainfall intensity (mm/h)
    A: drainage area (ha)
    Returns: peak flow Q (m³/s)
    """
    return C * i * A / 360

# C values (land use):
# Impervious surfaces (pavement, roofs): 0.70–0.95
# Lawns / parks:                          0.10–0.35
# Agricultural / rural:                   0.20–0.45
```

### Hazen-Williams (Pressurized Pipe Flow)

```python
def hazen_williams_velocity(C_hw, R, S):
    """
    C_hw: Hazen-Williams coefficient
    R: hydraulic radius (m)
    S: hydraulic gradient (m/m)
    Returns: velocity (m/s)
    """
    return 0.8492 * C_hw * R**0.63 * S**0.54

# C_hw values:
# New steel pipe:   140–150
# Concrete pipe:    120–140
# PVC pipe:         140–150
# Old cast iron:     80–100
```

### Darcy-Weisbach (Head Loss)

```python
def darcy_weisbach(f, L, D, V):
    """
    f: Darcy friction factor
    L: pipe length (m)
    D: diameter (m)
    V: velocity (m/s)
    g: gravity = 9.81 m/s²
    Returns: head loss hf (m)
    """
    g = 9.81
    return f * (L / D) * (V**2 / (2 * g))

def moody_friction_factor(Re, epsilon, D):
    """Colebrook-White (iterative) approximation via Swamee-Jain"""
    return 0.25 / (math.log10(epsilon / (3.7 * D) + 5.74 / Re**0.9))**2
```

---

## Geotechnical Engineering

### Soil Classification

```
Grain sizes (ABNT NBR 6502 / ASTM D422):
  Clay:    < 0.002 mm
  Silt:    0.002–0.06 mm
  Sand:    0.06–2.0 mm
  Gravel:  2.0–60 mm
  Cobble:  60–200 mm

Atterberg Limits:
  LL (Liquid Limit), PL (Plastic Limit)
  PI = LL - PL   (Plasticity Index)
  LI = (w - PL) / PI   (Liquidity Index)
```

### Mohr-Coulomb Failure Criterion

```python
# τf = c + σ·tan(φ)
# c: cohesion (kPa)
# φ: friction angle (degrees)
# σ: normal stress (kPa)

def shear_strength(c, phi_deg, sigma):
    phi = math.radians(phi_deg)
    return c + sigma * math.tan(phi)

# Typical values:
# Dense sand:       c=0, φ=35–45°
# Loose sand:       c=0, φ=28–34°
# Stiff clay:       c=25–100 kPa, φ=20–28°
# Soft clay:        c=10–40 kPa, φ=15–25°
```

### Rankine Earth Pressure Coefficients

```python
import math

def rankine_Ka(phi_deg):
    """Active earth pressure coefficient"""
    phi = math.radians(phi_deg)
    return math.tan(math.radians(45 - phi_deg/2))**2

def rankine_Kp(phi_deg):
    """Passive earth pressure coefficient"""
    return math.tan(math.radians(45 + phi_deg/2))**2

# Active pressure on wall (cohesionless soil):
# σa = Ka · γ · z - 2·c·Ka^0.5   (at depth z)
# Total active force: Pa = 0.5 · Ka · γ · H²  (acts at H/3)
```

---

## Transportation Engineering

### Horizontal Curve Design

```python
def horizontal_curve(R, V_kph):
    """
    R: radius (m)
    V_kph: design speed (km/h)
    Returns: superelevation check, Ls (transition length)
    """
    V = V_kph / 3.6    # m/s
    # Centripetal acceleration
    a = V**2 / R
    # Recommended e_max = 8% (urban), 12% (rural) — ABNT/DNIT
    # f_max ≈ 0.14 (V=100 km/h), 0.17 (V=80 km/h)
    return a

# Stopping sight distance (AASHTO Green Book / DNIT)
# SSD = V²/(254·(f±G)) + 0.278·V·t_r
# t_r = reaction time = 2.5 s
# f = friction coefficient
# G = grade (decimal, + for uphill)
```

### Flexible Pavement Design (DNIT / AASHTO)

```
N = number of equivalent axle loads (N80)
CBR → MR (resilient modulus):
  MR (MPa) = 10 · CBR   [for CBR ≤ 5%]
  MR (MPa) = 17.6 · CBR^0.64  [general]

Structural Number (AASHTO):
  SN = a1·D1 + a2·m2·D2 + a3·m3·D3
  a1 (asphalt): 0.44
  a2 (base):    0.14–0.18
  a3 (subbase): 0.11–0.14
```

---

## Quantity Takeoff & Units

### Common Conversions

```python
# Force
1 kN = 1000 N
1 tf  = 9.81 kN   # tonelada-força

# Pressure / Stress
1 MPa = 1 N/mm² = 1000 kPa
1 kgf/cm² = 98.07 kPa ≈ 0.1 MPa

# Length
1 m = 100 cm = 1000 mm
1 in = 25.4 mm

# Volume
1 m³ = 1000 L
1 ft³ = 0.02832 m³

# Flow rate
1 m³/s = 1000 L/s
1 L/s = 3.6 m³/h
```

### Concrete Mix Quantities (Rule of Thumb)

```
1 m³ of concrete ≈:
  Cement: 300–400 kg   (depends on fck)
  Sand:   700–800 kg
  Gravel: 1000–1100 kg
  Water:  150–200 L    (w/c ratio ≈ 0.45–0.55)

Reinforcement:
  Slabs:    80–120 kg/m³
  Beams:   120–200 kg/m³
  Columns: 150–250 kg/m³
```

---

## Key Standards Reference

| Topic | Brazil (ABNT) | USA | Europe |
|-------|--------------|-----|--------|
| Structural loads | NBR 6120, NBR 6123 | ASCE 7 | EN 1991 |
| Concrete design | NBR 6118 | ACI 318 | EN 1992 |
| Steel design | NBR 8800 | AISC 360 | EN 1993 |
| Timber design | NBR 7190 | NDS | EN 1995 |
| Foundations | NBR 6122 | ASCE 7 / IBC | EN 1997 |
| Soil investigation | NBR 6484 (SPT), NBR 6508 | ASTM D1586 | EN ISO 22476 |
| Seismic | NBR 15421 | ASCE 7 Ch.11-22 | EN 1998 |
| Drainage / hydraulics | NBR 10844, NBR 12212 | ASCE MOP | EN 752 |

---

## Workflow Tips

1. **Always state units** — use SI (kN, MPa, m) consistently; convert at boundaries.
2. **Load path first** — trace loads from slab → beam → column → foundation before sizing.
3. **Check slenderness** early for columns and walls to decide if second-order effects apply.
4. **Verify deflection limits** (L/250 for total, L/500 for live-load deflection per NBR 6118).
5. **Use Python for repetitive calculations** — wrap formulas in functions, document assumptions.
6. **Cross-check with software** (SAP2000, CYPECAD, TQS, AltoQi) when available.
7. **Report FS / utilization ratios** — always state how close to limit: UC = demand/capacity.

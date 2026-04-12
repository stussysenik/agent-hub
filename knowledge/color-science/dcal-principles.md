# dcal: Professional Color Science Principles

Knowledge extracted from the `dcal` macOS display calibration project. 

## 🎨 SMPTE ST 2080-3 Compliant Design System

All UI surfaces in color-critical environments should follow these achromatic standards to prevent biasing the operator's perception.

### 🌑 Achromatic Surfaces (R=G=B)
- **dcSurface0 (Background):** `#1A1A1A` (Deepest chrome/frame)
- **dcSurface1 (Primary):** `#242424` (Main content background)
- **dcSurface2 (Elevated):** `#2E2E2E` (Cards/sections)
- **dcSurface3 (Highest):** `#383838` (Interactive/hover)

### ⚪ Text Hierarchy
- **Primary:** ~92% White (`#EBEBEB`)
- **Secondary:** ~64% White (`#A3A3A3`)
- **Tertiary:** ~42% White (`#6B6B6B`)

### 📊 Functional Colors (Data only)
*Reserved exclusively for channel indicators and status.*
- **Red Channel:** `rgb(0.77, 0.44, 0.44)` (Desaturated to avoid bias)
- **Green Channel:** `rgb(0.42, 0.69, 0.42)`
- **Blue Channel:** `rgb(0.42, 0.56, 0.77)`
- **Pass Status:** `rgb(0.42, 0.69, 0.42)`
- **Warning Status:** `rgb(0.77, 0.66, 0.31)`

---

## 🧬 Mathematical Foundations

### Transfer Functions (EOTF)
- **sRGB:** IEC 61966-2-1
- **BT.1886:** Standard for HD television monitoring.
- **PQ (ST.2084):** Perceptual Quantizer for HDR.
- **HLG (STD-B67):** Hybrid Log-Gamma.

### Color Spaces & Transforms
- **Chromatic Adaptation:** Bradford transform (D50/D65 conversion).
- **Color Difference:** CIEDE2000 (Delta-E 2000) for professional-grade error calculation.
- **White Point:** CIE daylight locus (Hernandez-Andres approximation).

---

## 📐 Layout Principles (8pt Grid)
- **Content Padding:** 16px
- **Section Spacing:** 12px
- **Panel Width:** Standard 340px for popovers.

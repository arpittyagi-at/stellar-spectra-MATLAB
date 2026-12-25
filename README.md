<div align="center">

<h1>🌌 Stellar Motion & Spectral Analysis</h1>
<p><strong>Astrophysics Data Analysis in MATLAB &bull; Redshift ($z$) & Radial Velocity Estimation</strong></p>

<p>
  <a href="https://matlabacademy.mathworks.com/progress/share/report.html?id=837bb677-4619-41b4-b68f-24ba694d7119&">
    <img src="https://img.shields.io/badge/MathWorks-MATLAB%20Onramp-0076A8?style=for-the-badge&logo=mathworks&logoColor=white" alt="MATLAB Onramp Badge">
  </a>
  <img src="https://img.shields.io/badge/Status-100%25%20Complete-2EA44F?style=for-the-badge" alt="Status">
  <img src="https://img.shields.io/badge/Language-MATLAB-F57C00?style=for-the-badge" alt="Language">
  <img src="https://img.shields.io/badge/Topic-Astrophysics-6F42C1?style=for-the-badge" alt="Topic">
</p>

<p>
  <a href="#-overview">Overview</a> &bull;
  <a href="#-visual-showcase">Visual Showcase</a> &bull;
  <a href="#-project-breakdown">Project Breakdown</a> &bull;
  <a href="#-repository-structure">Structure</a> &bull;
  <a href="#-how-to-run">How to Run</a> &bull;
  <a href="#-certification">Certification</a>
</p>

</div>

---

## 🔭 Overview

This repository contains the two final capstone projects from the **MathWorks MATLAB Onramp** certification. Using real stellar spectra (`starData.mat`), the scripts locate the **Hydrogen-alpha ($H_\alpha$, 656.28 nm)** absorption line, compute the **Doppler redshift ($z$)**, and determine each star's **radial velocity (km/s)** relative to Earth.

| # | Project | Objective | Key MATLAB Concepts | Source |
| :-: | :--- | :--- | :--- | :-: |
| **01** | **Stellar Motion** | Analyze a single star's spectrum and velocity | `min()`, indexing, Doppler math | [`stellar_motion.m`](01_StellarMotion/stellar_motion.m) |
| **02** | **Compare Stellar Spectra** | Compare 7 stars and classify motion direction | `for` loops, `if/else`, multi-line plots | [`compare_stellar_spectra.m`](02_Compare_stellar_spectra/compare_stellar_spectra.m) |

---

## 🖼️ Visual Showcase

| 🌟 01. Stellar Motion | ✨ 02. Compare Stellar Spectra |
| :---: | :---: |
| <img src="01_StellarMotion/images/stellarSpectra.png" alt="Stellar Spectrum and H-alpha Absorption Line" width="100%"> | <img src="02_Compare_stellar_spectra/images/ComparisionOfStellarSpectra.png" alt="Comparison of Stellar Spectra" width="100%"> |
| *Detected H-α absorption minimum in a single star's spectrum* | *Dashed: Blueshifted ($v \le 0$) &bull; Solid: Redshifted ($v > 0$)* |

---

## 🧠 Project Breakdown

### 🌟 01. Stellar Motion
Extracts a star's intensity spectrum from the dataset, automatically pinpoints the **Hydrogen-alpha ($H_\alpha$)** absorption dip, and calculates whether the star is moving toward or away from Earth.

<details>
<summary><b>📐 View Physics & Equations</b></summary>
<br>

- **Doppler Redshift ($z$):**
  $$z = \frac{\lambda_{H_\alpha}}{656.28} - 1$$
- **Radial Velocity ($v$):**
  $$v = z \times 299792.458 \text{ km/s}$$
- **Direction:**
  - $v < 0 \rightarrow$ **Blueshifted** (approaching Earth)
  - $v > 0 \rightarrow$ **Redshifted** (moving away from Earth)

</details>

<details>
<summary><b>💻 View Core Logic</b></summary>

```matlab
% Locate H-alpha absorption minimum
[sHa, idx] = min(s);
lambdaHa = lambda(idx);

% Compute redshift and radial velocity (km/s)
z = lambdaHa / 656.28 - 1;
speed = z * 299792.458;
```

</details>

---

### ✨ 02. Compare Stellar Spectra
Vectorizes the analysis across **7 stars simultaneously**, plots all spectra on a single chart, and visually separates approaching stars from receding stars using conditional styling.

<details>
<summary><b>🔍 View Classification Logic</b></summary>

```matlab
for v = 1:numStars
    s = spectra(:, v);
    if speed(v) <= 0
        plot(lambda, s, '--', LineWidth=1.2) % Blueshifted (approaching)
    else
        plot(lambda, s, LineWidth=2.5)       % Redshifted (moving away)
    end
end

movaway = starnames(speed > 0);
```

</details>

---

## 📂 Repository Structure

```text
stellar-spectra-MATLAB/
├── 01_StellarMotion/
│   ├── images/
│   │   └── stellarSpectra.png
│   └── stellar_motion.m
├── 02_Compare_stellar_spectra/
│   ├── images/
│   │   └── ComparisionOfStellarSpectra.png
│   └── compare_stellar_spectra.m
└── README.md
```

---

## 🚀 How to Run

1. Clone this repository or download the `.m` scripts.
2. Open [`01_StellarMotion/stellar_motion.m`](01_StellarMotion/stellar_motion.m) or [`02_Compare_stellar_spectra/compare_stellar_spectra.m`](02_Compare_stellar_spectra/compare_stellar_spectra.m) in **MATLAB** or **MATLAB Online**.
3. Press **Run** to generate the formatted plots and print the radial velocity results to the Command Window.

> [!NOTE]
> Both scripts use the built-in `starData.mat` dataset provided inside the MathWorks MATLAB Onramp environment.

---

## 🏆 Certification

- **Course:** MATLAB Onramp (100% Complete — MathWorks)
- **Verified Progress Report:** [View MathWorks Progress Report](https://matlabacademy.mathworks.com/progress/share/report.html?id=837bb677-4619-41b4-b68f-24ba694d7119&)

[![Verify Certificate & Progress Report](https://img.shields.io/badge/Verify%20Progress%20Report-MathWorks-0076A8?style=for-the-badge&logo=mathworks&logoColor=white)](https://matlabacademy.mathworks.com/progress/share/report.html?id=837bb677-4619-41b4-b68f-24ba694d7119&)

<div align="center">
  <br>
  <sub>Built with MATLAB &bull; Documented for portfolio showcase</sub>
</div>
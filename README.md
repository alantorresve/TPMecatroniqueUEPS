
# Mechatronics Engineering – Simscape Multibody Lab Work

## 1. Overview

This repository contains the practical work completed for the Mechatronics Engineering course, focusing on the modelling, simulation and control of mechanical multibody systems using MATLAB, Simulink, Simscape Multibody and SolidWorks.

The work follows the tutorials, documentation and examples provided in the three original course documents.

The main objectives are:

- Modelling rigid bodies and articulated mechanical systems.
- Defining mechanical joints and reference frames.
- Analysing the dynamic behaviour of mechanical systems.
- Integrating mechanical and hydraulic components.
- Implementing feedback control systems.
- Importing CAD geometry into Simscape Multibody.
- Resolving compatibility issues between different software versions.

## 2. Software Environment

The practical work was carried out using:

- MATLAB R2026a
- Simulink
- Simscape
- Simscape Multibody
- Simscape Fluids
- SolidWorks 2026

Some of the original examples were developed using older versions of MATLAB and SimMechanics. Compatibility adjustments were therefore necessary in certain cases.

## 3. Repository Structure

The repository is organised according to the original course documents and their respective tutorial links.

```text
TPMecatroniqueUEPS/
├── Course_Materials/
├── File_1/
├── File_2/
├── File_3/
└── README.md
```

Each practical exercise is stored in its corresponding directory, together with the relevant Simulink models, MATLAB scripts, CAD files, dependencies and simulation results, where applicable.

## 4. File 1 – Modelling of Poly-Articulated Systems

### Link 1 – Getting Started with Simscape Multibody

The introductory MathWorks tutorials were followed in the recommended order to become familiar with the fundamental principles of multibody modelling.

The exercises include:

- Modelling a simple mechanical link.
- Modelling a single pendulum.
- Analysing the dynamics of a single pendulum.
- Investigating the influence of damping and applied torque.
- Analysing angular position and angular velocity.
- Generating phase-space trajectories for different initial angles.
- Modelling rigid bodies using MATLAB.
- Modelling multibody systems using MATLAB.
- Analysing the dynamics of a four-bar mechanism.

The corresponding models, scripts and available plots are stored in the dedicated subdirectories.

Reference: [Get Started with Simscape Multibody](https://fr.mathworks.com/help/sm/getting-started-with-simmechanics.html)

### Link 2 – Single and Double Pendulum Modelling

This tutorial focuses on the construction of single and double pendulum models using Simscape Multibody.

The exercise covers the definition of rigid bodies, revolute joints, reference frames and mechanical connections.

The resulting models are:

- `SimplePendulum.slx`
- `DoublePendulum.slx`

Reference: [Simscape Multibody Basics and Double Pendulum Modeling](https://www.youtube.com/watch?v=2KWamTAR3t0)

### Link 3 – Multibody Simulation: Scissor Lift

The scissor lift example was studied to understand the modelling and simulation of more complex mechanical systems.

The project illustrates:

- Custom mechanical geometries.
- Parameterised rigid bodies.
- Multi-stage articulated mechanisms.
- Hydraulic actuation.
- Contact forces.
- Mechanical assembly and system integration.

The corresponding project, libraries and supporting files are included in the repository.

Reference: [Multibody Simulation with Simscape Multibody](https://fr.mathworks.com/videos/multibody-simulation-with-simmechanics-81877.html)

## 5. File 2 – Multibody Simulation with PID Control

### Link 1 – Building a Multibody Model in Simulink

The MathWorks documentation was followed to consolidate the methodology for constructing mechanical systems in Simscape Multibody.

Particular attention was given to rigid bodies, joints, coordinate systems and mechanical connections.

Reference: [How to Build a Multibody Model](https://fr.mathworks.com/help/sm/ug/how-to-build-a-model.html)

### Link 2 – Control System Modelling and Hydraulic Lift Arm

This exercise required following the complete series of tutorials provided by the instructor, rather than only the video referenced in the course document.

The work involved several stages:

#### CAD Modelling

- Interpretation of the mechanical engineering drawings.
- Creation of the individual mechanical components in SolidWorks.
- Definition of reference coordinate systems.
- Preparation and export of CAD geometry.

#### Mechanical System Integration

- Importing the mechanical components into Simscape Multibody.
- Defining revolute and prismatic joints.
- Configuring rigid transformations.
- Aligning joint axes and reference frames.
- Assembling the lift arm mechanism.
- Resolving mechanical constraint and assembly errors.

#### Hydraulic System Integration

- Modelling the hydraulic cylinder and piston.
- Integrating the hydraulic actuator into the mechanical system.
- Connecting the hydraulic and mechanical domains.
- Investigating the movement of the lift arm.

#### Control System

- Studying the feedback control architecture.
- Integrating the position measurement and actuator command.
- Working on PID-based position control.

This exercise combines CAD modelling, mechanical simulation, hydraulic actuation and automatic control within a single mechatronic system.

Reference: [Guide 04 – Control System Modeling](https://www.youtube.com/watch?v=OBpLrixvno0)

### Link 3 – Unavailable Video

The original video provided in the course document was unavailable.

Reference: [Original Video](https://www.youtube.com/watch?v=xl8m8sHUEKk)

### Link 4 – Inverted Pendulum with LQR and PID Control

The original model was developed using an outdated version of SimMechanics.

Due to significant differences between the original modelling environment and the current version of Simscape Multibody, the example could not be completed without substantially rebuilding the mechanical model.

Reference: [Simple Inverted Pendulum with LQR and PID](https://fr.mathworks.com/matlabcentral/fileexchange/25139-simple-inverted-pendulum-with-lqr-pid-simmechanics)

### Link 5 – SolidWorks Integration Documentation

The original documentation page was no longer available in the current version of the MathWorks documentation.

CAD integration was instead addressed through the available resources in File 3.

Reference: [Original SolidWorks Documentation](https://fr.mathworks.com/help/smlink/solidworks.html)

### Link 6 – Quadrotor Modelling and Control

The quadrotor example was successfully adapted to the current MATLAB and Simscape Multibody environment.

The original project presented compatibility issues that required several adjustments, including corrections to the imported CAD geometry and its associated units.

After resolving these issues, the quadrotor model could be simulated and visualised.

This exercise provided additional experience in adapting legacy SimMechanics models to modern Simscape Multibody environments.

Reference: [Quadrotor Modelling and Control with SimMechanics](https://fr.mathworks.com/matlabcentral/fileexchange/44902-quadrotor-modelling-and-control-with-simmechanics)

## 6. File 3 – CAD and SimMechanics

Unlike the previous sections, this part primarily focuses on understanding CAD integration methodologies rather than reproducing a separate executable simulation for every link.

The resources cover the transfer of mechanical geometry from CAD software into MATLAB and Simscape Multibody.

### Link 1 – File Solid

Study of the File Solid block and its role in importing external CAD geometry into multibody models.

Reference: [File Solid Documentation](https://fr.mathworks.com/help/sm/ref/filesolid.html)

### Link 2 – Importing a SolidWorks Model into Simulink

The original resource was unavailable.

Reference: [Original MathWorks Video](https://fr.mathworks.com/videos/importing-a-solidworks-model-into-simulink-96894.html)

### Link 3 – CATIA V5 and MATLAB

Study of the interaction between MATLAB and CATIA V5, particularly the programmatic opening and closing of CATPart files.

Reference: [CATIA V5 with MATLAB](https://www.youtube.com/watch?v=e449kekxMNY)

### Link 4 – Importing SolidWorks Assemblies

Study of the workflow for transferring SolidWorks assemblies into Simscape Multibody.

Reference: [Import SolidWorks Assemblies into Simscape Multibody](https://fr.mathworks.com/videos/import-solidworks-assemblies-into-simscape-multibody-1701670328083.html)

### Link 5 – Importing SolidWorks Files into SimMechanics

Additional study of CAD import procedures using the French-language MathWorks tutorial.

Reference: [SimMechanics – Import de fichiers SolidWorks](https://fr.mathworks.com/videos/importing-solidworks-files-into-simmechanics-french-89047.html)

### Link 6 – Simscape Multibody Link Configuration

The original documentation page was unavailable in the current version of the MathWorks documentation.

Reference: [Original Configuration Documentation](https://fr.mathworks.com/help/smlink/ref/linking-and-unlinking-simmechanics-link-software-with-solidworks.html)

## 7. Running the Models

1. Clone the repository:

   ```bash
   git clone https://github.com/alantorresve/TPMecatroniqueUEPS.git
   ```

2. Open MATLAB.

3. Navigate to the directory corresponding to the desired exercise.

4. Open the corresponding `.slx` model or `.prj` project.

5. Run any required initialisation scripts.

6. Verify that external CAD files and libraries are correctly referenced.

7. Run the simulation.

Some models may require adjustments to external file paths depending on the local installation.

## 8. Compatibility and Known Limitations

The main technical difficulties encountered during the practical work were:

- Compatibility between legacy SimMechanics models and current Simscape Multibody versions.
- Unavailable or outdated tutorial resources.
- CAD geometry scaling and unit consistency.
- External CAD file references.
- Alignment of mechanical reference frames.
- Joint axis orientation.
- Mechanical assembly constraints.
- Integration of hydraulic and mechanical components.

The legacy inverted pendulum example remains incomplete because of the extent of the modifications required.

The quadrotor compatibility issues were successfully resolved.


## 9. Author

**Alan TORRES**

M1 – Électronique, Énergie Électrique, Automatique (E3A)  
Université d'Évry Paris-Saclay  
2026–2027

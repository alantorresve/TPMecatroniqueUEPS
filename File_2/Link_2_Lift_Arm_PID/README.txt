Lift Arm PID — course file 2, link 2

MODELS: mechanical, hydraulic, and PID Simulink models. Open Lift_Arm_PID.slx for the controlled simulation.
CAD: STEP and STL geometry used by the models.
REFERENCES: tutorial links and sources.
REPORT: French PDF report and editable DOCX.
RESULTS: Scope plot and simulation video.
SCRIPTS: setup_project.m for CAD relinking after moving this folder.

Saved controller settings: P = 0.2, I = 0.1, D = 0.005. Valve command limits: -0.0075 to +0.0075 m.
Reference: 0.1 rad at 0.2 s, return to 0 rad at 2 s. Lift peak: 0.09931 rad. Final angle at 4 s: 0.00637 rad. Piston range: 98.7 to 133.0 mm.
Pressure source parameter: 10. Confirm the unit in the block before treating this as 10 MPa.

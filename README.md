# ECE-520-Lab-5
# Overview
In this lab, students will design, integrate, and verify a custom AXI4-Lite peripheral in a Zynq SoC System that generates interrupts. A custom AXI IP that contains an interrupt generator module will be created and will detect an input event that can be cleared by software. 

# Design Summary
The ZYNQ7 Processing System was used to communicate with the IP. The IP's int_out port connects to the processors interrupt port, allowing the processor to respond to interrupt requests. 
<img width="1401" height="756" alt="ECE520_lab5_blockdiagram" src="https://github.com/user-attachments/assets/6f0f9a93-05cf-461c-8c8e-e7fc5479588d" />

# Verification and Results
I verified the design by creating testbenches and running simulations. I compared the simulation results to the testbench design requirements to verify that the design worked correctly. 

<img width="1437" height="868" alt="Screenshot 2026-12-16 145353" src="https://github.com/user-attachments/assets/66a77461-ecc5-4c17-ba6e-d25ee3a4b601" />
<img width="1412" height="869" alt="Screenshot 2026-12-17 005024" src="https://github.com/user-attachments/assets/b2767f6d-729a-435e-980a-bb7b2060cc64" />

<img width="326" height="378" alt="ECE520_lab5_results" src="https://github.com/user-attachments/assets/d565f816-24cd-4d59-9591-ffe4d50ea818" />

I was able to successfully implement a menu interface that allows the user to control and test the Interrupt Generator IP. 

<img width="1006" height="263" alt="image" src="https://github.com/user-attachments/assets/cbe709cf-5f3e-48b8-8665-79dc7aa521a5" />
<img width="2395" height="265" alt="image" src="https://github.com/user-attachments/assets/32b00ad5-0569-401a-b189-3adb0cfaa73e" />





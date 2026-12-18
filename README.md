# Final Project: Patient Monitor

Yocto-based Linux image for a Raspberry Pi 4 patient monitor that acquires ECG and PPG signals over I2C and displays the waveforms, heart rate and SpO2 on a 3.5 inch SPI touchscreen using Qt 6.

This repository holds the Yocto implementation of the project: build configuration, custom layer, image, and the integration of the backend and frontend applications.

- Backend (acquisition daemon): https://github.com/MatheusOgata/MonitorAcquisition
- Frontend (Qt 6 / QML UI): https://github.com/MatheusOgata/QtPatientMonitor

## Project documentation

- [Project Overview wiki](https://github.com/MatheusOgata/QtPatientMonitor/wiki/final%E2%80%90project%E2%80%90assignment%E2%80%90patient%E2%80%90monitor): goals, block diagram, hardware, build system and source code organization.
- [Project Schedule](https://github.com/users/MatheusOgata/projects/3/views/1?visibleFields=%5B%22Title%22%2C%22Assignees%22%2C%22Status%22%2C462725789%5D&groupedBy%5BcolumnId%5D=462725789): sprints, tasks, definitions of done and status.

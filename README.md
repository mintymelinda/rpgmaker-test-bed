# RPG Maker VX Ace Test Bed

A Dockerized Windows desktop for the **original RPG Maker VX Ace editor** and its RGSS3 test-play runtime. The editor runs under Wine and is accessible through a browser using noVNC.

This repository does not distribute RPG Maker, the RTP, or any other proprietary game files. Supply installers and project files that you are licensed to use.

## What is included

- Ubuntu + 32-bit Wine prefix for the 32-bit VX Ace application
- Xvfb, Openbox, x11vnc, and noVNC browser desktop
- Persistent Wine configuration and installed applications
- Host-mounted project workspace, installer directory, and artifacts directory
- First-start installer initialization for VX Ace and its RTP
- Helpers to install VX Ace/RTP manually, launch the editor or a project's `Game.exe`, and run basic diagnostics

## Quick start

Requirements: Docker Engine and the Docker Compose v2 plugin.

1. Clone this repository.
2. Create the host directories:

   ```sh
   mkdir -p config workspace installers artifacts
   ```

3. Copy your legally obtained installer files into `installers/`, using these default names:

   - `vxace-setup.exe` — RPG Maker VX Ace editor installer
   - `vxace-rtp-setup.exe` — VX Ace RTP installer

   You can use different filenames by setting `VXACE_INSTALLER` and `VXACE_RTP_INSTALLER` in the shell environment before starting Compose.

4. Build and start the desktop:

   ```sh
   docker compose up -d --build
   docker compose logs -f
   ```

5. Open [http://localhost:6080/vnc.html](http://localhost:6080/vnc.html). The initializer starts the editor installer first and then the RTP installer. Complete interactive setup wizards in the browser desktop.

The initializer runs once per installer. It records a completion marker under `config/.installer-state/` when the installer process exits successfully. These markers prevent installers from launching again on container restarts; they do not independently verify that the software was installed correctly. To retry an installer, stop the container, remove its corresponding marker (`editor-complete` or `rtp-complete`), and start it again. A non-zero installer exit is not marked complete and is retried on the next container start.

If you prefer to install manually, use:

```sh
docker compose exec vxace /opt/test-bed/scripts/install-editor.sh /installers/vxace-setup.exe
docker compose exec vxace /opt/test-bed/scripts/install-rtp.sh /installers/vxace-rtp-setup.exe
```

Launch the editor:

```sh
docker compose exec -d vxace /opt/test-bed/scripts/launch-editor.sh
```

Projects placed in host `workspace/` appear in `/workspace`. To launch a project's game directly:

```sh
docker compose exec vxace /opt/test-bed/scripts/launch-game.sh /workspace/MyProject
```

## Directories

| Host path | Container path | Purpose |
| --- | --- | --- |
| `config/` | `/config` | Persistent Wine prefix, installer completion markers, and application settings |
| `workspace/` | `/workspace` | RPG Maker projects |
| `installers/` | `/installers` | User-provided installers (read-only in container) |
| `artifacts/` | `/artifacts` | Logs, screenshots, and generated test output |

## Security

- The noVNC port is bound to host loopback (`127.0.0.1:6080`) by default.
- Do not expose port 6080 directly to the internet. Put it behind an authenticated VPN or reverse proxy if remote access is needed.
- The VNC server listens only on the container loopback interface; only the noVNC proxy reaches it.
- The installer directory is mounted read-only.
- The Wine prefix is persistent. Back up `config/` before making major changes.

## Current scope and limitations

This is the desktop/runtime foundation, not yet a complete automated Ruby-script test harness. The next stage should add safe extraction/repacking of the VX Ace `Scripts.rvdata2` table, structured test scenarios, process supervision, and machine-readable exception/backtrace capture. Test-play and game compatibility must be validated against a real licensed VX Ace installation and representative project.

See [docs/automation.md](docs/automation.md) for the planned automation boundary.

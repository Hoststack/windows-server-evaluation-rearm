# HOSTSTACK – Windows Server Evaluation Rearm Helper

A lightweight Windows Batch utility by **HOSTSTACK** that runs Microsoft's built-in Windows Software Licensing rearm command.

Designed for eligible Windows Server Evaluation installations.

## Supported Windows Server Versions

- Windows Server 2016
- Windows Server 2019
- Windows Server 2022
- Windows Server 2025

*Compatibility and rearm availability depend on the installed Windows edition and Microsoft's licensing rules.*

## Features

- HOSTSTACK-branded command-line interface.
- Automatic administrator privilege check.
- Confirmation before executing the rearm command.
- Uses Microsoft's built-in `slmgr.vbs`.
- Displays command results and restart instructions.
- No third-party software required.

## Installation

1. Open the repository on GitHub.
2. Download `Windows_Server_Evaluation_Rearm.bat`.
3. Save it on your Windows Server.
4. Right-click the file.
5. Select **Run as administrator**.
6. Confirm the operation when prompted.

## Usage

The script executes:

```cmd
slmgr.vbs /rearm
```

If Windows confirms that the operation succeeded, restart the server:

```cmd
shutdown /r /t 0
```

After restarting, verify the licensing status:

```cmd
slmgr.vbs /dlv
```

You can also check the evaluation expiration information:

```cmd
slmgr.vbs /xpr
```

## Important Licensing Information

- This utility does not permanently activate Windows.
- It does not bypass Windows activation or licensing.
- Rearm availability depends on Microsoft's licensing policy and the installed edition.
- The evaluation period is not guaranteed to be extended by a fixed number of days.
- Use only within Microsoft's Windows Server Evaluation terms.
- A valid commercial Windows Server license is required for commercial production use where applicable.

## Disclaimer

This project is an independent utility developed and published by HOSTSTACK.

HOSTSTACK is not affiliated with, endorsed by, or sponsored by Microsoft Corporation.

Windows and Windows Server are trademarks of Microsoft Corporation.

## Developer

**HOSTSTACK**

Website: https://hoststack.in

GitHub: https://github.com/Hoststack

---

Made with care by **HOSTSTACK**.

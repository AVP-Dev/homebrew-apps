# AVP-Dev Homebrew Tap

Official Homebrew repository for CLI tools and applications by [Aliaksei Patskevich (AVPDev)](https://avpdev.com).

## Usage

Install any application directly:

```sh
brew install AVP-Dev/apps/<formula>
```

Or add the tap first:

```sh
brew tap AVP-Dev/apps
```

## Available Formulas

| Formula | Description | Installation |
| :--- | :--- | :--- |
| **[talos](Formula/talos.rb)** | Local CLI-first orchestrator for AI coding agents with Team and Pair modes | `brew install AVP-Dev/apps/talos` |

## Development previews

| Formula | Description | Installation (after preview publication) |
| :--- | :--- | :--- |
| **[agentik](Formula/agentik.rb)** | Agent Starter Kit project onboarding | `brew install --HEAD AVP-Dev/apps/agentik` |

Run `agentik setup` after installation and `agentik refresh` after updating. This HEAD formula follows the Starter Kit development branch; a stable formula will use a verified release tag.

## macOS Apps

| App | Installation |
| :--- | :--- |
| **[NYX Vox](https://nyx-vox.avpdev.com/)** (Apple Silicon) | `brew install --cask AVP-Dev/apps/nyx-vox` |

## Documentation & Issues

- TALOS Repository: [github.com/AVP-Dev/talos](https://github.com/AVP-Dev/talos)
- Issues & Bug Reports: [Report an issue](https://github.com/AVP-Dev/homebrew-apps/issues)

---

<div align="center">
<sub>AVPdev · Software Development &amp; Automation · <a href="https://avpdev.com/">avpdev.com</a></sub>
</div>

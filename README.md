# My Robot

A [GoRAI](https://gorai.dev) robot project.

> **New here?** A GoRAI robot is a set of **capabilities on a NATS mesh** — sensors are *resources* you read, actuators are *tools* you call (the capability model AI agents get from MCP, delivered natively over NATS — NCP, the NATS Capability Protocol). This project defines your **base robot**. Flip on the `discovery` toggle in `robot.json` and it will adopt tools and resources from other platforms at runtime, becoming one logical **Composite Robot** that can span many machines. See **[VISION.md](../gorai/VISION.md)**.

## Quick Start

1. Click **"Use this template"** on GitHub (or clone this repo)
2. Update `go.mod` module path to match your repo
3. Edit `robot.json` with your components
4. Build and run:

```bash
make validate    # Check configuration
make run         # Run in development mode
make build       # Build standalone binary
```

## Project Structure

```
.
├── main.go          # Entrypoint -- blank imports are the component manifest
├── robot.json       # RDL: your base robot + optional discovery toggle
├── components/      # Custom components -- sensors expose resources to read
├── services/        # Custom services/behaviors -- actuators expose tools to call
└── Makefile         # Build, run, test, validate, deploy targets
```

## Base Robot vs. Composite Robot

`robot.json` defines your **base robot** — exactly the components and services the
CLI builds into the binary. To let this robot also use tools and resources hosted
on *other* platforms (other binaries, any language, sharing the same NATS), turn on
discovery:

```json
"discovery": { "enabled": true }
```

Off (the default), you get exactly the robot you declared. On, the robot adopts
capabilities it discovers on the mesh — but only ones it is authorized to see:
a part must hold valid credentials for this robot's NATS account to join. See the
[RDL discovery spec](https://gorai.dev/docs/rdl) and [VISION.md](../gorai/VISION.md).

## Adding Components

```bash
# From the registry
gorai component search servo
gorai component add sensor/hc-sr04

# Direct Go module path
gorai component add github.com/emergingrobotics/gorai-picarx

# Custom component in this repo
# 1. Create components/my-sensor/ with init() that calls registry.RegisterComponent()
# 2. Add blank import to main.go: _ "my-robot/components/my-sensor"
```

## Deploying to a Linux host (Raspberry Pi/Orange Pi/etc)

```bash
# Cross-compile and deploy
make build TARGET=linux/arm64
make deploy DEPLOY_HOST=pi@raspberrypi
```

## Documentation

- [GoRAI Documentation](https://gorai.dev/docs)
- [Component Authoring Guide](https://gorai.dev/docs/components)
- [RDL Configuration Reference](https://gorai.dev/docs/rdl)

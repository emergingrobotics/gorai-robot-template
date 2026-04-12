# My Robot

A [GoRAI](https://gorai.dev) robot project.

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
├── robot.json       # Robot Definition Language (RDL) configuration
├── components/      # Your custom components (local Go packages)
├── services/        # Your custom services (local Go packages)
└── Makefile         # Build, run, test, validate, deploy targets
```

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

## Deploying to Raspberry Pi

```bash
# Cross-compile and deploy
make build TARGET=linux/arm64
make deploy DEPLOY_HOST=pi@raspberrypi
```

## Documentation

- [GoRAI Documentation](https://gorai.dev/docs)
- [Component Authoring Guide](https://gorai.dev/docs/components)
- [RDL Configuration Reference](https://gorai.dev/docs/rdl)

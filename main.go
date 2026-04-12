package main

import (
	gorai "github.com/gorai/gorai/pkg/gorai"

	// Built-in components from GoRAI core (minimal set)
	// _ "github.com/gorai/gorai/components/camera/remote"
	// _ "github.com/gorai/gorai/components/motor/remote"

	// Third-party components (add with: gorai component add <name>)
	// _ "github.com/emergingrobotics/gorai-picarx"

	// Custom components (local to this repo)
	// _ "my-robot/components/my-custom-sensor"
)

func main() {
	gorai.Run()
}

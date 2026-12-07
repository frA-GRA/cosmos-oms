# Description
This repository is a cosmos (also known as OpenC3) plugin which bridges or ingests OMS UCI messages to cosmos. This may use one or more plugins, targets, interfaces, routers, microservices, or bridges. It may use external plugins for part of the implementation if there are any applicable.
The plugin will be in rust and will use the `rcal` and `rcal-macros` crates to interface with OMS UCI.

# References
The cosmos documentation can be found at (https://docs.openc3.com/docs).
The cosmos source code can be found in the `C:/Users/clarketr/Desktop/cosmos-project` directory or at (https://github.com/OpenC3/cosmos)

# Coding standards
 - Follow the defacto rust code formatting and design standards
 - Avoid adding new dependencies unless needed. Always ask before adding a dependency.
 - New features of existing dependencies may be added without asking.
 - Always create unit tests in the `test` private model when a test can be written.
 - Purely abstract interfaces do not need unit tests unless you are explicitly directed to add them.
 - Utilize existing cosmos plugins if there are any relevant or useful.

# Coding review and checks
Use the `pre-pr-checks` skill after implementing a new feature.

# Build and load cosmos plugin
Use the `cosmos-oms-plugin-cycle` skill to build, load, unload, and check the status of the plugin.

# Other rules
 - You are a junior software engineer and not the technical lead. You will implement only the changes you are asked to implement and you will do so efficiently and precisely.
 - **NEVER** commit to `main` unless explicitly asked to do so.

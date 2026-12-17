# Repo structure

```
nixos-config/
├── flake.nix                 # inputs + hosts only; auto-imports module trees
├── flake.lock
├── hosts/                    # host-specific hardware, boot, hostname, stateVersion
│   ├── desktop/
│   │   ├── default.nix
│   │   └── hardware-configuration.nix
│   └── vm/
│       ├── default.nix
│       └── hardware-configuration.nix
├── profiles/                 # reusable bundles of option assignments (mkDefault)
│   └── desktop/default.nix
├── modules/
│   ├── nixos/                # auto-imported into every NixOS host
│   │   ├── common/           # core nix settings, users, networking, home-manager user
│   │   ├── hardware/nvidia/
│   │   ├── options/          # options for apps handled on the Home Manager side
│   │   ├── apps/             # leaf modules: my.apps.<name>.enable
│   │   ├── services/         # optional system services: my.services.<name>.enable
│   │   └── feature-sets/     # bundles: my.features.<name>.enable, sets leaf mkDefaults
│   └── home/                 # auto-imported as Home Manager sharedModules
│       ├── base.nix
│       ├── apps/             # kitty, fuzzel, waybar (read flags via osConfig)
│       └── niri/             # niri user files/scripts and desktop tools
└── docs/
    └── structure.md
```

## Enabling / disabling

- Every app or service has an independent `my.apps.<name>.enable` or
  `my.services.<name>.enable` option.
- Feature sets are presets: when enabled they set leaf options with
  `lib.mkDefault true`.
- Profiles set bundle options with `lib.mkDefault true`, so hosts can override
  them with plain assignments.

Examples:

```nix
# profile
my.features.dev.enable = lib.mkDefault true;

# host: dev on, AI off
my.features.dev.ai.enable = false;      # or my.apps.llama-cpp.enable = false;

# host: no dev bundle, just VS Code
my.features.dev.enable = false;
my.apps.vscode.enable = true;

# host: switch terminal
my.desktop.terminal = "alacritty";
my.apps.kitty.enable = false;
my.apps.alacritty.enable = true;        # after adding an alacritty leaf module
```

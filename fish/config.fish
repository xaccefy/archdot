# >>> plamen toolchain PATH >>>
# fish_add_path -g -p dedupes against the inherited PATH and skips dirs that
# don't exist, so nested fish shells stop stacking the same entries.
fish_add_path -g -p $HOME/.foundry/bin $HOME/.local/opt/go/bin $HOME/.cargo/bin $HOME/.local/bin $HOME/.local/share/solana/install/active_release/bin $HOME/.avm/bin $HOME/.npm-global/bin $HOME/.aptoscli/bin
# <<< plamen toolchain PATH <<<

# ponytail: starship prompt (starship.toml exists, binary at /usr/sbin/starship)
if status is-interactive; and command -q starship
    starship init fish | source
end



# GOPATH relocated 2026-12-06 (was ~/go)
set -gx GOPATH $HOME/.local/opt/go

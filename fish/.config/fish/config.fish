source /usr/share/cachyos-fish-config/cachyos-config.fish

# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end

if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Uses the first conda installation found in the following list
set -gx CONDA_PATH /opt/miniconda3/bin/conda
set -gx BROWSER firefox

function conda
    echo "Lazy loading conda upon first invocation..."
    functions --erase conda
    for conda_path in $CONDA_PATH
        if test -f $conda_path
            echo "Using Conda installation found in $conda_path"
            eval $conda_path "shell.fish" "hook" | source
            conda $argv
            return
        end
    end
    echo "No conda installation found in $CONDA_PATH"
end

# (c)hancge (e)nvironment with conda
function conda-change-environment
    conda activate (conda info --envs | fzf | awk '{print $1}')
end

# Palette sources run after the distribution configuration and user options.
if status is-interactive
    for theme_file in ~/.config/fish/themes/noctalia.fish ~/.config/fzf/themes/noctalia.fish
        if test -f $theme_file
            source $theme_file
        end
    end
end

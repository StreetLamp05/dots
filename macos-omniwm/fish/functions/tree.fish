function tree --description 'eza --tree when eza is installed'
    if type -q eza
        eza --tree $argv
    else
        command tree $argv
    end
end

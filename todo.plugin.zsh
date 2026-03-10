# -*- mode: sh; eval: (sh-set-shell "zsh") -*-
#
# @name: todo
# @brief: Provide `todo` alias to show `TODO` comments in files.
# @repository: https://github.com/johnstonskj/zsh-todo-plugin
# @version: 0.1.1
# @license: MIT AND Apache-2.0
#
# Public variables:
#
# * `TODO`; plugin-defined global associative array with the following keys:
#   * `_PLUGIN_DIR`; the directory the plugin is sourced from.
#

############################################################################
# Standard Setup Behavior
############################################################################

# See https://wiki.zshell.dev/community/zsh_plugin_standard#zero-handling
0="${ZERO:-${${0:#$ZSH_ARGZERO}:-${(%):-%N}}}"
0="${${(M)0:#/*}:-$PWD/$0}"

# See https://wiki.zshell.dev/community/zsh_plugin_standard#standard-plugins-hash
declare -gA TODO
TODO[_PLUGIN_DIR]="${0:h}"

############################################################################
# Plugin Unload Function
############################################################################

# See https://wiki.zshell.dev/community/zsh_plugin_standard#unload-function
todo_plugin_unload() {
    builtin emulate -L zsh

    unalias todo

    # Remove the global data variable (after above!).
    unset TODO

    # Remove this function last.
    unfunction todo_plugin_unload
}

############################################################################
# Aliases
############################################################################

alias todo="find . -type f | xargs grep -n 'TODO:' | sed $'1i\\\\\nFILE:LINE:MEMO:COMMENT\n' | sed -r 's/:[ ]+[^T]*/:/' | column -t -s ':'"

############################################################################
# Initialize Plugin
############################################################################

true

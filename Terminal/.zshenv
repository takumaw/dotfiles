#
# .zshenv
#
# Sourced for every zsh invocation (login, interactive, and scripts).
# Keep it minimal: only environment that all of those genuinely need.
#


#
# Includes
#

for include_file in "${ZDOTDIR:-$HOME}"/.zshenv.d/*.zsh(-.N)
do
  source "$include_file"
done
unset include_file

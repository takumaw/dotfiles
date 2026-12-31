#
# .zprofile
#
# Sourced once for login shells, after .zshenv and before .zshrc.
# Put login-time setup here (things that should run per login, not per shell).
#


#
# Includes
#

for include_file in "${ZDOTDIR:-$HOME}"/.zprofile.d/*.zsh(-.N)
do
  source "$include_file"
done
unset include_file

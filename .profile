# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022

# if running bash
if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc"
    fi
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

export PATH="$HOME/Qt6.8.6/6.8.6/gcc_64/bin:$PATH"
export CMAKE_PREFIX_PATH="$HOME/Qt6.8.6/6.8.6/gcc_64/lib/cmake:$CMAKE_PREFIX_PATH"
export Qt6_DIR="$HOME/Qt6.8.6/6.8.6/gcc_64/lib/cmake/Qt6"
export QT_DIR="$HOME/Qt6.8.6/6.8.6/gcc_64/lib/cmake/Qt6"
export QXORM_DIR="$HOME/QxOrm"

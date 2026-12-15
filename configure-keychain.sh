#!/bin/bash
set -exuo pipefail

sudo apt-get remove gnome-keyring
sudo apt-get install keychain

if [ -e ~/.ssh/id_mldsa44_ed25519 ]; then
    if [ ! -e ~/.ssh/id_mldsa44_ed25519.pub ]; then
        echo 'ERROR: you seem to have half of the mldsa44-ed25519 key, aborting'
        exit 1
    fi
    echo "set passphrase for id_mldsa44_ed25519"
    ssh-keygen -p -f ~/.ssh/id_mldsa44_ed25519
else
    ssh-keygen -t mldsa44-ed25519
fi

if ! fgrep -q 'keychain --eval' ~/.bashrc; then
    echo 'eval `keychain --eval id_mldsa44_ed25519`' >> ~/.bashrc
    ssh-add ~/.ssh/id_mldsa44_ed25519
fi

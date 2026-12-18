# GitHub setup

The remote repository is available at:

https://github.com/nikitasadoviy-wq/AetherOS

Clone the project:

    git clone https://github.com/nikitasadoviy-wq/AetherOS.git
    cd AetherOS

The default branch is main. To publish local changes, commit them and run:

    git add .
    git commit -m "Describe the change"
    git push

Do not commit the original Windows ISO, WIM/ESD files, mounted images, downloaded installers, driver bundles, logs containing personal information, or release ISOs. These paths are excluded by .gitignore.

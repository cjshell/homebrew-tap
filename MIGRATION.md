# Update an existing installation

GitHub redirects the original `CadenFinley/tap` URL to this repository.
You can continue to use the old tap name.

```sh
brew update
brew upgrade cadenfinley/tap/cjsh
```

For a development build, use `brew upgrade --fetch-HEAD cadenfinley/tap/cjsh-dev` after `brew update`.

## Switch to cjshell/tap

Keep a terminal open until you verify the new installation, especially if cjsh is your login shell.

1. Update Homebrew and add the new tap.

   ```sh
   brew update
   brew tap cjshell/tap
   ```

2. Reinstall your current formula from the new tap. Choose one command.

   | Installed formula | Command |
   | --- | --- |
   | Stable | `brew reinstall cjshell/tap/cjsh` |
   | Development | `brew reinstall cjshell/tap/cjsh-dev` |

3. Check the shell before you remove the old tap.

   ```sh
   cjsh --version
   ```

4. Remove the old tap only after the checks succeed.

   ```sh
   brew untap cadenfinley/tap
   ```

If Homebrew still lists an installed formula from the old tap, keep the tap.
Do not use `brew untap --force`. It can uninstall the shell.

If Homebrew requests trust, review [both formulas](https://github.com/cjshell/homebrew-tap).
Each formula checks for conflicts with the other.
To trust only these formulas, run the following command and retry the previous step.

```sh
brew trust --formula cjshell/tap/cjsh cjshell/tap/cjsh-dev
```

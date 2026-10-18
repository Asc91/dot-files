## Monitor autoswitch setup

Taken from ![Omarchy](https://github.com/basecamp/omarchy/discussions/994)

1. Install `acpid`
2. start `acpid` service
3. run `sudo ~/monitor-auto-switch/scripts/install-monitor-auto-switch.sh`
  - this should copy scripts into /etc/acpi/
  - this will also create events in /etc/acpi/events/
4. Manually trigger 
```
sudo /etc/acpi/lid-close.sh
sudo /etc/acpi/lid-open.sh
```
  then check `journalctl -t lid-events -n 20`

5. If everything works fine, then update `/etc/acpi/hypr-utils.sh` according to setup
6. add exec-once and exec for `/etc/acpi/check-lid-on-startup.sh`



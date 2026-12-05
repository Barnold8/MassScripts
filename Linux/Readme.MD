# About

This readme is to explain the scripts and their usages.


# /CronSpecific

## nightLight.sh

This uses wlsunset to change the brightness and warmness of the screen. This is tied to [cron](https://en.wikipedia.org/wiki/Cron) so it can work like windows nightlight
# audioChanger.sh

This script is used in [insert the keybind file later] to allow the user to change the audio device with a keybind. However, the devices need to be in the script itself. First in the variable assignment and second in the "if" statement. 


First off, you would need run ``wpctl status`` and look in the "Audio" section. All you need is part of the name of the device you want. For example, ``wpctl status`` for me gives me this:

```
Audio
 ├─ Devices:
 │      44. GP106 High Definition Audio Controller [alsa]
 │      45. NexiGo N60 FHD Webcam               [alsa]
 │      46. Built-in Audio                      [alsa]
 │
 ├─ Sinks:
 │      55. GP106 High Definition Audio Controller Digital Stereo (HDMI) [VG271] [vol: 1.00]
 │  *   57. Built-in Audio Analog Stereo        [vol: 0.77]
 │
 ├─ Sources:
 │      56. NexiGo N60 FHD Webcam Mono          [vol: 0.39]
 │  *   58. Built-in Audio Analog Stereo        [vol: 0.39]

```

The devices I want are, GP106 (my headphones) and Built-in Audio (my monitor output). For you it will be different and you may want to add more devices, but copy part of the name of the device you want.


For the variable assignment, it would look something like

``audio_name=$(wpctl status | awk '/Sinks:/,/Sources:/ {if ($0 ~ /DeviceName/) {match($0, /[0-9]+/); print substr($0, RSTART, RLENGTH); exit}}')``

Note, the audio_name can literally be anything you want, as long as you use it in the if statements (and if else if you have 3 or more devices), youll be fine. Also note in the example given, there is also ``/DeviceName/`` Change this to whatever device you want from your list while preserving the slashes. 

For the if statements, it will look something like this

```

if wpctl status | awk '/Sinks:/,/Sources:/' | grep -q '\*.*DeviceName'; then
    [ -n "$audio_name" ] && wpctl set-default "$audio_name"
else
    [ -n "$audio_name2" ] && wpctl set-default "$audio_name2"
fi

```

Note, ``DeviceName`` being the name of one of your devices, make sure it matches up with the variable assigned. For example, we used found an audio device with the very descriptive name ``DeviceName`` and it was assigned to the very descriptive name ``audio_name``, so we have it match in the if statement. For more devices you would want to use the [elif](https://linuxize.com/post/bash-if-else-statement/) and follow the same pattern as the first "if". 

# bedtime.sh

This literally just calls a shutdown in 180 mins from the current time. Allows me to lay in bed and nod off and my system eventually goes to sleep too ;)

# catWallpaper.sh and changeWallpaper.sh

Since these are both pretty much the same thing but looking at different endpoints, they can both be explained here. 

catWallpaper.sh changes the users wallpaper to that of a cat from the [cataas](https://cataas.com/) API, where the changeWallpaper.sh script just takes in an argument for the path of a folder containing wallpapers.

Both of these scripts only work for noctalia right now. However, you can append your [DE](https://en.wikipedia.org/wiki/Desktop_environment) or [DS](https://lwn.net/Articles/1083090/?googsrc=ai-uk) to provide support for whatever you use! 


All youll need to do is append your systems command of choice that changes your wallpaper to either the section with the comment with the string "Desktop shell" or "Desktop environment".


Note: in the catWallpaper.sh script, the image is stored in the ``filename`` variable. 

## Usage

For using these scripts themselves, look in the corresponding sub section.

### catWallpaper.sh

Simple as ``./catWallpaper.sh``, there isn't any params to to use here

### changeWallpaper.sh

This one however has 1 required argument and 2 optional arguments. Note these arguments are positional, meaning that they are expected in a specfic order.

Example: ``changeWallpaper.sh /mnt/HDD/Wallpapers noctalia -r``

- arg1: Location to the wallpapers 
- arg2: Desktop shell 
- arg3: A flag to pick a random wallpaper

As i'm writing this, I have realised a blunder in the script. You cannot randomise if you are using only a desktop envrionment. Meaning, you cant have ``./changeWallpaper.sh -r`` because the positional argument expects a desktop shell. This is now a known bug that I most likely wont fix unless it affects me.

# encdcr.sh

This script uses [openssl](https://www.openssl.org/) and [aes-256](https://en.wikipedia.org/wiki/Advanced_Encryption_Standard) to function. 

## Usage

This script has positional arguments, meaning it expects a specfic order

Example: ``encdcr.sh -d key``

- arg1: Flag to determine if the script either encrypts or decrypts file. The flags are
	- e | encrypts the file
	- d | decrypts the file
- arg2: The file to encrypt or decrypt

# getGitKey.sh

This script relies on encdcr.sh. This simply copies my current encrypted github key and decrypts it to a file, copies the contents of that file to the clipboard and removes the file.
No, this will not give you my github key even if you were on my system, openssl still requires a passphrase to decrypt with. 

# shutdownAfterDownload.sh

This script is great if you have a long waittime on downloads but you just want to go to bed. This takes in a directory as an argument and polls said directory for a predetermined list of download files (what is written to disk while downloading files, like .part or .crdownload) 

Usage:

As seen in the -h flag for the script:

```
USAGE: shutdownAfterDownload.sh [directory | -h] [time_to_shutdown] [sleep_time]
	-h: shows this page
	directory: path to your download directory of choice
	time_to_shutdown: how long to wait before shutting the system down after downloads are complete (in minutes)
	sleep_timer: how long to wait before checking the download directory again (can cut down on disk and cpu usage)
```


# update.sh

Can't remember why I needed this, maybe [cron](https://en.wikipedia.org/wiki/Cron) needing a script to run auto updates rather than taking an alias or bash command? Just updates the system

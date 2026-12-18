 #!/bin/bash
#ts was NOT made in 30 minutes
# the first version was not v0.95
# v0.95 IS OUT :D
# v1 will be more polished
# also lots of skidding
export PATH="/mnt/stateful_partition/dev_image/python3.12.13$(uname -m)/bin:$PATH"
if [[ -d /mnt/stateful_partition/nix/store ]]; then
  mkdir -p /nix 2>/dev/null || true
  mount --bind /mnt/stateful_partition/nix /nix
  [[ -d /mnt/stateful_partition/nix_home ]] && mount --bind /mnt/stateful_partition/nix_home /root
  export HOME=/root
  [ -f /root/.nix-profile/etc/profile.d/nix.sh ] && source /root/.nix-profile/etc/profile.d/nix.sh
fi
if ! ls /mnt 2>&1 >/dev/null; then
   mkdir /mnt
   mkdir /mnt/roota
   mkdir /mnt/rootb
   mkdir /mnt/newroot
   #making roota, rootb, and newroot is v1 prep
fi
#the above checks if /mnt exists and creates it
#this will be useful for things like mounting stateful and mounting partitions

#COLORS
red="\e[0;31m"
green="\e[0;32m"
yellow="\e[0;33m"
blue="\e[0;34m"
purple="\e[0;35m"
cyan="\e[1;36m"
boldred="\e[1;31m"
boldgreen="\e[1;32m"
boldyellow="\e[1;33m"
boldgreen="\e[1;34m"
boldpurple="\e[1;35m"
pink="\x1b[38;5;5m"
orange='\033[38;5;208m'
reset="\e[0m"

colorecho() {
	color="$1"
	text="$2"
	echo -e "${1}$2$reset"
}
batterycutoff() {
	colorecho "$red" "cutting off batery"
    if [[ "$batterycutoff" == 1 ]]; then
      crossystem battery_cutoff_request=1 >/dev/null 2>&1 || :
      crossystem battery_cutoff_request=1 >/dev/null 2>&1 || :
    else
      read -p "batterycutoff disabled for debugging!"
    fi
}
chromekiller() {
	clear
	printf "$red"
	echo "CHROME KILLER CREDITS"
	echo "dmd: idea and name"
	echo "evelyn: coding (or as much coding as flashrom -E is)"
    read -p "PRESS ENTER WHEN YOU ARE READY TO PROCEED   "
    clear
    echo "CHROME KILLER WIPES YOUR DEVICES FIRMWARE AND KILLS YOUR CHROMEBOOK"
    echo "THIS WILL KILL YOUR CHROMEBOOK"
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"	
    echo "THIS WILL KILL YOUR CHROMEBOOK"
    read -p "PRESS ENTER IF YOU CONFIRM   "
    clear
    printf "$red"
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    echo "YOU WILL NOT BE ABLE TO USE YOUR CHROMEBOOK"	
    read -p "PRESS ENTER TO CONFIRM  "	
    clear
    printf "$orange"
    echo "THIS DOES IRREVERSIBLE DAMAGE TO YOUR CHROMEBOOK. DO NOT RUN THIS FOR A JOKE. WE WILL NOT PROVIDE ANY SUPPORT FOR YOUR CHROMEBOOK BEING BRICKED FROM THIS."
    read -p "type I AGREE in all caps to continue  " chromekiller
    if [[ "$chromekiller" != "I AGREE" ]]; then
      return 0
    fi
   read -p "type alr bro we get it in lowercase to continue " chromekiller2
   if [[ "$chromekiller2" != "type alr bro we get it" ]]; then
     return 0
   fi
   echo "alr"
}
credits() {
  printf "$green"
  echo "mercuryworkshop: og sh1mmer and sh1mmer payloads except ones with a credit here"
  echo "DAUB by crosbreaker found by hannah"
  echo "quicksilver by: emerwyi (idk discord bruh)"
  echo "emudhroll by: katie"
  echo "shimboot and pivot root shit by: ading2210 on github (idk discord bruh)"
  echo "kristine for helping with an error"
  echo "sudoh/evelyn: coding ts, kristine helped me with one error"
  echo "sudoh is a skid bro :whale: (yes im calling myself a skid)"
  echo "OlyB: making mrchromebox sh1mmer payload"
  echo "if i forgot anyone make a github issue and ill credit you"
  echo "crossystem: having esex with a 13yr at 17yr"
  echo "dmd: chromekiller payload idea and name"
  printf "$yellow"
  echo "duck: being a goat and giving ideas that will be added on v1"
  echo "also duck helped me w root a mount which this is huge for detecting version which will be needed im v1"
  prinf "$red"
  echo "crosbreaker: prebuilt sh1mmer shims used for the github actions script skidded from their sh1mmer thing"
  printf "$reset"
}
#skidded from https://raw.githubusercontent.com/ferrochrome-3/nikkis-vt2-utility/refs/heads/main/chromebrick.sh
format_part_number() {
    echo -n "$1"
    echo "$1" | grep -q '[0-9]$' && echo -n p
    echo "$2"
}

runpayload() {
	payload="$1"
    clear
	$payload
	if [[ "$?" == "0" ]]; then
	 colorecho "$green" "TASK COMPLETED SUCCESSFULLY"
	 read -p "press enter to continue >  "
	elif [[ "$?" == "1" ]]; then
	 colorecho "$red" "TASK FAILED"
	 read -p "press enter to continue >  "
	else
	 colorecho "$blue" echo "TASK COMPLETED WITH EXIT CODE $?"
	 read -p "press enter to continue >  "
	fi  
}
executepayload() {
	payload="$1"
    clear
	$payload
	if [[ "$?" == "1" ]]; then
	 colorecho "$cyan" "HAHA you failed XD"
	 read -p "press enter to continue >  "
	elif [[ "$?" == "0" ]]; then
	 colorecho "$red" "TASK COMPLETED"
	 read -p "press enter to continue >  "
	else
	 colorecho "$blue" echo "TASK COMPLETED WITH EXIT CODE $?"
	 read -p "press enter to continue >  "
	fi  
}
#skidded from sh1mmer
get_largest_blockdev() {
	local largest size dev_name tmp_size remo
	size=0
	for blockdev in /sys/block/*; do
		dev_name="${blockdev##*/}"
		echo "$dev_name" | grep -q '^\(loop\|ram\)' && continue
		tmp_size=$(cat "$blockdev"/size)
		remo=$(cat "$blockdev"/removable)
		if [ "$tmp_size" -gt "$size" ] && [ "${remo:-0}" -eq 0 ]; then
			largest="/dev/$dev_name"
			size="$tmp_size"
		fi
	done
	echo "$largest"
}

mountroota() {
    crosdev=$(get_largest_blockdev)
    if [[ "$crosdev" == *"mmcblk" ]]; then
         p="${crosdev}"
    else
         p="${crosdev}p"
    fi	
	mount -o ro ${p}3 /mnt/roota
}

quicksilver() {
  colorecho "$purple" "quicksilver: unenrollment for under v143"
  read -p "continue? [Y/n]  " continue
  case "$continue" in
  [yY]) : ;;
  *) sleep 0 ;; #do nothing code
  esac
  vpd -i RW_VPD -s re_enrollment_key="$(hexdump -e '1/1 "%02x"' -v -n 32 /dev/urandom)"
  read -p "reboot or no [Y/n]  " reboot
  case "$reboot" in
  [yY]) reboot ;;
  *) ;;
  esac
}
testpayload() {
  colorecho "$blue" "nothing"
}
touchdevmode() {
	crosdev=$(get_largest_blockdev)
	if [[ "$crosdev" == "" ]]; then
	 colorecho "$yellow" "no chrome os dev device found"
	 return 1
	fi
	colorecho "$purple" "this bypasses the 5 minute wait upon entering developer mode"
    colorecho "$purple" "DETECTED CHROME OS DEVICE: $crosdev"
	read -p "continue? [Y/n]  " touchdevmode
	case "$touchdevmode" in
	[yY]) sleep 0 ;;
	*) echo "ABORT" && return 1 ;;
	esac
	if [[ "$crosdev" == *"mmcblk" ]]; then
	  p="${crosdev}"
	else
	  p="${crosdev}p"
	fi	
	mount "${p}1" /mnt
	touch /mnt/.developer_mode
	umount "${p}1"
	echo "finished"
}
protowrite() {
	colorecho "$purple" "protowrite: unenrollment for kv7 up to r145 (NISSA ONLY!!!)"
	read -p "continue? [Y/n]  " protowrite
	case "$protowrite" in
	[yY]) : ;;
	*) sleep 0 ;;
	esac
	printf '\x0a\x7f\x0a\x23unencrypted/../../../run/vpd/ro.txt\x10\x54\x1a\x56\x12\x54re_enrollment_key="'"$(hexdump -e '1/1 "%02x"' -v -n 32 /dev/urandom)"'"' | base64 -w0 # ggs sudoh
	read -p "reboot? [Y/n]  " reboot
	case "$reboot" in
	[yY]) reboot ;;
	*) ;;
	esac
daub() {
    crosdev=$(get_largest_blockdev)
    if [[ "$crosdev" == "" ]]; then
      colorecho "$yellow" "no chrome os dev device found"
      return 1
    fi
	if [[ "$crosdev" == *"mmcblk" ]]; then
	  p="${crosdev}"
	else
       p="${crosdev}p"
	fi	
    colorecho "$purple" "This script DISABLES updates on chrome os by deleting the update partitions!"
    colorecho "$purple" "detected crosdev $drive"
	read -p "continue? [Y/n]  " daub
	case "$daub" in
	[yY]) : ;;
	*)  echo "ABORT" && return 0;;
	esac
	fdisk "$crosdev" <<EOF
d
4
d
5
w
EOF
    colorecho "$purple" "want to wipe stateful to prevent loops?"
    read -p "wipe stateful? [Y/n]  " wipestateful
    case "$wipestateful" in
      [yY]) mkfs.ext4 "${p}1" ;;
      *) echo "alr" ;;
    esac
}
statewipe() {
	crosdev=$(get_largest_blockdev)
     if [[ "$crosdev" == "" ]]; then
      colorecho "$yellow" "no chrome os dev device found"
      return 1
    fi
	if [[ "$crosdev" == *"mmcblk" ]]; then
	 p="${crosdev}"
	else
	 p="${crosdev}p"
	fi	
	colorecho "$purple" "detected cros device $crosdev"
    read -p "this will wipe stateful are you sure about this? [Y/n] " statewipe
    case "$statewipe" in
    [yY]) : ;;
    *) echo "ABORT" && return 1;
    esac
    mkfs.ext4 -F -b 4096 -L H-STATE "${p}1"
    colorecho "$green" "done!"
}
usbandaltfw() {
	crossystem dev_boot_usb=1
	crossystem dev_boot_legacy=1
	crossystem dev_boot_altfw=1
}
setgbb() {
	colorecho "$purple" "make sure you run disable wp payload first if wp isnt disabled :D"
	colorecho "$purple" "reccomended gbb flags a0b1"
	read -p "enter gbb flags 0x" flags
	/usr/share/vboot/bin/set_gbb_flags.sh 0x${flags}
}
reboot2() {
    printf "$green"
	credits
	printf "$reset"
	echo "rebooting in 5 seconds"
	sleep 5s
	reboot
}
disablewp() {
	colorecho "$purple" "make sure you physically to disable wp/use suzy q cable to disable wp before you run ts"
	read -p "are you sure about ts (you are idk why im prompting you tbh) [Y/n]" wpdisable
	case "$wpdisable" in
	[yY]) sleep 0 ;;
	*) echo "ABORT" && return 0 ;;
	esac
	flashrom --wp-disable
}
xpivot_root() {
  colorecho "$purple" "INFO: ts is being deleted for shimboot utils in v1"
  read -p "enter partition to pivot" partition
  mount $partition /newroot
  mkdir /newroot
  echo "i aint checking if ts partition is encrypted until v1 bro"
  #bind mount /dev/console to show systemd boot msgs
  # all according to shimboots plant... get it... deltarune refrence... no? ok
  if [ -f "/bin/frecon-lite" ]; then 
    rm -f /dev/console
    touch /dev/console #this has to be a regular file otherwise the system crashes afterwards
    mount -o bind "$TTY1" /dev/console
  fi
  mount
  local base_mounts="/sys /proc /dev"
  for mnt in $base_mounts; do
    # $mnt is a full path (leading '/'), so no '/' joiner
    mkdir -p "/newroot$mnt"
    mount -n -o move "$mnt" "/newroot$mnt"
  done
  echo "switching root and shit"
  mkdir -p /newroot/sh1mmer2
  pivot_root /newroot /newroot/bootloader
  exec /sbin/init
}
mrchromebox() {
	/mrchromebox/mrchromebox.sh
}
shimboot() {
  echo "shimboot utils wont exist until v1 is released"
}
resetkernver() {
	echo "SKIDDED FROM SH1MMER"
	tpmc=tpmc
	crossystem=crossystem
	awk=awk
	initctl=initctl
	daemon_was_running=
	err=0
	secdata_kernel=0x1008
	
	tpm2_target() {
	  # This is not an ideal way to tell if we are running on a tpm2 target, but
	  # it will have to do for now.
	  if [ -f "/etc/init/trunksd.conf" ]; then
	    return 0
	  else
	    return 1
	  fi
	}
	
	use_v0_secdata_kernel() {
	  local fwid=$(crossystem ro_fwid)
	  local major=$(printf "$fwid" | cut -d. -f2)
	  local minor=$(printf "$fwid" | cut -d. -f3)
	
	  # TPM1 firmware never supports the v1 kernel space format.
	  if ! tpm2_target; then
	    return 0
	  fi
	
	  # First some validity checks: X -eq X checks that X is a number. cut may
	  # return the whole string if no delimiter found, so major != minor checks that
	  # the version was at least somewhat correctly formatted.
	  if [ $major -eq $major ] && [ $minor -eq $minor ] && [ $major -ne $minor ]; then
	    # Now what we really care about: is this firmware older than CL:2041695?
	    if [ $major -lt 12953 ]; then
	      return 0
	    else
	      return 1
	    fi
	  else
	    log "Cannot parse FWID. Assuming local build that supports v1 kernel space."
	    return 1
	  fi
	}
	
	log() {
	  echo "$*"
	}
	
	quit() {
	  log "ERROR: $*"
	  restart_daemon_if_needed
	  log "exiting"
	
	  exit 1
	}
	
	log_tryfix() {
	  log "$*: attempting to fix"
	}
	
	log_error() {
	  err=$((err + 1))
	  log "ERROR: $*"
	}
	
	
	log_warn() {
	  log "WARNING: $*"
	}
	
	write_space () {
	  # do not quote "$2", as we mean to expand it here
	  if ! $tpmc write $1 $2; then
	    log_error "writing to $1 failed"
	  else
	    log "$1 written successfully"
	  fi
	}
	
	reset_rw_space () {
	  local index=$1
	  local bytes="$2"
	  local size=$(printf "$bytes" | wc -w)
	  local permissions=0x1
	
	  if tpm2_target; then
	    permissions=0x40050001
	  fi
	
	  if ! $tpmc definespace $index $size $permissions; then
	    log_error "could not redefine RW space $index"
	    # try writing it anyway, just in case it works...
	  fi
	
	  write_space $index "$bytes"
	}
	
	restart_daemon_if_needed() {
	  if [ "$daemon_was_running" = 1 ]; then
	    log "Restarting ${DAEMON}..."
	    $initctl start "${DAEMON}" >/dev/null
	  fi
	}
	
	# ------------
	# MAIN PROGRAM
	# ------------
	
	if tpm2_target; then
	  DAEMON="trunksd"
	else
	  DAEMON="tcsd"
	fi
	
	# TPM daemon may or may not be running
	
	log "Stopping ${DAEMON}..."
	if $initctl stop "${DAEMON}" >/dev/null 2>/dev/null; then
	  daemon_was_running=1
	  log "done"
	else
	  daemon_was_running=0
	  log "(was not running)"
	fi
	
	# Is the state of the PP enable flags correct?
	
	if ! tpm2_target; then
	  if ! ($tpmc getpf | grep -q "physicalPresenceLifetimeLock 1" &&
	      $tpmc getpf | grep -q "physicalPresenceHWEnable 0" &&
	      $tpmc getpf | grep -q "physicalPresenceCMDEnable 1"); then
	    log_tryfix "bad state of physical presence enable flags"
	    if $tpmc ppfin; then
	      log "physical presence enable flags are now correctly set"
	    else
	      quit "could not set physical presence enable flags"
	    fi
	  fi
	
	  # Is physical presence turned on?
	
	  if $tpmc getvf | grep -q "physicalPresence 0"; then
	    log_tryfix "physical presence is OFF, expected ON"
	    # attempt to turn on physical presence
	    if $tpmc ppon; then
	      log "physical presence is now on"
	    else
	      quit "could not turn physical presence on"
	    fi
	  fi
	else
	  if ! $tpmc getvf | grep -q 'phEnable 1'; then
	    quit "Platform Hierarchy is disabled, TPM can't be recovered"
	  fi
	fi
	
	if use_v0_secdata_kernel; then
	  reset_rw_space $secdata_kernel "02  4c 57 52 47  1 0 1 0  0 0 0  55"
	else
	  reset_rw_space $secdata_kernel "10  28  0c  0  1 0 1 0  0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0"
	fi
	
	restart_daemon_if_needed
	
	if [ "$err" -eq 0 ]; then
	  echo "Kernel rollback version has successfully been reset to factory defaults"
	else
	  log_error "An error occured..."
	  echo 1
	fi
}
menu() {
  printf "$purple"
  echo "X19fIF8gIF9fXyAgX19fXyAgX18gX18gIF9fIF9fX19fX18gCi8gX198IHx8IFwgXC8gLyAgXC8gIHwgIFwvICB8X18gLyBfIFwKXF9fIFwgX18gfD4gIDx8IHxcL3wgfCB8XC98IHx8XyBcICAgLwp8X19fL198fF8vXy9cX1xffCAgfF98X3wgIHxffF9fXy9ffF9c"  | base64 -d
  printf "$reset"
  echo ""
  echo ""
  colorecho "$boldgreen" "< [ RUNNING V0.97 ] >"
  colorecho "$boldred" "BETA VERSION: REPORT ANY ISSUES YOU SEE TO vpd (sudoh) on CADMIUM LABS"
  echo ""
  colorecho "$blue" "(1) quicksilver"
  colorecho "$blue" "(2) pivot_root"
  colorecho "$blue" "(3) UNRELEASED: shimboot alpine utils"
  colorecho "$blue" "(4) credits"
  colorecho "$blue" "(5) skip 5 minute dev mode wait"
  colorecho "$blue" "(6) enable usbandaltfw"
  colorecho "$blue" "(7) set gbb flags"
  colorecho "$blue" "(8) disable wp"
  colorecho "$blue"  "(9) daub"
  colorecho "$blue"  "(a) Wipe stateful"
  colorecho "$blue" "(b) bash"
  colorecho "$blue" "(c) chromekiller"
  colorecho "$blue" "(d) reset kernver"
  colorecho "$blue" "(r) reboot"
  colorecho "$blue" "(p) protowrite"
  read -p ">  " select
  case "$select" in
  [1])  runpayload quicksilver ;;
  [2])  runpayload xpivot_root ;;
  [3])  runpayload shimboot ;;
  [4])  runpayload credits ;;
  [5])  runpayload touchdevmode ;;
  [6])  runpayload usbandaltfw ;;
  [7])  runpayload setgbb ;;
  [8])  runpayload disablewp ;;
  [9])  runpayload daub ;;
  [aA]) runpayload statewipe ;;
  [bB])  runpayload bash ;;
  [cC])  runpayload chromekiller ;;
  [dD])  runpayload resetkernver ;;
  [rR])  runpayload reboot2 ;;
  [pP]) runpayload protowrite ;; # haha pp lol
  [tT])  executepayload chromekiller ;;
  *)  read -p "invalid option  " ;;
  esac
}
clear
while true;
do
menu
clear
done

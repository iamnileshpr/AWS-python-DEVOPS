	DISK=87
	if [ "$DISK" -ge 90 ];then
		echo "Critical : disk is full"
	elif [ "$DISK" -ge 80 ]; then
		echo "Warning: high usage"
	else 
		echo "Disk usage is normal"	
	fi

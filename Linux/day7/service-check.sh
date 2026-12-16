if systemctl is-active --quite "$SERVICE"; then
	echo "$SERVICE is running"
	exit 0
else
	echo "ERROR:$SERVICE is not active"
	exit 1
fi	

if tagBackTimer == 0 and currentIt == false{
	currentIt = true
	oBlue.currentIt = false
	tagBackTimer = 20
	created = false
	instance_destroy(oItArrowBlue)

}
else if tagBackTimer == 0 and currentIt == true{
	currentIt = false
	oBlue.currentIt = true
	oBlue.created = false
	tagBackTimer = 20
	instance_destroy(oItArrowRed)
}
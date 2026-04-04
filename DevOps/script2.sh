#!/bin/bash

read age

if [ $age -ge 18 ]; then
	echo "adult"
else
	echo "not adult"
fi


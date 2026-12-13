#!/usr/bin/env bash

# create a directory
mkdir -p ~/project/BashScript-Automation/test

DIRECTORY=~/project/BashScript-Automation/test

# checking directory existence
if [[ -d $DIRECTORY ]]; then
	touch $DIRECTORY/test_script
	printf "#!/usr/bin/env bash \n echo 'This is a successful test script'" > $DIRECTORY/test_script
	chmod +x $DIRECTORY/test_script
fi

### In order to properly use the script a few things must be made sure to be in order:

- `sed` needs to be installed in the local system before attempting to run the script,`sed` can be installed using the following command:
- `sudo apt install sed`

- make sure the "target.txt" as in the file containing the "values to be replaced" 
AND the "source.txt" as in the file containing only both the "values to be replaced" and the "values to be replaced with" seperated by a single TAB

- (these files must be created manually,the values in them can be pasted or be input manually as well)

- after cloning make sure the script,source and target has appropriate permissions as mentioned below

- `chmod +x batchreplacer.sh`

- `chmod +r source.txt`

- `chmod +r target.txt`

### the names source and target are only used here in order to make it easier to understand,in practice any name will do,but make sure they are in txt format!

- use the following command to execute the script

- `./batchreplacer.sh source.txt target.txt `

### the replaced file as output.txt should now be available



    # Populate an array with the directory names inside /home/
    allusers=(/home/*/)

    # variable prompts, one standard and one for export usage
    var1="PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\\$ '"
    var2="export PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\\$ '"



setprompt() {
    local username="$1"   # First argument passed to the function
    local role="$2"       # Second argument passed to the function

    echo "hello world!" "$1"

    if [ "$1" == "root" ]; then
        echo "user is root"
        echo $var1 >> /"$1"/.bashrc
        echo $var2 >> /"$1"/.bashrc
    else
        echo "user isnt root"
        echo $var1 >> /home/"$1"/.bashrc
        echo $var2 >> /home/"$1"/.bashrc
    fi
}



echo "Checking users..."

# Loop through the array properly
for dir in "${allusers[@]}"; do
    # Strip the '/home/' prefix and trailing '/' to get just the username
    user=$(basename "$dir")
    echo "$user"


    file=/home/$user/.bashrc


    if [ -f "$file" ]; then
        echo "File exists!"
        setprompt "$user"
    else
        echo "File does not exist."
    fi

done


echo "Also setting prompt for root"
setprompt "root"

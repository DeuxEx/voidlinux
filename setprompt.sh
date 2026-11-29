# Populate an array with the directory names inside /home/
allusers=(/home/*/)


helloworld() {
    local username="$1"   # First argument passed to the function
    local role="$2"       # Second argument passed to the function

    echo "hello world!" "$1"

    echo "PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\\$ '" >> /home/"$1"/.bashrc
    echo "export PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\\$ '" >> /home/"$1"/.bashrc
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
        helloworld "$user"
    else
        echo "File does not exist."
    fi



done

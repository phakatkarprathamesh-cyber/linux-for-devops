#!/bin/bash

# Function to display the menu
show_menu() {
    echo "================================"
    echo "       FILE ORGANIZER"
    echo "================================"
    echo "1. Organize Files"
    echo "2. Exit"
    echo "================================"
}

# Function to check directory
check_directory() {
    if [ -d "$DIR" ]; then
        echo "Directory exists!"
        return 0
    else
        echo "Directory does not exist!"
        return 1
    fi
}

# Function to create folders
create_folders() {
    mkdir -p "$DIR/Images"
    mkdir -p "$DIR/Documents"
    mkdir -p "$DIR/Videos"
    mkdir -p "$DIR/Music"
    mkdir -p "$DIR/Archives"
    mkdir -p "$DIR/Others"

    echo "Folders created successfully!"
}

# Function to organize files
organize_files() {

    for file in "$DIR"/*; do

        # Check if it is a file
        if [ -f "$file" ]; then

            extension="${file##*.}"

            # Switch case for file extensions
            case "$extension" in

                jpg|jpeg|png|gif|bmp)
                    mv -- "$file" "$DIR/Images/"
                    ;;

                pdf|doc|docx|txt|ppt|pptx|xls|xlsx)
                    mv -- "$file" "$DIR/Documents/"
                    ;;

                mp4|mkv|avi|mov)
                    mv -- "$file" "$DIR/Videos/"
                    ;;

                mp3|wav|flac)
                    mv -- "$file" "$DIR/Music/"
                    ;;

                zip|rar|tar|gz|7z)
                    mv -- "$file" "$DIR/Archives/"
                    ;;

                *)
                    mv -- "$file" "$DIR/Others/"
                    ;;

            esac

        fi

    done

    echo "Files organized successfully!"
}

# Main function
main() {

    while true
    do
        show_menu

        read -p "Enter your choice: " choice

        case "$choice" in

            1)
                read -p "Enter directory path: " DIR

                if check_directory; then
                    create_folders
                    organize_files
                else
                    echo "Please enter a valid directory."
                fi
                ;;

            2)
                echo "Thank you for using File Organizer!"
                exit 0
                ;;

            *)
                echo "Invalid choice! Please try again."
                ;;

        esac

    done
}

# Calling main function
main


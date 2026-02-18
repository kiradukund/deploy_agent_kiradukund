# my attendance tracker script

i made this script for my linux final exam at ALU.
it builds a full project folder automatically when you run it.

## how to run it

you need to make it executable first, run this:
chmod +x setup_project.sh

then just run it like this:
./setup_project.sh

## what the script does

when you run it, it will ask you what to call the project.
then it makes all the folders and files by itself.
after that it asks if you want to change the warning and failure percentages.
at the end it checks if python3 is on your computer.

## the ctrl+c thing (archive feature)

if you press ctrl+c while the script is running it wont just stop.
it will first save whatever was made into a backup zip file.
the zip file will be called attendance_tracker_yourname_archive.tar.gz
then it deletes the unfinished folder so things stay clean.

i thought this was pretty cool when i learned about it.

## what you need before running

- linux or any bash terminal
- python3 installed on your computer

## folder structure it creates

attendance_tracker_yourprojectname/
    attendance_checker.py
    Helpers/
        assets.csv
        config.json
    reports/
        reports.log

## how i made this

i learned about mkdir, touch, cat, sed, trap and git
to put this all together for the project bootstrapping lab.
## video walkthrough link
https://drive.google.com/file/d/1etH46C0oB0q61tzWMdHZFV5Z2Qou86C8/view?usp=sharing. 


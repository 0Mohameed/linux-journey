TP1: SE Linux

Setup :

sudo apt update 
sudo apt install tree

Partie 1:Directory tree

1. Create the tree:mkdir -p ~/universite/administration ~/universite/licence/S1 ~/universite/licence/S3/BD ~/universite/licence/S3/SE ~/universite/master
2. Check the result:
cd ~
tree universite
3. Absolute path to SE:
cd ~/universite/licence/S3/SE
pwd
4. Relative path from SE to master:
cd ../../../master
pwd
5. Create the files:
touch ~/universite/fichier1.txt ~/universite/notes.txt
Partie 2:

1.1 ls:
cd ~
ls
cd universite
ls -l
ls -a

1.2 man:
man ls          # q to quit
ls -lh          # human-readable sizes (K, M)
ls -lt          # sort by modification time, newest first
ls -R           # recursive: also lists subdirectories
ls -r           # reverse order
ls --help       # quick summary without the full manual

1.3 date:
date
man date
date +%d/%m/%Y
date +"%Y-%m-%d %H:%M"

1.4 pwd:
pwd

1.5 history:
history
!5
history -c
ls -l
pwd
date
ls -a
cd ..
!4
!!
!1

1.6 Complementary commands:
whoami
df -h

1.7 rmdir:
cd ~/universite
rmdir licence
rmdir licence/S1
rmdir administration
tree



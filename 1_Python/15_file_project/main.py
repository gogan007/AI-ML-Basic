from pathlib import Path
import os

def readfile_folder():
    path = Path('')
    items = list(path.rglob('*'))

    for i, items in enumerate(items):
        print(i+1,":",items)


def createfile():
    try:
        readfile_folder()
        name = input("Enter your file name : ")
        p = Path(name)
        if not p.exists():
            fs = open(p,"w")
            data = input("What you want to write in file.")
            fs.write(data)
            fs.close()
            print("FILE CREATED SUCESSFULLY!!")
        else:
            print(name,"file alredy exits!!")

    except Exception as err:
        print("Exception as ", err)


def readfile():
    try:
        readfile_folder()
        name = input("Enter which file you want to read : ")
        p = Path(name)
        if p.exists and p.is_file:
            with open(p,'r') as fs:
                data = fs.read()
                print(data)
                fs.close()
            print("FILE READ SUCESSFULLY!!")
        else:
            print(name,"is not exits!!")
    except Exception as err:
        print("Exception as ",err)


def updatefile():
    try:
        readfile_folder()
        name = input("Which file you want to update : ")
        p = Path(name)
        if p.exists and p.is_file:
            print("1 --> change the file name.")
            print("2 --> overwrite the file.")
            print("3 --> append content in file.")

            res = int(input("Tell what you want to do : "))

            if res == 1:
                name2 = input("Tell your new name of file : ")
                p2 = Path(name2)
                p.rename(p2)
                print("File rename",name,"-->",name2)

            if res == 2:
                with open(p,'w') as fs:
                    data = input("what you want to write\nthis is overwrite in your file.")
                    fs.write(data)
                    fs.close()
                    print("File overwrite sucessfully!!")
            if res == 3:
                fs = open(p,'a')
                data = input("what you want to append in your file : ")
                fs.write(" " + data)
                fs.close()
                print("Content append sucessfully!!")
        else:
            print(name, " is not exits!!")

    except Exception as err:
        print("Exception as ", err)


def deletefile():
    try:
        readfile_folder()
        name = input("which file you want to delete : ")
        p = Path(name)
        if p.exists() and p.is_file():
            #p.rm(p)
            os.remove(name)
            print("File deleted Sucessfull!!")
        else:
            print(name,"File is not exits!!")
    except Exception as err:
        print("Exception is ",err)



print("1 --> creating a file")
print("2 --> reading a file")
print("3 --> updating a file")
print("4 --> deleting a file")

check = int(input("Enter what you want to do :"))

if check == 1:
    createfile()

if check == 2:
    readfile()

if check == 3:
    updatefile()

if check == 4:
    deletefile()
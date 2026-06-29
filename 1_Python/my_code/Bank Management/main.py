import json
import random
import string
from pathlib import Path

class Bank:

    database = "data.json"
    data = []
    try:
        if Path(database).exists():
            with open(database) as f:
                data = json.loads(f.read())
        else:
            print("No database found!")

    except Exception as e:
        print("Error loading database:", e)

    @staticmethod
    def update():
        try:
            with open(Bank.database, "w") as f:
                f.write(json.dumps(Bank.data))
        except Exception as e:
            print("Error updating database:", e)

    @classmethod
    def generate_account_number(cls):
        id = random.randint(1000000, 9999999)
        # return "".jion(id)
        # return "".join(str(id))
        return int(id)
    
    @classmethod
    def generate_ifsc_code(cls):
        id1 = random.randint(1000, 9999)
        id1 = "BANK" + str(id1)
        return id1

    


    def create_account(self):
        print("************************************************************************************")
        print("Creating a new account...")

        info = {
            "name" : input("Enter your name: "),
            "age" : int(input("Enter your age: ")),
            "email" : input("Enter your email: "),
            "pin" : int(input("Enter a 4-digit pin: ")),
            "account_number" : Bank.generate_account_number(),
            "ifsc_code" : Bank.generate_ifsc_code(),
            "balance" : 0
        }
        if info["age"] < 18  or len(str(info["pin"])) != 4:
            print("Invalid age or pin. Account creation failed.")
        else:
            print("Account created successfully!")

            for i in info:
                print(f"{i}: {info[i]}")
            print("Please note down your account number!")

            Bank.data.append(info)
            Bank.update()
            

    def  deposite_money(self):
        print("************************************************************************************")
        print("Depositing money......")

        ac_no = int(input("Enter your account number : "))
        pin_no = int(input("Enter you pin number : "))

        user_data = [i for i in Bank.data if i['account_number'] == ac_no and i['pin'] == pin_no]
        if user_data == False:
            print("Invalid account number or pin!")

        else:
            print(user_data)
            amount = int(input("How much money do you want to deposite.. : "))
            if amount <= 0:
                print("Please enter a valid amount!")
            else:
                user_data[0]["balance"] += amount
                Bank.update()
                print(amount,"has been deposited successfully!")
                print("Your current balance is -->",user_data[0]["balance"])


    def  withdraw_money(self):
        print("************************************************************************************")
        print("Withdrawing money......")

        ac_no = int(input("Enter your account number : "))
        pin_no = int(input("Enter you pin number : "))

        user_data = [i for i in Bank.data if i['account_number'] == ac_no and i['pin'] == pin_no]
        if user_data == False:
            print("Invalid account number or pin!")

        else:
            print(user_data)
            amount = int(input("How much money do you want to withdraw.. : "))
            if amount > user_data[0]["balance"]:
                print("you have only",user_data[0]["balance"],"in your account!")
            else:
                user_data[0]["balance"] -= amount
                Bank.update()
                print(amount,"has been withdrawn successfully!")
                print("Your current balance is -->",user_data[0]["balance"])


    def detail(self):
        ac_no = int(input("Enter your account number : "))
        pin_no = int(input("Enter you pin number : "))

        user_data = [i for i in Bank.data if i['account_number'] == ac_no and i['pin'] == pin_no]
        if user_data == False:
            print("Invalid account number or pin!")

        else:
            print("Your information are...")
            for i in user_data[0]:
                print(i,"-->",user_data[0][i])


    def update_detail(self):
        ac_no = int(input("Enter your account number : "))
        pin_no = int(input("Enter you pin number : "))

        user_data = [i for i in Bank.data if i['account_number'] == ac_no and i['pin'] == pin_no]
        if user_data == False:
            print("Invalid account number or pin!")

        else:
            print("You can not change AGE,ACCOUNT NUMBER,IFSC CODE,BALANCE..")
            print("Fill the detail for change or leave it if no change..!")

            new_data = {
                "name" : input("Tell your new name or press enter to skip."),
                "email" : input("Tell your new email or press enter to skip."),
                "pin" : input("Tell your new pin or press enter to skip.")
            }

            if new_data["name"] == "":
                new_data["name"] = user_data[0]["name"]
            if new_data["email"] == "":
                new_data["email"] = user_data[0]["email"]
            if new_data["pin"] == "":
                new_data["pin"] = user_data[0]["pin"]

            new_data["age"] = user_data[0]["age"]
            new_data["account_number"] = user_data[0]["account_number"]
            new_data["ifsc_code"] = user_data[0]["ifsc_code"]
            new_data["balance"] = user_data[0]["balance"]

            if type(new_data["pin"]) == str:
                new_data["pin"] = int(new_data["pin"])

            for i in new_data:
                if new_data[i] == user_data[0][i]:
                    continue
                else:
                    user_data[0][i] = new_data[i]

            Bank.update()
            print("Your detail updated successfully..!")


    def delete_account(self):
        ac_no = int(input("Enter your account number : "))
        pin_no = int(input("Enter you pin number : "))

        user_data = [i for i in Bank.data if i['account_number'] == ac_no and i['pin'] == pin_no]
        if user_data == False:
            print("Invalid account number or pin!")

        else:
            check = input("Press y if you want to delete account from bank or press n for don't delete..! : ")

            if check == "n":
                print("Your account is still exits in bank.")
            elif check == "N":
                print("Your account is still exits in bank.")
            else:
                index = Bank.data.index(user_data[0])
                Bank.data.pop(index)
                print("Account deleted successfully..!")
                Bank.update()





user = Bank()

print("1 --> Creating a new account")
print("2 --> Deposit money")
print("3 --> Withdraw money")
print("4 --> Check details")
print("5 --> Update details")
print("6 --> Delete account")

check = int(input("Enter your choice: "))

if check == 1:
    user.create_account()

if check == 2:
    user.deposite_money()

if check == 3:
    user.withdraw_money()

if check == 4:
    user.detail()

if check == 5:
    user.update_detail()

if check == 6:
    user.delete_account()
    
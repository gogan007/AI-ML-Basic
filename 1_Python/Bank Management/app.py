import streamlit as st
import json
import random
from pathlib import Path

# --- Configuration & Styling ---
st.set_page_config(page_title="Bank Management System", page_icon="🏦", layout="centered")

# --- Bank Logic & Database Management ---
class Bank:
    database = "data.json"

    @staticmethod
    def load_data():
        """Loads data from the JSON file."""
        if Path(Bank.database).exists():
            try:
                with open(Bank.database, "r") as f:
                    content = f.read()
                    if content:
                        return json.loads(content)
            except Exception as e:
                st.error(f"Error loading database: {e}")
        return []

    @staticmethod
    def save_data(data):
        """Saves data back to the JSON file."""
        try:
            with open(Bank.database, "w") as f:
                f.write(json.dumps(data, indent=4))
        except Exception as e:
            st.error(f"Error updating database: {e}")

    @classmethod
    def generate_account_number(cls):
        return int(random.randint(1000000, 9999999))
    
    @classmethod
    def generate_ifsc_code(cls):
        return "BANK" + str(random.randint(1000, 9999))

# Load the database once per interaction
bank_data = Bank.load_data()

# --- Sidebar Navigation ---
st.sidebar.title("🏦 Bank Menu")
menu = st.sidebar.radio(
    "Choose an Operation:",
    ["Create Account", "Deposit Money", "Withdraw Money", "Check Details", "Update Details", "Delete Account"]
)

st.title("Bank Management System")
st.markdown("---")

# --- 1. Create Account ---
if menu == "Create Account":
    st.header("Create a New Account")
    with st.form("create_account_form"):
        # value=None keeps the fields empty on load
        name = st.text_input("Enter your name:", value=None)
        age = st.number_input("Enter your age:", min_value=1, step=1, value=None)
        email = st.text_input("Enter your email:", value=None)
        pin = st.text_input("Enter a 4-digit PIN:", type="password", max_chars=4, value=None)
        
        submit = st.form_submit_button("Create Account")

        if submit:
            if not name or not age or not email or not pin:
                st.warning("Please fill in all the fields before submitting.")
            elif age < 18 or len(pin) != 4 or not pin.isdigit():
                st.error("Invalid age (must be 18+) or PIN (must be exactly 4 digits). Account creation failed.")
            else:
                new_account = {
                    "name": name,
                    "age": age,
                    "email": email,
                    "pin": int(pin),
                    "account_number": Bank.generate_account_number(),
                    "ifsc_code": Bank.generate_ifsc_code(),
                    "balance": 0
                }
                bank_data.append(new_account)
                Bank.save_data(bank_data)
                
                st.success("Account created successfully!")
                st.info("Please note down your Account Number and IFSC Code!")
                st.json(new_account)

# --- 2. Deposit Money ---
elif menu == "Deposit Money":
    st.header("Deposit Money")
    with st.form("deposit_form"):
        ac_no = st.number_input("Enter your Account Number:", min_value=0, step=1, value=None)
        pin_no = st.text_input("Enter your PIN:", type="password", value=None)
        amount = st.number_input("Amount to deposit:", min_value=1, step=100, value=None)
        
        submit = st.form_submit_button("Deposit")
        
        if submit:
            if ac_no is None or pin_no is None or amount is None:
                st.warning("Please fill in all the fields before submitting.")
            else:
                user = next((i for i in bank_data if i['account_number'] == ac_no and i['pin'] == int(pin_no)), None)
                if not user:
                    st.error("Invalid Account Number or PIN!")
                else:
                    user["balance"] += amount
                    Bank.save_data(bank_data)
                    st.success(f"₹{amount} has been deposited successfully!")
                    st.info(f"Your current balance is: ₹{user['balance']}")

# --- 3. Withdraw Money ---
elif menu == "Withdraw Money":
    st.header("Withdraw Money")
    with st.form("withdraw_form"):
        ac_no = st.number_input("Enter your Account Number:", min_value=0, step=1, value=None)
        pin_no = st.text_input("Enter your PIN:", type="password", value=None)
        amount = st.number_input("Amount to withdraw:", min_value=1, step=100, value=None)
        
        submit = st.form_submit_button("Withdraw")
        
        if submit:
            if ac_no is None or pin_no is None or amount is None:
                st.warning("Please fill in all the fields before submitting.")
            else:
                user = next((i for i in bank_data if i['account_number'] == ac_no and i['pin'] == int(pin_no)), None)
                if not user:
                    st.error("Invalid Account Number or PIN!")
                elif amount > user["balance"]:
                    st.error(f"Insufficient funds! You only have ₹{user['balance']} in your account.")
                else:
                    user["balance"] -= amount
                    Bank.save_data(bank_data)
                    st.success(f"₹{amount} has been withdrawn successfully!")
                    st.info(f"Your current balance is: ₹{user['balance']}")

# --- 4. Check Details ---
elif menu == "Check Details":
    st.header("Account Information")
    with st.form("details_form"):
        ac_no = st.number_input("Enter your Account Number:", min_value=0, step=1, value=None)
        pin_no = st.text_input("Enter your PIN:", type="password", value=None)
        
        submit = st.form_submit_button("Fetch Details")
        
        if submit:
            if ac_no is None or pin_no is None:
                st.warning("Please enter your Account Number and PIN.")
            else:
                user = next((i for i in bank_data if i['account_number'] == ac_no and i['pin'] == int(pin_no)), None)
                if not user:
                    st.error("Invalid Account Number or PIN!")
                else:
                    st.success("Details fetched successfully!")
                    st.json(user)

# --- 5. Update Details ---
elif menu == "Update Details":
    st.header("Update Account Details")
    st.warning("Note: You cannot change Age, Account Number, IFSC Code, or Balance.")
    
    with st.form("update_form"):
        ac_no = st.number_input("Enter your Account Number to verify:", min_value=0, step=1, value=None)
        pin_no = st.text_input("Enter your current PIN to verify:", type="password", value=None)
        
        st.markdown("### New Information (Leave blank if no change)")
        new_name = st.text_input("New Name:", value=None)
        new_email = st.text_input("New Email:", value=None)
        new_pin = st.text_input("New 4-Digit PIN:", type="password", max_chars=4, value=None)
        
        submit = st.form_submit_button("Update Details")
        
        if submit:
            if ac_no is None or pin_no is None:
                st.warning("Please enter your Account Number and current PIN to verify your identity.")
            else:
                user = next((i for i in bank_data if i['account_number'] == ac_no and i['pin'] == int(pin_no)), None)
                if not user:
                    st.error("Invalid Account Number or PIN!")
                else:
                    # Update only provided fields
                    if new_name:
                        user["name"] = new_name
                    if new_email:
                        user["email"] = new_email
                    if new_pin:
                        if len(new_pin) == 4 and new_pin.isdigit():
                            user["pin"] = int(new_pin)
                        else:
                            st.error("New PIN must be exactly 4 digits. PIN was not updated.")
                    
                    Bank.save_data(bank_data)
                    st.success("Your details were updated successfully!")
                    st.json(user)

# --- 6. Delete Account ---
elif menu == "Delete Account":
    st.header("Close Account")
    with st.form("delete_form"):
        ac_no = st.number_input("Enter your Account Number:", min_value=0, step=1, value=None)
        pin_no = st.text_input("Enter your PIN:", type="password", value=None)
        confirm = st.checkbox("I confirm that I want to permanently delete my account.")
        
        submit = st.form_submit_button("Delete Account", type="primary")
        
        if submit:
            if ac_no is None or pin_no is None:
                st.warning("Please enter your Account Number and PIN.")
            else:
                user = next((i for i in bank_data if i['account_number'] == ac_no and i['pin'] == int(pin_no)), None)
                if not user:
                    st.error("Invalid Account Number or PIN!")
                elif not confirm:
                    st.warning("Please check the confirmation box to proceed with deletion.")
                else:
                    bank_data.remove(user)
                    Bank.save_data(bank_data)
                    st.success("Account deleted successfully!")
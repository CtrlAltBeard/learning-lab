import tkinter as tk
from tkinter import ttk, messagebox
import requests

# --- Currency Converter Functions ---
SUPPORTED_CURRENCIES = [
    "USD", "EUR", "GBP", "JPY", "AUD", "CAD", "CHF", "CNY", "SEK", "NZD",
    "MXN", "SGD", "HKD", "NOK", "KRW", "TRY", "INR", "BRL", "ZAR", "RUB",
    "THB", "IDR", "PHP", "MYR", "HUF", "CZK", "PLN", "DKK", "ISK", "HRK",
    "RON", "BGN", "ILS"
]

def convert_currency():
    try:
        amount = float(amount_entry.get())
        from_currency = from_currency_var.get()
        to_currency = to_currency_var.get()

        response = requests.get(f"https://api.frankfurter.app/latest?from={from_currency}&to={to_currency}")
        data = response.json()
        rate = data["rates"][to_currency]
        result = amount * rate
        currency_result_label.config(text=f"{amount} {from_currency} = {result:.2f} {to_currency}")
    except Exception as e:
        messagebox.showerror("Error", f"Failed to convert: {e}")

# --- Calculator Functions ---
def calculate():
    try:
        num1 = float(num1_entry.get())
        num2 = float(num2_entry.get())
        op = op_var.get()

        if op == "+":
            result = num1 + num2
        elif op == "-":
            result = num1 - num2
        elif op == "*":
            result = num1 * num2
        elif op == "/":
            if num2 == 0:
                messagebox.showerror("Error", "Division by zero!")
                return
            result = num1 / num2
        elif op == "**":
            result = num1 ** num2
        elif op == "%":
            result = num1 % num2
        else:
            messagebox.showerror("Error", "Invalid operator!")
            return

        calculator_result_label.config(text=f"Result: {result}")
    except Exception as e:
        messagebox.showerror("Error", f"Invalid input: {e}")

# --- Unit Converter Functions ---
def convert_unit():
    try:
        value = float(unit_value_entry.get())
        from_unit = unit_from_var.get()
        to_unit = unit_to_var.get()

        # Length conversions
        if from_unit == "km" and to_unit == "miles":
            result = value * 0.621371
        elif from_unit == "miles" and to_unit == "km":
            result = value / 0.621371
        elif from_unit == "meters" and to_unit == "feet":
            result = value * 3.28084
        elif from_unit == "feet" and to_unit == "meters":
            result = value / 3.28084
        # Add more unit conversions here...
        else:
            messagebox.showerror("Error", "Conversion not supported yet!")
            return

        unit_result_label.config(text=f"{value} {from_unit} = {result:.2f} {to_unit}")
    except Exception as e:
        messagebox.showerror("Error", f"Invalid input: {e}")

# --- GUI Setup ---
root = tk.Tk()
root.title("Multi-Tool")

# Create a notebook (tabs)
notebook = ttk.Notebook(root)
notebook.pack(pady=10, expand=True, fill="both")

# --- Calculator Tab ---
calculator_frame = ttk.Frame(notebook, padding=10)
notebook.add(calculator_frame, text="Calculator")

tk.Label(calculator_frame, text="Num1:").grid(row=0, column=0, sticky="w")
num1_entry = tk.Entry(calculator_frame)
num1_entry.grid(row=0, column=1)

tk.Label(calculator_frame, text="Operator:").grid(row=1, column=0, sticky="w")
op_var = tk.StringVar(value="+")
op_menu = tk.OptionMenu(calculator_frame, op_var, "+", "-", "*", "/", "**", "%")
op_menu.grid(row=1, column=1)

tk.Label(calculator_frame, text="Num2:").grid(row=2, column=0, sticky="w")
num2_entry = tk.Entry(calculator_frame)
num2_entry.grid(row=2, column=1)

tk.Button(calculator_frame, text="Calculate", command=calculate).grid(row=3, column=0, columnspan=2, pady=5)
calculator_result_label = tk.Label(calculator_frame, text="Result: ")
calculator_result_label.grid(row=4, column=0, columnspan=2)

# --- Unit Converter Tab ---
unit_frame = ttk.Frame(notebook, padding=10)
notebook.add(unit_frame, text="Unit Converter")

tk.Label(unit_frame, text="Value:").grid(row=0, column=0, sticky="w")
unit_value_entry = tk.Entry(unit_frame)
unit_value_entry.grid(row=0, column=1)

tk.Label(unit_frame, text="From:").grid(row=1, column=0, sticky="w")
unit_from_var = tk.StringVar(value="km")
unit_from_menu = tk.OptionMenu(unit_frame, unit_from_var, "km", "miles", "meters", "feet")
unit_from_menu.grid(row=1, column=1)

tk.Label(unit_frame, text="To:").grid(row=2, column=0, sticky="w")
unit_to_var = tk.StringVar(value="miles")
unit_to_menu = tk.OptionMenu(unit_frame, unit_to_var, "km", "miles", "meters", "feet")
unit_to_menu.grid(row=2, column=1)

tk.Button(unit_frame, text="Convert", command=convert_unit).grid(row=3, column=0, columnspan=2, pady=5)
unit_result_label = tk.Label(unit_frame, text="Result: ")
unit_result_label.grid(row=4, column=0, columnspan=2)

# --- Currency Converter Tab ---
currency_frame = ttk.Frame(notebook, padding=10)
notebook.add(currency_frame, text="Currency Converter")

tk.Label(currency_frame, text="Amount:").grid(row=0, column=0, sticky="w")
amount_entry = tk.Entry(currency_frame)
amount_entry.grid(row=0, column=1)

tk.Label(currency_frame, text="From:").grid(row=1, column=0, sticky="w")
from_currency_var = tk.StringVar(value="USD")
from_currency_menu = tk.OptionMenu(currency_frame, from_currency_var, *SUPPORTED_CURRENCIES)
from_currency_menu.grid(row=1, column=1)

tk.Label(currency_frame, text="To:").grid(row=2, column=0, sticky="w")
to_currency_var = tk.StringVar(value="EUR")
to_currency_menu = tk.OptionMenu(currency_frame, to_currency_var, *SUPPORTED_CURRENCIES)
to_currency_menu.grid(row=2, column=1)

tk.Button(currency_frame, text="Convert", command=convert_currency).grid(row=3, column=0, columnspan=2, pady=5)
currency_result_label = tk.Label(currency_frame, text="Result: ")
currency_result_label.grid(row=4, column=0, columnspan=2)

# Run the GUI
root.mainloop()

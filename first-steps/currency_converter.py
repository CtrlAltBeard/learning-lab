import os
import requests

SUPPORTED_CURRENCIES = [
    "USD", "EUR", "GBP", "JPY", "AUD", "CAD", "CHF", "CNY", "SEK", "NZD",
    "MXN", "SGD", "HKD", "NOK", "KRW", "TRY", "INR", "BRL", "ZAR", "RUB",
    "THB", "IDR", "PHP", "MYR", "HUF", "CZK", "PLN", "DKK", "ISK", "HRK",
    "RON", "BGN", "ILS"
]

def convert_currency(amount, from_currency, to_currency):
    try:
        response = requests.get(f"https://api.frankfurter.app/latest?from={from_currency}&to={to_currency}")
        data = response.json()
        if "error" in data:
            print(f"Error: {data['error']}")
            return None
        rate = data["rates"][to_currency]
        result = amount * rate
        return result
    except Exception as e:
        print(f"Error: {e}")
        return None

print("Currency Converter. Type 'q' to quit at any time.")
print("Example: Enter amount: 100, From: USD, To: EUR")

while True:

    # User input for amount
    amount_input = input("Enter amount (or 'q' to quit): ")
    if amount_input.lower() == "q":
        break
    elif not amount_input:
        print("Error: Amount cannot be empty.")
    continue
    amount = float(amount_input)

    # Loop for from_currency
    while True:
        from_currency = input("From currency (e.g., USD): ").upper()
        if from_currency == "Q":
            exit()
        if from_currency in SUPPORTED_CURRENCIES:
            break
        else:
            print(f"Error: '{from_currency}' is not supported.")
            print(f"Supported currencies: {', '.join(SUPPORTED_CURRENCIES)}")

    # Loop for to_currency
    while True:
        to_currency = input("To currency (e.g., EUR): ").upper()
        if to_currency == "Q":
            exit()
        if to_currency in SUPPORTED_CURRENCIES:
            break
        else:
            print(f"Error: '{to_currency}' is not supported.")
            print(f"Supported currencies: {', '.join(SUPPORTED_CURRENCIES)}")

    # Convert and print
    result = convert_currency(amount, from_currency, to_currency)
    print("Fetching exchange rates...")
    response = requests.get(f"https://api.frankfurter.app/latest?from={from_currency}&to={to_currency}")
    if result is not None:
    print(f"{amount} {from_currency} = {result:.2f} {to_currency}")

    # Offer another conversion
    another = input("Convert another? (y/n): ").lower()
    if another != "y":
        break

import random
import sys
import mysql.connector

sys.stdout.reconfigure(encoding="utf-8")

conn = mysql.connector.connect(
    host="127.0.0.1", port=3310, user="root", password="LocalRoot_2026!", database="energy_db", charset="utf8mb4"
)
cursor = conn.cursor()

while True:
    print("\n1. Log energy usage & calculate cost\n2. Search logs by city\n3. Add appliance\n4. Update appliance wattage\n5. Delete appliance\n6. Exit")
    choice = input("Choose (1-6): ")

    try:
        if choice == "1":
            cursor.execute("SELECT c.city_id, c.city_name, g.zone_name FROM cities c JOIN grid_zones g ON c.zone_id = g.zone_id")
            cities = cursor.fetchall()
            for c in cities:
                print(c[0], c[1], c[2])
            city_id = int(input("City ID: "))
            zone = [c[2] for c in cities if c[0] == city_id][0]

            cursor.execute("SELECT appliance_id, appliance_name, avg_wattage FROM appliances")
            appliances = cursor.fetchall()
            for a in appliances:
                print(a[0], a[1], f"{a[2]}W")
            app_id = int(input("Appliance ID: "))
            watt = [a[2] for a in appliances if a[0] == app_id][0]
            hours = float(input("Hours: "))

            kwh = round((watt * hours) / 1000, 2)
            price = round((45.0 if zone == "SE1" else 115.0) + random.uniform(-15.0, 45.0), 2)
            cost = round((kwh * price) / 100, 2)

            cursor.execute("INSERT INTO energy_logs (log_date, energy_kwh, city_id, appliance_id) VALUES (NOW(), %s, %s, %s)", (kwh, city_id, app_id))
            conn.commit()
            print(f"Saved! {kwh} kWh | {price} öre/kWh | {cost} SEK")

        elif choice == "2":
            city = input("City: ")
            cursor.execute("SELECT e.log_date, a.appliance_name, e.energy_kwh FROM energy_logs e JOIN cities c ON e.city_id = c.city_id JOIN appliances a ON e.appliance_id = a.appliance_id WHERE c.city_name = %s", (city,))
            rows = cursor.fetchall()
            if not rows:
                print("Error: A correct city wasn't inputted.")
            for r in rows:
                print(r[0], r[1], f"{r[2]} kWh")

        elif choice == "3":
            name = input("Appliance name: ")
            watt = int(input("Wattage: "))
            category = input("Category: ")
            cursor.execute("INSERT INTO appliances (appliance_name, avg_wattage, category) VALUES (%s, %s, %s)", (name, watt, category))
            conn.commit()
            print("Added!")

        elif choice == "4":
            cursor.execute("SELECT appliance_id, appliance_name, avg_wattage FROM appliances")
            for a in cursor.fetchall():
                print(a[0], a[1], f"{a[2]}W")
            app_id = int(input("Appliance ID: "))
            new_watt = int(input("New wattage: "))
            cursor.execute("UPDATE appliances SET avg_wattage = %s WHERE appliance_id = %s", (new_watt, app_id))
            conn.commit()
            if cursor.rowcount == 0:
                print("Error: A correct ID wasn't inputted.")
            else:
                print("Updated!")

        elif choice == "5":
            cursor.execute("SELECT appliance_id, appliance_name FROM appliances")
            for a in cursor.fetchall():
                print(a[0], a[1])
            try:
                cursor.execute("DELETE FROM appliances WHERE appliance_id = %s", (int(input("Appliance ID to delete: ")),))
                conn.commit()
                if cursor.rowcount == 0:
                    print("Error: A correct ID wasn't inputted.")
                else:
                    print("Deleted!")
            except mysql.connector.Error:
                print("Cannot delete, appliance is used in logs.")

        elif choice == "6":
            break

        else:
            print("Error: Invalid choice, please choose 1-6.")

    except (ValueError, IndexError):
        print("Error: A correct ID wasn't inputted.")

cursor.close()
conn.close()

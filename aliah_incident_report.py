print(" === STUDENT INCIDENT REPORT MANAGEMENT SYSTEM ===")
print("1. Submit a new report.")
print("2. Review all submitted reports.")
print("3. Update the status of a selected report.")
print("4. Count reports by status.")
print("5. Exit the program.")

reports = []

def main():
    choice = input("Enter your choice: ")

    if choice == "1":
        submit()
    elif choice == "2":
        review()
    elif choice == "3":
        update()
    elif choice == "4":
        count()
    elif choice == "5":
        exit()
    else:
        print("Invalid choice. Try again.")
        main()

def submit():
    name = input("Enter reporter name: ")

    while True:
        type1 = input("Enter incident type (lost id / room issue / lab equipment damage / bullying): ")
        if type1 in ["lost id", "room issue", "lab equipment damage", "bullying"]:
            break
        print("Invalid input")

    while True:
        prio = input("Enter priority (low / medium / high): ")
        if prio in ["low", "medium", "high"]:
            break
        print("Invalid input")

    incident = input("Enter incident description: ")

    while True:
        evidence = input("Is there evidence attached? (yes/no): ")
        if evidence in ["yes", "no"]:
            break
        print("Invalid input")

    report = {
        "name": name,
        "type": type1,
        "priority": prio,
        "incident": incident,
        "evidence": evidence,
        "status": "For Review"
    }
    reports.append(report)
    print("Report submitted successfully!")

main()

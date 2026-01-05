import tkinter as tk
from tkinter import messagebox

# -------------------- Logic Function --------------------
def calculate_result():
    try:
        name = entry_name.get().strip()

        if name == "":
            messagebox.showwarning("Input Error", "Please enter student name")
            return

        marks = [
            int(entry_m1.get()),
            int(entry_m2.get()),
            int(entry_m3.get()),
            int(entry_m4.get()),
            int(entry_m5.get())
        ]

        for m in marks:
            if m < 0 or m > 100:
                messagebox.showerror("Invalid Marks", "Marks must be between 0 and 100")
                return

        total = sum(marks)
        percentage = total / len(marks)

        if percentage >= 80:
            grade = "A"
            result = "PASS"
        elif percentage >= 60:
            grade = "B"
            result = "PASS"
        elif percentage >= 40:
            grade = "C"
            result = "PASS"
        else:
            grade = "F"
            result = "FAIL"

        result_label.config(
            text=f"""
Student Name : {name}
---------------------------
Total Marks : {total}
Percentage  : {percentage:.2f} %
Grade       : {grade}
Result      : {result}
"""
        )

    except ValueError:
        messagebox.showerror("Input Error", "Please enter valid numeric marks")


# -------------------- UI Design --------------------
root = tk.Tk()
root.title("Student Result Analyzer")
root.geometry("420x520")
root.resizable(False, False)

# Title
tk.Label(
    root,
    text="STUDENT RESULT ANALYZER",
    font=("Arial", 16, "bold"),
    fg="blue"
).pack(pady=10)

# Student Name
tk.Label(root, text="Student Name").pack()
entry_name = tk.Entry(root, width=30)
entry_name.pack(pady=5)

# Marks Inputs
def create_mark(label_text):
    tk.Label(root, text=label_text).pack()
    entry = tk.Entry(root, width=20)
    entry.pack(pady=3)
    return entry

entry_m1 = create_mark("Subject 1 Marks")
entry_m2 = create_mark("Subject 2 Marks")
entry_m3 = create_mark("Subject 3 Marks")
entry_m4 = create_mark("Subject 4 Marks")
entry_m5 = create_mark("Subject 5 Marks")

# Button
tk.Button(
    root,
    text="Calculate Result",
    command=calculate_result,
    bg="green",
    fg="white",
    font=("Arial", 11, "bold"),
    width=20
).pack(pady=15)

# Result Display
result_label = tk.Label(
    root,
    text="",
    font=("Arial", 11),
    fg="black",
    justify="left"
)
result_label.pack(pady=10)

# Footer
tk.Label(
    root,
    text="Mini Project | Python + Tkinter",
    font=("Arial", 9),
    fg="gray"
).pack(side="bottom", pady=5)

root.mainloop()

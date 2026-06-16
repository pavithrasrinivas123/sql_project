import mysql.connector
mydb=mysql.connector.connect(host="localhost",user="1si22ad032",password="pt143",database="dbms_project")
mycursor=mydb.cursor()
mydb.commit()
mydb.close()

print("connection succesful")



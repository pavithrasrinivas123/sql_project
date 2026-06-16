import streamlit as st
from create import create
from read import read
from update import update
from delete import delete
from Command_Prompt import command
import logging
logging.basicConfig(level=logging.ERROR)

# Streamlit Navigation
st.title("Car Rental Management System")

menu = ["Create", "Read", "Update", "Delete", "SQL Prompt"]
choice = st.sidebar.selectbox("Menu", menu)

if choice == "Create":
    st.subheader("Add Data")
    create()

elif choice == "Read":
    st.subheader("View Data")
    read()

elif choice == "Update":
    st.subheader("Update Data")
    update()

elif choice == "Delete":
    st.subheader("Delete Data")
    delete()

elif choice == "SQL Prompt":
    st.subheader("Execute SQL Queries")
    command()

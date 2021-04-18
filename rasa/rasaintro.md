Title: It's all about Rasa: the opensource Chatbot framework!
Date: 2020-01-19
Category: ChatBot
Tags: chatbot, NLP

[TOC]

<!-- ![Image from Analytics Vidhya]({attach}img001/one.jfif) -->
<img align="center" src="rasa/rasaintro_header.png" >

Rasa Open Source is a machine learning framework for automated text and voice-based conversations. Rasa X is a tool that helps you build, improve, and deploy AI Assistants that are powered by the Rasa Open Source framework.

## Getting start:

NLU understands the user’s message based on the previous training data been provided:

<img align="left" src="rasa/rasaintro_middle.png" >
**Intent classification:** Interpreting meaning based on predefined intents (Example: “Please send the confirmation to mhm@example.com” is a send_confirmation intent with 93% confidence).
**Entity extraction:** Recognizing structured data (Example: mhm@example.com is an email).

Core decides what happens next in this conversation. Its machine learning-based dialogue management predicts the next best action based on the input from NLU, the conversation history, and your training data. (Example: Core has the confidence of 87% that ask_primary_change is the next best action to confirm with the user if they want to change their primary contact information.)

<img align="center" src="rasa/rasaintro_end.png" >

Official documentation: rasa.com/docs/rasa/user-guide/rasa-tutorial/

GitHub repo: github.com/RasaHQ/rasa

YouTube Channel: youtube.com/channel/UCJ0V6493mLvqdiVwOKWBODQ

## Creating project:

Create a virtual environment:
`python -m venv — system-site-packages ./venv`

Activate the virtual environment:
`.\venv\Scripts\activate`

Install rasa x:
`pip install rasa-x — extra-index-url https://pypi.rasa.com/simple`

Create an initial project on rasa:
`rasa init — no-prompt`

Train your bot:
`rasa train`

Run project:
`rasa shell` (for rasa)
`rasa x` (for rasa x)

This will work for all Mac, Windows, and Linux systems.
Now you are ready to play with your own chatbot! 
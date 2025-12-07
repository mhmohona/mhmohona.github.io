---
title: "It's all about Rasa: the opensource Chatbot framework!"
date: "2020-01-19"
tags: [chatbot, nlp]
description: "Rasa Open Source is a machine learning framework for automated text and voice-based conversations. Rasa X is a tool that helps you build, improve, and deploy AI Assistants that are powered by the Rasa Open Source framework."
cover: "/images/rasa/rasaintro_header.png"
---

![Image from Analytics Vidhya](/images/rasa/rasaintro_header.png)

Rasa Open Source is a machine learning framework for automated text and voice-based conversations. Rasa X is a tool that helps you build, improve, and deploy AI Assistants that are powered by the Rasa Open Source framework.

## Getting start:

NLU understands the user's message based on the previous training data been provided:

![Rasa Middle](/images/rasa/rasaintro_middle.png)

**Intent classification:** Interpreting meaning based on predefined intents (Example: "Please send the confirmation to mhm@example.com" is a send_confirmation intent with 93% confidence).

**Entity extraction:** Recognizing structured data (Example: mhm@example.com is an email).

Core decides what happens next in this conversation. Its machine learning-based dialogue management predicts the next best action based on the input from NLU, the conversation history, and your training data. (Example: Core has the confidence of 87% that ask_primary_change is the next best action to confirm with the user if they want to change their primary contact information.)

![Rasa End](/images/rasa/rasaintro_end.png)

For more details, you can check:

- [Official documentation](https://rasa.com/docs/)
- [GitHub repo](https://github.com/RasaHQ/rasa) and
- [YouTube Channel](https://www.youtube.com/channel/UCJ0V6493mLvqdiVwOKWBODQ)

## Creating project:

Create a virtual environment (For Windows):

```bash
python -m venv — system-site-packages ./venv
```

Activate the virtual environment:

```bash
.\venv\Scripts\activate
```

Install rasa:

```bash
pip install rasa
```

Create an initial project on rasa:

```bash
rasa init
```

This command will create following files:

It creates the following files:

```
.
├── actions.py
├── config.yml (Configuration of your NLU and Core models)
├── credentials.yml
├── data
│   ├── nlu.yml (NLU training data)
│   └── stories.yml (stories)
├── domain.yml (assistant's domain)
├── endpoints.yml
├── models
│   └── <timestamp>.tar.gz
```

Train your bot:

```bash
rasa train
```

Run project:

```bash
rasa run actions
```

Now you are ready to play with your own chatbot!

# Zikr-ul-Quran — Playlist Management System (DSA Project)

## Brief One Line Summary

A full-stack Quran playlist management system where a custom **Doubly Linked List** is used as the core data structure for playlist operations.

---

## Overview

Zikr-ul-Quran is a **Semester-03 Data Structures & Algorithms Final Project** developed to apply DSA concepts in a real-world, production-style application.

Instead of a console-based demo, this project implements a **full-stack system** where playlist management logic is powered by a **custom in-memory Doubly Linked List**, integrated with a persistent MySQL database and a modern web interface.

---

## Problem Statement

Traditional DSA projects often fail to demonstrate how data structures operate in real applications. The challenge was to design a system where a data structure is not only implemented but actively drives system behavior.

This project solves that problem by:

* Managing Quran playlists using a Linked List
* Allowing ordered playback and navigation
* Integrating in-memory DSA operations with persistent storage

---

## Dataset

* Quran Surah metadata stored in MySQL
* Playlist and user data persisted in the database
* Audio files (Arabic, Urdu, English) are referenced but excluded from this repository due to size constraints

> ⚠️ **Audio Files Notice:**  
> Due to GitHub file size limitations, audio recitation files are not included in this repository.  
> To run the project locally, add audio files in:
> `backend/zikr-backend/src/main/resources/static/audio/{arabic|urdu|english}`

---

## Tools & Technologies

### Backend

* Java
* Spring Boot
* Spring Data JPA
* MySQL

### Frontend

* React
* TypeScript
* CSS

### Core DSA

* Custom Doubly Linked List (PlaylistLinkedList)

---

## Methods

* Controller → Service → Repository architecture
* Custom in-memory Doubly Linked List for playlists
* Load playlist from DB → convert to Linked List
* Perform insert, delete, reorder, traversal
* Persist updated order back to database

---

## Key Insights

* Data Structures are most powerful when integrated with real systems
* Linked Lists excel at ordered, dynamic collections
* In-memory processing combined with persistence improves performance
* Clean architecture simplifies scaling and maintenance

---

## Dashboard / Model / Output

A complete video walkthrough of the system is available here:

🔗 **Full Project Demo (LinkedIn):**
[Click to see](https://www.linkedin.com/posts/anasqadri-dev_datastructures-linkedlist-dsa-activity-7416095477697347584-nNUk?utm_source=share&utm_medium=member_desktop&rcm=ACoAAE8RRcQBtsTyiGac-frD3FMvzvM_sHqzdk8)

The video demonstrates:

* User authentication
* Playlist creation & management
* Linked List-powered navigation
* Audio playback workflow
* Full frontend & backend interaction

---

## How to Run This Project

### Prerequisites

* Java 17+
* Node.js
* MySQL

### Steps

1. Clone the repository
2. Import `database/qiraat_app.sql` into MySQL
3. Configure DB credentials in `application.properties`
4. Add audio files locally (not included)
5. Run Spring Boot backend
6. Start React frontend

---

## Results & Conclusion

This project successfully demonstrates how **core DSA concepts power real-world applications**. The Linked List is not theoretical — it directly controls playlist behavior, navigation, and ordering.

---

## Future Work

* Deploy backend & frontend
* Cloud storage for audio files
* Mobile application
* Additional DSA optimizations
* Offline playlist support

---

## Author & Contact

**Muhammad Anas Qadri**
*BS Software Engineering — Sukkur IBA University*
- 📧 Email: *anasqadri.dev@outlook.com*
- 🔗 LinkedIn: *[Muhammad Anas Qadri](https://www.linkedin.com/in/anasqadri-dev/)*
- 🔗 X (Twitter): *[Muhammad Anas Qadri](https://x.com/anasqadri_dev/)*
- 🗂️ GitHub: *[anasqadri-dev](https://github.com/anasqadri-dev/)*

### Contributors

- Ghulam Mustafa
- Shaheer Ahmed Siddiqui
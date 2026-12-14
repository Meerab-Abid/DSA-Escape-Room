# DSA Escape Room — Organized Java Project

**Institution:** Hyderabad Institute for Technology and Management Sciences (HITMS)  
**Department:** Computer Sciences and Related Studies  
**Section / Batch:** BSCS Alpha / 25  
**Team Members:** Farina (25BSCS006), Memoona (25BSCS008), Meerab (25BSCS013)

## Project structure

```text
DSAEscapeRoom-Organized/
├── src/
│   ├── dsa/       # Core data structures, algorithms and question model
│   │   ├── DSAEngine.java
│   │   └── Question.java
│   ├── gui/       # Claymorphism visual components and UI styling
│   │   └── ClayUI.java
│   ├── audio/     # Background music and sound effects
│   │   └── SoundEngine.java
│   └── app/       # Main application; connects DSA, GUI and audio
│       └── DSAEscapeRoom.java
├── assets/        # Reserved for optional external media assets
├── build/         # Compiled .class files (created automatically)
├── .vscode/       # VS Code project settings
├── run.bat        # Windows launcher
├── run.sh         # Linux/macOS launcher
├── README.md
└── .gitignore
```

## How the parts connect

- **DSA layer:** `DSAEngine` provides the room content, data-structure/algorithm logic and question flow. `Question` is the question data model.
- **GUI layer:** `ClayUI` provides reusable claymorphism components, cards, buttons, backgrounds and progress visuals.
- **Audio layer:** `SoundEngine` provides background music and interaction sound effects.
- **Integration layer:** `DSAEscapeRoom` is the main Swing application. It uses the DSA engine, displays the GUI components and controls the audio.

The source files are kept in separate folders for clarity. They intentionally remain in Java's default package to preserve the supplied source code and avoid changing class/package references. The launch scripts compile all layers together and run the integrated application.

## Run on Windows

1. Install JDK 17 or newer.
2. Extract the ZIP.
3. Open this project folder.
4. Double-click `run.bat`.

## Run on Linux/macOS

```bash
chmod +x run.sh
./run.sh
```

## Run from VS Code

Open the `DSAEscapeRoom-Organized` folder in VS Code. Use the integrated terminal and run `run.bat` on Windows or `./run.sh` on Linux/macOS.

## Important submission note

Submit the **entire `DSAEscapeRoom-Organized` folder**, not only one source folder. The integration application needs the DSA, GUI and audio source files together. The `build` folder is generated automatically and does not need to be submitted.

@echo off
setlocal EnableDelayedExpansion
title WikiBatch - The Free Encyclopedia

:: ============================================================
::  WikiBatch - A Wikipedia-style Encyclopedia in Batch
:: ============================================================

:MAIN_MENU
cls
echo.
echo  ===========================================================
echo   W I K I B A T C H  -  The Free Batch Encyclopedia
echo  ===========================================================
echo   Welcome to WikiBatch, the encyclopedia that anyone can
echo   read (but nobody can edit, because it's a .bat file).
echo  ===========================================================
echo.
echo   MAIN MENU
echo   ---------
echo   [1] Search an Article
echo   [2] Browse by Category
echo   [3] Random Article
echo   [4] About WikiBatch
echo   [5] Exit
echo.
set /p CHOICE="  Enter your choice: "

if "%CHOICE%"=="1" goto SEARCH
if "%CHOICE%"=="2" goto CATEGORIES
if "%CHOICE%"=="3" goto RANDOM_ARTICLE
if "%CHOICE%"=="4" goto ABOUT
if "%CHOICE%"=="5" goto EXIT
goto MAIN_MENU


:: ============================================================
::  SEARCH
:: ============================================================
:SEARCH
cls
echo.
echo  ===========================================================
echo   WIKIBATCH SEARCH
echo  ===========================================================
echo.
set /p QUERY="  Enter search term: "

:: Convert to lowercase-ish by checking keywords
echo !QUERY! | findstr /i "sun moon earth" >nul && goto SPACE_RESULTS
echo !QUERY! | findstr /i "computer internet technology" >nul && goto TECH_RESULTS
echo !QUERY! | findstr /i "history war ancient" >nul && goto HISTORY_RESULTS
echo !QUERY! | findstr /i "python java programming code" >nul && goto PROGRAMMING_RESULTS
echo !QUERY! | findstr /i "dog cat animal" >nul && goto ANIMALS_RESULTS

echo.
echo  No results found for "!QUERY!".
echo  Try: sun, moon, earth, computer, internet, history, python, dog, cat
echo.
pause
goto MAIN_MENU

:SPACE_RESULTS
echo.
echo  Results for "!QUERY!":
echo  ----------------------
echo   * The Sun         - Article
echo   * The Moon        - Article
echo   * Planet Earth    - Article
echo   * Solar System    - Article
echo.
echo  [1] The Sun   [2] The Moon   [3] Planet Earth   [4] Solar System
echo  [0] Back
echo.
set /p SCHOICE="  Choose: "
if "%SCHOICE%"=="1" goto ART_SUN
if "%SCHOICE%"=="2" goto ART_MOON
if "%SCHOICE%"=="3" goto ART_EARTH
if "%SCHOICE%"=="4" goto ART_SOLAR
goto MAIN_MENU

:TECH_RESULTS
echo.
echo  Results for "!QUERY!":
echo  ----------------------
echo   * Computer        - Article
echo   * The Internet    - Article
echo   * Technology      - Article
echo.
echo  [1] Computer   [2] The Internet   [3] Technology   [0] Back
echo.
set /p SCHOICE="  Choose: "
if "%SCHOICE%"=="1" goto ART_COMPUTER
if "%SCHOICE%"=="2" goto ART_INTERNET
if "%SCHOICE%"=="3" goto ART_TECHNOLOGY
goto MAIN_MENU

:HISTORY_RESULTS
echo.
echo  Results for "!QUERY!":
echo  ----------------------
echo   * Ancient Rome    - Article
echo   * World War II    - Article
echo   * History         - Article
echo.
echo  [1] Ancient Rome   [2] World War II   [3] History   [0] Back
echo.
set /p SCHOICE="  Choose: "
if "%SCHOICE%"=="1" goto ART_ROME
if "%SCHOICE%"=="2" goto ART_WW2
if "%SCHOICE%"=="3" goto ART_HISTORY
goto MAIN_MENU

:PROGRAMMING_RESULTS
echo.
echo  Results for "!QUERY!":
echo  ----------------------
echo   * Python          - Article
echo   * Java            - Article
echo   * Batch Scripting - Article
echo.
echo  [1] Python   [2] Java   [3] Batch Scripting   [0] Back
echo.
set /p SCHOICE="  Choose: "
if "%SCHOICE%"=="1" goto ART_PYTHON
if "%SCHOICE%"=="2" goto ART_JAVA
if "%SCHOICE%"=="3" goto ART_BATCH
goto MAIN_MENU

:ANIMALS_RESULTS
echo.
echo  Results for "!QUERY!":
echo  ----------------------
echo   * Dog             - Article
echo   * Cat             - Article
echo   * Wolf            - Article
echo.
echo  [1] Dog   [2] Cat   [3] Wolf   [0] Back
echo.
set /p SCHOICE="  Choose: "
if "%SCHOICE%"=="1" goto ART_DOG
if "%SCHOICE%"=="2" goto ART_CAT
if "%SCHOICE%"=="3" goto ART_WOLF
goto MAIN_MENU


:: ============================================================
::  CATEGORIES
:: ============================================================
:CATEGORIES
cls
echo.
echo  ===========================================================
echo   BROWSE BY CATEGORY
echo  ===========================================================
echo.
echo   [1]  Science ^& Space
echo   [2]  Technology
echo   [3]  History
echo   [4]  Programming Languages
echo   [5]  Animals
echo   [0]  Back to Main Menu
echo.
set /p CAT="  Choose a category: "

if "%CAT%"=="1" goto CAT_SPACE
if "%CAT%"=="2" goto CAT_TECH
if "%CAT%"=="3" goto CAT_HISTORY
if "%CAT%"=="4" goto CAT_PROG
if "%CAT%"=="5" goto CAT_ANIMALS
if "%CAT%"=="0" goto MAIN_MENU
goto CATEGORIES

:CAT_SPACE
cls
echo.
echo  CATEGORY: Science ^& Space
echo  --------------------------
echo   [1] The Sun
echo   [2] The Moon
echo   [3] Planet Earth
echo   [4] Solar System
echo   [0] Back
echo.
set /p C="  Choose: "
if "%C%"=="1" goto ART_SUN
if "%C%"=="2" goto ART_MOON
if "%C%"=="3" goto ART_EARTH
if "%C%"=="4" goto ART_SOLAR
goto CATEGORIES

:CAT_TECH
cls
echo.
echo  CATEGORY: Technology
echo  --------------------
echo   [1] Computer
echo   [2] The Internet
echo   [3] Technology
echo   [0] Back
echo.
set /p C="  Choose: "
if "%C%"=="1" goto ART_COMPUTER
if "%C%"=="2" goto ART_INTERNET
if "%C%"=="3" goto ART_TECHNOLOGY
goto CATEGORIES

:CAT_HISTORY
cls
echo.
echo  CATEGORY: History
echo  -----------------
echo   [1] Ancient Rome
echo   [2] World War II
echo   [3] History
echo   [0] Back
echo.
set /p C="  Choose: "
if "%C%"=="1" goto ART_ROME
if "%C%"=="2" goto ART_WW2
if "%C%"=="3" goto ART_HISTORY
goto CATEGORIES

:CAT_PROG
cls
echo.
echo  CATEGORY: Programming Languages
echo  --------------------------------
echo   [1] Python
echo   [2] Java
echo   [3] Batch Scripting
echo   [0] Back
echo.
set /p C="  Choose: "
if "%C%"=="1" goto ART_PYTHON
if "%C%"=="2" goto ART_JAVA
if "%C%"=="3" goto ART_BATCH
goto CATEGORIES

:CAT_ANIMALS
cls
echo.
echo  CATEGORY: Animals
echo  -----------------
echo   [1] Dog
echo   [2] Cat
echo   [3] Wolf
echo   [0] Back
echo.
set /p C="  Choose: "
if "%C%"=="1" goto ART_DOG
if "%C%"=="2" goto ART_CAT
if "%C%"=="3" goto ART_WOLF
goto CATEGORIES


:: ============================================================
::  RANDOM ARTICLE
:: ============================================================
:RANDOM_ARTICLE
set /a RAND=%RANDOM% %% 12
if %RAND%==0  goto ART_SUN
if %RAND%==1  goto ART_MOON
if %RAND%==2  goto ART_EARTH
if %RAND%==3  goto ART_SOLAR
if %RAND%==4  goto ART_COMPUTER
if %RAND%==5  goto ART_INTERNET
if %RAND%==6  goto ART_ROME
if %RAND%==7  goto ART_WW2
if %RAND%==8  goto ART_PYTHON
if %RAND%==9  goto ART_DOG
if %RAND%==10 goto ART_CAT
if %RAND%==11 goto ART_BATCH
goto ART_SUN


:: ============================================================
::  ARTICLES
:: ============================================================

:ART_SUN
cls
echo.
echo  ===========================================================
echo   THE SUN
echo  ===========================================================
echo   Category: Science ^& Space ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   The Sun is the star at the center of the Solar System.
echo   It is a nearly perfect ball of hot plasma, heated to
echo   incandescence by nuclear fusion reactions in its core.
echo.
echo   QUICK FACTS
echo   -----------
echo   Age         : ~4.6 billion years
echo   Type        : G-type main-sequence star (Yellow Dwarf)
echo   Diameter    : 1,392,700 km (109x Earth)
echo   Mass        : 1.989 x 10^30 kg (333,000x Earth)
echo   Temperature : ~5,500 C (surface) / ~15M C (core)
echo   Distance    : ~149.6 million km from Earth
echo.
echo   OVERVIEW
echo   --------
echo   The Sun accounts for 99.86%% of the total mass of the
echo   Solar System. It fuses about 620 million metric tons of
echo   hydrogen per second. Light from the Sun takes about 8
echo   minutes and 20 seconds to reach Earth.
echo.
echo   SEE ALSO: The Moon, Planet Earth, Solar System
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_MOON
cls
echo.
echo  ===========================================================
echo   THE MOON
echo  ===========================================================
echo   Category: Science ^& Space ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   The Moon is Earth's only natural satellite. It is the
echo   fifth-largest satellite in the Solar System and the
echo   largest and most massive relative to its parent planet.
echo.
echo   QUICK FACTS
echo   -----------
echo   Diameter    : 3,474 km
echo   Distance    : ~384,400 km from Earth
echo   Orbit period: 27.3 days
echo   First visit : July 20, 1969 (Apollo 11)
echo   Astronauts  : Neil Armstrong, Buzz Aldrin (first walkers)
echo.
echo   OVERVIEW
echo   --------
echo   The Moon is thought to have formed about 4.5 billion
echo   years ago, not long after Earth. The most widely accepted
echo   hypothesis is that the Moon formed from the debris left
echo   over after a giant impact between Earth and a Mars-sized
echo   body called Theia.
echo.
echo   SEE ALSO: The Sun, Planet Earth, Solar System
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_EARTH
cls
echo.
echo  ===========================================================
echo   PLANET EARTH
echo  ===========================================================
echo   Category: Science ^& Space ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   Earth is the third planet from the Sun and the only
echo   astronomical object known to harbor life. About 71%%
echo   of Earth's surface is covered with water.
echo.
echo   QUICK FACTS
echo   -----------
echo   Age         : ~4.54 billion years
echo   Diameter    : 12,742 km
echo   Mass        : 5.972 x 10^24 kg
echo   Satellites  : 1 (The Moon)
echo   Population  : ~8.1 billion humans (2024)
echo   Continents  : 7
echo.
echo   OVERVIEW
echo   --------
echo   Earth's lithosphere is divided into several rigid
echo   tectonic plates that migrate across the surface over
echo   geological time spans. Earth's interior remains active
echo   with a solid inner core, a liquid outer core, and a
echo   convecting mantle that drives plate tectonics.
echo.
echo   SEE ALSO: The Sun, The Moon, Solar System
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_SOLAR
cls
echo.
echo  ===========================================================
echo   SOLAR SYSTEM
echo  ===========================================================
echo   Category: Science ^& Space ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   The Solar System is the gravitationally bound system of
echo   the Sun and the objects that orbit it.
echo.
echo   THE 8 PLANETS (in order from the Sun)
echo   --------------------------------------
echo   1. Mercury   - Smallest planet, no atmosphere
echo   2. Venus      - Hottest planet (~465 C)
echo   3. Earth      - Only known life-bearing planet
echo   4. Mars       - The Red Planet, has Olympus Mons
echo   5. Jupiter    - Largest planet, Great Red Spot
echo   6. Saturn     - Famous for its ring system
echo   7. Uranus     - Rotates on its side
echo   8. Neptune    - Windiest planet, farthest from Sun
echo.
echo   OVERVIEW
echo   --------
echo   The Solar System formed 4.568 billion years ago from the
echo   gravitational collapse of a region within a large molecular
echo   cloud. The vast majority of the system's mass is in the Sun.
echo.
echo   SEE ALSO: The Sun, Planet Earth, The Moon
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_COMPUTER
cls
echo.
echo  ===========================================================
echo   COMPUTER
echo  ===========================================================
echo   Category: Technology ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   A computer is a machine that can be programmed to carry
echo   out sequences of arithmetic or logical operations
echo   (computation) automatically.
echo.
echo   QUICK FACTS
echo   -----------
echo   First computer : ENIAC (1945) - weighed 27 tonnes
echo   Transistors    : Modern CPUs have billions
echo   First home PC  : Altair 8800 (1975)
echo   Key inventor   : Charles Babbage (Analytical Engine)
echo.
echo   OVERVIEW
echo   --------
echo   Modern computers consist of at least one processing
echo   element, typically a central processing unit (CPU), and
echo   some form of computer memory. Input devices allow users
echo   to enter data, and output devices display results.
echo.
echo   KEY COMPONENTS
echo   --------------
echo   CPU  - Central Processing Unit (the "brain")
echo   RAM  - Random Access Memory (short-term memory)
echo   HDD/SSD - Storage (long-term memory)
echo   GPU  - Graphics Processing Unit
echo.
echo   SEE ALSO: The Internet, Technology, Programming
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_INTERNET
cls
echo.
echo  ===========================================================
echo   THE INTERNET
echo  ===========================================================
echo   Category: Technology ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   The Internet is a global system of interconnected
echo   computer networks that uses the Internet protocol suite
echo   (TCP/IP) to communicate between networks and devices.
echo.
echo   QUICK FACTS
echo   -----------
echo   Origin      : ARPANET (1969, US Department of Defense)
echo   WWW created : 1991 by Tim Berners-Lee
echo   Users       : ~5.4 billion (2024)
echo   Data/day    : Exabytes of data transferred daily
echo.
echo   OVERVIEW
echo   --------
echo   The Internet carries a vast range of information
echo   resources and services, such as the interlinked
echo   hypertext documents of the World Wide Web (WWW),
echo   electronic mail, telephony, and file sharing.
echo.
echo   SEE ALSO: Computer, Technology
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_TECHNOLOGY
cls
echo.
echo  ===========================================================
echo   TECHNOLOGY
echo  ===========================================================
echo   Category: Technology ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   Technology is the application of conceptual knowledge
echo   to achieve practical goals, especially in a reproducible
echo   way.
echo.
echo   TIMELINE OF KEY TECHNOLOGIES
echo   ----------------------------
echo   ~3.3M BC  - Stone tools
echo   ~7000 BC  - Metalworking (copper)
echo   ~3500 BC  - The Wheel
echo   1440 AD   - Printing Press (Gutenberg)
echo   1769      - Steam Engine (Watt)
echo   1876      - Telephone (Bell)
echo   1903      - Powered Flight (Wright Brothers)
echo   1945      - First Computer (ENIAC)
echo   1969      - Internet (ARPANET)
echo   1991      - World Wide Web
echo   2007      - Smartphone era (iPhone)
echo.
echo   SEE ALSO: Computer, The Internet
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_ROME
cls
echo.
echo  ===========================================================
echo   ANCIENT ROME
echo  ===========================================================
echo   Category: History ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   Ancient Rome was a civilization that grew from the city-
echo   state of Rome, founded on the Italian Peninsula in the
echo   8th century BC.
echo.
echo   QUICK FACTS
echo   -----------
echo   Founded     : 753 BC (traditional date)
echo   Peak extent : ~5 million sq km
echo   Language    : Latin
echo   Fall (West) : 476 AD
echo.
echo   OVERVIEW
echo   --------
echo   Rome grew from a small pastoral community to dominate
echo   the Mediterranean world. During the Roman Republic
echo   (509-27 BC), Rome expanded through conquest. The Roman
echo   Empire (27 BC - 476 AD) at its height controlled much
echo   of Europe, North Africa, and Western Asia.
echo.
echo   NOTABLE ROMANS
echo   --------------
echo   Julius Caesar  - General and Dictator
echo   Augustus       - First Roman Emperor
echo   Marcus Aurelius - Philosopher Emperor
echo   Cicero         - Orator and Statesman
echo.
echo   SEE ALSO: World War II, History
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_WW2
cls
echo.
echo  ===========================================================
echo   WORLD WAR II
echo  ===========================================================
echo   Category: History ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   World War II (1939-1945) was a global conflict involving
echo   most of the world's nations, forming two opposing military
echo   alliances: the Allies and the Axis.
echo.
echo   QUICK FACTS
echo   -----------
echo   Duration    : 1 September 1939 - 2 September 1945
echo   Casualties  : ~70-85 million (deadliest conflict in history)
echo   Major Allies: UK, USA, USSR, France, China
echo   Axis Powers : Nazi Germany, Italy, Japan
echo.
echo   KEY EVENTS
echo   ----------
echo   1939 - Germany invades Poland; war begins
echo   1940 - Fall of France; Battle of Britain
echo   1941 - Germany invades USSR; Japan attacks Pearl Harbor
echo   1942 - Battle of Stalingrad; El Alamein
echo   1944 - D-Day (June 6): Allied invasion of Normandy
echo   1945 - Germany surrenders (May); Japan surrenders (Sept)
echo.
echo   SEE ALSO: Ancient Rome, History
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_HISTORY
cls
echo.
echo  ===========================================================
echo   HISTORY
echo  ===========================================================
echo   Category: History ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   History is the systematic study and documentation of
echo   the human past. Events before the invention of writing
echo   are considered prehistory.
echo.
echo   MAJOR HISTORICAL PERIODS
echo   ------------------------
echo   Prehistoric    : Before ~3000 BC
echo   Ancient        : ~3000 BC - 500 AD
echo   Medieval       : ~500 - 1500 AD
echo   Early Modern   : ~1500 - 1800 AD
echo   Modern         : ~1800 - present
echo.
echo   SEE ALSO: Ancient Rome, World War II
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_PYTHON
cls
echo.
echo  ===========================================================
echo   PYTHON (PROGRAMMING LANGUAGE)
echo  ===========================================================
echo   Category: Programming ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   Python is a high-level, general-purpose programming
echo   language. Its design philosophy emphasizes code
echo   readability with the use of significant indentation.
echo.
echo   QUICK FACTS
echo   -----------
echo   Created by  : Guido van Rossum
echo   First release: 1991
echo   Paradigm    : Multi-paradigm (OOP, functional, procedural)
echo   Typing      : Dynamic, strong
echo   File ext    : .py
echo.
echo   HELLO WORLD IN PYTHON
echo   ---------------------
echo   print("Hello, World!")
echo.
echo   COMMON USES
echo   -----------
echo   - Web development (Django, Flask)
echo   - Data science and machine learning
echo   - Automation and scripting
echo   - Scientific computing
echo.
echo   SEE ALSO: Java, Batch Scripting
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_JAVA
cls
echo.
echo  ===========================================================
echo   JAVA (PROGRAMMING LANGUAGE)
echo  ===========================================================
echo   Category: Programming ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   Java is a high-level, class-based, object-oriented
echo   programming language designed to have as few
echo   implementation dependencies as possible.
echo.
echo   QUICK FACTS
echo   -----------
echo   Created by  : James Gosling at Sun Microsystems
echo   First release: 1995
echo   Paradigm    : Object-oriented, structured
echo   Typing      : Static, strong
echo   File ext    : .java / .class
echo   Motto       : "Write once, run anywhere"
echo.
echo   HELLO WORLD IN JAVA
echo   -------------------
echo   public class HelloWorld {
echo       public static void main(String[] args) {
echo           System.out.println("Hello, World!");
echo       }
echo   }
echo.
echo   SEE ALSO: Python, Batch Scripting
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_BATCH
cls
echo.
echo  ===========================================================
echo   BATCH SCRIPTING
echo  ===========================================================
echo   Category: Programming ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   A batch file is a script file in DOS, OS/2 and Microsoft
echo   Windows. It consists of a series of commands to be
echo   executed by the command-line interpreter.
echo.
echo   QUICK FACTS
echo   -----------
echo   File ext    : .bat or .cmd
echo   Interpreter : cmd.exe
echo   Origin      : MS-DOS (early 1980s)
echo   Paradigm    : Imperative, procedural
echo.
echo   HELLO WORLD IN BATCH
echo   --------------------
echo   @echo off
echo   echo Hello, World!
echo   pause
echo.
echo   COMMON USES
echo   -----------
echo   - Automating repetitive tasks
echo   - System administration
echo   - Running sequences of commands
echo   - File management operations
echo.
echo   FUN FACT
echo   --------
echo   You are currently READING this article INSIDE a
echo   Batch Script. Meta, isn't it?
echo.
echo   SEE ALSO: Python, Java
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_DOG
cls
echo.
echo  ===========================================================
echo   DOG
echo  ===========================================================
echo   Category: Animals ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   The dog (Canis lupus familiaris) is a domesticated
echo   descendant of the wolf. Dogs were the first species
echo   to be domesticated by humans.
echo.
echo   QUICK FACTS
echo   -----------
echo   Scientific name : Canis lupus familiaris
echo   Domesticated    : ~15,000 years ago
echo   Lifespan        : 10-13 years (average)
echo   Breeds          : Over 340 recognized breeds
echo   Nickname        : "Man's best friend"
echo.
echo   OVERVIEW
echo   --------
echo   Dogs have been selectively bred for thousands of years
echo   for various behaviors, sensory capabilities, and physical
echo   attributes. They perform many roles for humans, such as
echo   hunting, herding, pulling loads, protection, companionship,
echo   therapy, and aiding disabled persons.
echo.
echo   SEE ALSO: Cat, Wolf
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_CAT
cls
echo.
echo  ===========================================================
echo   CAT
echo  ===========================================================
echo   Category: Animals ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   The cat (Felis catus) is a domestic species of small
echo   carnivorous mammal. It is the only domesticated species
echo   in the family Felidae.
echo.
echo   QUICK FACTS
echo   -----------
echo   Scientific name : Felis catus
echo   Domesticated    : ~10,000 years ago (Near East)
echo   Lifespan        : 12-18 years (average)
echo   Sleep           : 12-16 hours per day
echo   Purr frequency  : 25 to 150 Hz
echo.
echo   OVERVIEW
echo   --------
echo   Cats are commonly kept as house pets but can also be
echo   feral. They are valued for companionship and their
echo   ability to kill vermin. Their purring is thought to
echo   have healing properties for both humans and themselves.
echo.
echo   SEE ALSO: Dog, Wolf
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU

:ART_WOLF
cls
echo.
echo  ===========================================================
echo   WOLF
echo  ===========================================================
echo   Category: Animals ^| Reading time: ~1 min
echo  -----------------------------------------------------------
echo.
echo   The wolf (Canis lupus) is a large canine native to
echo   Eurasia and North America. It is the largest wild
echo   member of the family Canidae.
echo.
echo   QUICK FACTS
echo   -----------
echo   Scientific name : Canis lupus
echo   Lifespan        : 6-8 years (wild), up to 16 (captivity)
echo   Weight          : 30-80 kg
echo   Pack size       : 5-10 on average
echo   Speed           : Up to 60 km/h
echo.
echo   OVERVIEW
echo   --------
echo   Wolves are apex predators that live and hunt in packs.
echo   They are highly social animals with complex communication
echo   including howling, growling, and body language. The
echo   domestic dog (Canis lupus familiaris) is a subspecies.
echo.
echo   SEE ALSO: Dog, Cat
echo  -----------------------------------------------------------
echo.
pause
goto MAIN_MENU


:: ============================================================
::  ABOUT
:: ============================================================
:ABOUT
cls
echo.
echo  ===========================================================
echo   ABOUT WIKIBATCH
echo  ===========================================================
echo.
echo   WikiBatch is a free, batch-file-based encyclopedia
echo   written entirely in Windows Batch Script (.bat).
echo.
echo   VERSION  : 1.0
echo   ARTICLES : 15
echo   LANGUAGE : Batch Script (cmd.exe)
echo   PLATFORM : Windows XP and above
echo.
echo   DISCLAIMER
echo   ----------
echo   WikiBatch is a parody/homage to Wikipedia. All content
echo   is simplified for educational/entertainment purposes.
echo   For accurate information, please visit wikipedia.org.
echo.
echo   HOW TO ADD ARTICLES
echo   -------------------
echo   Open this .bat file in Notepad and follow the article
echo   template structure. Add your article label, content,
echo   and link it from the category and search sections.
echo.
echo  ===========================================================
echo.
pause
goto MAIN_MENU


:: ============================================================
::  EXIT
:: ============================================================
:EXIT
cls
echo.
echo  ===========================================================
echo   Thank you for using WikiBatch!
echo   The Free Batch Encyclopedia
echo  ===========================================================
echo.
echo   "The sum of all human knowledge... in a .bat file."
echo.
timeout /t 3 >nul
exit
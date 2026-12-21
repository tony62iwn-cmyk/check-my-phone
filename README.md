# Check My Phone

One script to check everything before GSI, DSU or flashing.

Made by Tony (Sahil) (Sahil).

## It checks

- Phone model and codename
- Android version and security patch
- Slot A / Slot B / No-Slot
- Architecture (arm64 or not)
- Treble support
- A/B update support
- VNDK version
- Dynamic partitions (DSU possible or not)
- Compatibility verdict: which GSI type to choose
- Battery level
- Free storage

## How to use

1. Download Platform-Tools. Copy-paste entire Platform-Tools contents in script folder.
2. Turn on USB debugging on phone. Connect cable, allow prompt.
3. Run `Check-My-Phone.bat`.
4. Screenshot result. Choose GSI matching slot, arch and patch date.

## Which GSI to choose

- Slot A/B phone → A/B GSI (AB image)
- No-Slot phone → A-only GSI
- arm64 → arm64 image
- Security patch: GSI patch should not be much older than phone patch, DSU can reject old image

## Tested devices

Tecno Pova 6 Pro, Redmi 12 5G, Redmi 13 5G, Poco M5, Samsung Galaxy A34 5G, and many more.

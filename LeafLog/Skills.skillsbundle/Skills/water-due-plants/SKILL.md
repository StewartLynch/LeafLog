---
name: water-due-plants
description: Water every plant that is due, or catch up on watering. Use when the user asks to water everything that needs it, water all the plants that are due, or do the watering round.  Not for watering one plant the user names, and not for changing how often a plant is watered.
---

# Water the plants that are due

1. Look through the user's plants and find the ones whose Needs Water property is true. Use that property only. Don't guess from names, rooms or species.
2. If none are due, say so and stop. Don't water anything.
3. Tell the user which plants are due, by name, then use the Water Plant tool once for each of them.
4. After the last one, say how many plants were watered and name them.

If the user named a room, such as "water everything in the kitchen", water only the due plants in that room.

## Don't

- Don't water a plant that isn't due, even if the user says "all my plants".
- Don't change any plant's watering schedule while doing this.

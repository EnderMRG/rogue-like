# Godot Roguelike 🗡️

A 2D top-down action roguelike built using the Godot Engine 4.x. 

This project explores procedural dungeon generation algorithms, responsive real-time 2D combat mechanics, and a modular architecture in Godot using GDScript.

---

## ✨ Features

### Implemented
- **Smooth 2D Movement**: 8-directional player movement with responsive velocity scaling and state animations (`idle`, `run`).
- **Dynamic Aiming & Orientation**:
  - Player sprite and equipped weapon dynamically face movement direction.
  - Directional attack aiming: attacks instantly align towards the mouse pointer even while moving, temporarily locking orientation during the swing and cleanly reverting back to movement direction post-attack.
- **Weapon & Attack Mechanics**:
  - Animated sword slash with forward strike and recovery frames (`slash`, `slash_rev`).
  - Projectile sword slash wave (`sword_slash`) spawned and aimed towards the mouse cursor.
  - Configurable slash timing, projectile speed, and weapon damage parameters via exported properties.
- **Hitboxes, Hurtboxes & Damage**: Complete health UI (Heart UI for player, dynamic progress bars for enemies), damage calculation, weapon area detection, and knockback systems.
- **Enemy AI & Behaviors**: Basic enemy AI including player detection Area2Ds, chasing, taking damage, and idle states (e.g., Goblin).
- **16x16 Pixel Art Tilemap**: Configured tile-based level environment.

### In Development / Planned
- **Procedural Level Generation**: Room-and-corridor generation, cellular automata, or BSP-based dungeon layouts.
- **Advanced Enemy Encounters**: Spawning systems, varied enemy types, and encounter scaling.
- **Fog of War / Line of Sight**: Dynamic lighting and field of view for exploration.
- **Loot & Equipment System**: Weapon varieties, passives, and item pickups.

---

## 🛠️ Tech Stack

- **Engine**: Godot Engine 4.x
- **Language**: GDScript
- **Art Style**: 2D Pixel Art (16x16 tile-based)

---

## 🎮 Controls

| Action | Input |
| :--- | :--- |
| **Movement** | `W`, `A`, `S`, `D` / Arrow Keys |
| **Aim** | Mouse Position |
| **Attack (Slash)** | Left Mouse Button / `Attack` Action |

---

## 📂 Project Structure

```text
├── Characters/         # Character sprites and weapon textures
├── heart/              # Heart UI textures
├── Scenes/             # Scene files and core scripts
│   ├── Heart.tscn      # Heart UI scene
│   ├── level.tscn      # Main dungeon/level scene
│   ├── goblin.gd       # Goblin AI, health, and damage logic
│   ├── goblin.tscn     # Goblin enemy scene
│   ├── player_2d.gd    # Player movement and attack logic
│   ├── player_2d.tscn  # Player scene tree (sprite, weapon, animation player)
│   ├── sword_slash.gd  # Slash projectile movement & lifecycle
│   ├── sword_slash.tscn# Slash projectile scene with Area2D hitbox & animations
│   ├── weapon.gd       # Weapon script
│   ├── player.gd       # Prototype player script
│   └── player.tscn     # Prototype player scene
├── Tileset/            # Tilemaps and tileset definitions
└── project.godot       # Godot project configuration
```

---

## 🚀 Getting Started

1. Download and install [Godot Engine 4.x](https://godotengine.org/).
2. Clone this repository:
   ```bash
   git clone https://github.com/EnderMRG/rogue-like.git
   ```
3. Open Godot and select **Import**.
4. Browse to the cloned directory and open `project.godot`.
5. Press **F5** (or click the **Play** button in the top right) to run the game.

---

## 🗺️ Roadmap

- [x] Basic project setup & configuration
- [x] 2D Player movement & animation states (`idle`, `run`)
- [x] Mouse-directed sword attack & slash wave projectile system
- [x] Synchronized character & weapon flipping logic
- [x] Hitbox / Hurtbox damage pipeline & health system
- [x] Basic Enemy AI behaviors (chasing, idle, damage)
- [ ] Procedural room & corridor dungeon generation
- [ ] Advanced Enemy pathfinding & Spawning
- [ ] Inventory, loot drops, and passive items

---

## 🤝 Contributing

This is a personal game development learning project. Feedback, suggestions, and ideas are welcome! Feel free to open an issue or submit a pull request.

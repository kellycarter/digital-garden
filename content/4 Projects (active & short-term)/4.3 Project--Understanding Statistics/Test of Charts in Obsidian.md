From YouTube video: [Obsidian Basics: Diagrams](https://www.youtube.com/watch?v=rXhUeV5Ko7g)
NOTE: These charts are built-in to Obsidian and don't depend on plug-ins.
## PIE CHART

```mermaid
pie title Users
"Slice A": 50
"Slice B": 35
"Slice C": 15
```
---
## GRAPHS
### Top-Down (TD)
```mermaid
graph TD
A --> B
```
### Top-to-Bottom (TB)
```mermaid
graph TB
A --> B
```
### Bottom-to-Top (BT)
```mermaid
graph BT
A --> B
```
### Left-to-Right (LR)
```mermaid
graph LR
A --> B
```
### Right-to-Left (RL)
```mermaid
graph RL
A --> B
```
---
## SHAPES
### Normal Box
```mermaid
graph TD
boxa[normal box with text]
```

### Pill-Shaped Box
```mermaid
graph TD
boxa([shaped box with text])
```

### Rounded-Edge Box
```mermaid
graph TD
boxa(shaped box with text)
```

### Subroutine Box
```mermaid
graph TD
boxa[[shaped box with text]]
```

### Cylindrical-Shaped Box
```mermaid
graph LR
boxa[(shaped box with text)]
```

### Circle
```mermaid
graph LR
boxa((circle with text))
```

### Asymmetrical Shape
```mermaid
graph LR
boxa>shape with text]
```

### Rhombus Shape
```mermaid
graph LR
boxa{shape with text}
```

### Hexagon Shape
```mermaid
graph LR
boxa{{shape with text}}
```

### Parallelogram Shape
```mermaid
graph LR
boxa[/shape with text/]
```

### Parallelogram Shape, alternate
```mermaid
graph LR
boxa[\shape with text\]
```
---
## LINKS
### Arrowhead
```mermaid
graph LR
A --> B
```

### Open Link (doesn't work? arrowhead!)
```mermaid
graph LR
A --- B
```

### Text on Link
```mermaid
graph LR
A --Text--> B
```

### Dotted Link with Text 
```mermaid
graph LR
A -.Text.-> B
```

---
## GANTT CHART

```mermaid
gantt
title Here is a Title of a Gantt Chart
dateFormat YYYY-MM-DD

section Main Tasks
Task ABC: a1, 2026-03-10, 5d
Task DEF: after a1, 2026-03-16, 2d

section Secondary Tasks
Task XYZ: b1, 2026-03-04, 5d
video2: after b1, 2026-03-06, 6d
```
---
## SEQUENCE DIAGRAM

```mermaid
sequenceDiagram
Alice ->>John: Hello, John. How are you?
John -->>Alice: I'm doing great, Alice!
```
---
## CLASS DIAGRAM

```mermaid
classDiagram
class Animal
Vehicle <|-- Car
```
---
## STATE DIAGRAM

```mermaid
stateDiagram-v2
Push --> Move
Move --> Stop
```

```mermaid
stateDiagram-v2
[*] --> s1
s1 --> [*]
```
---
## ENTITY RELATIONSHIP DIAGRAM

```mermaid
erDiagram
CUSTOMER ||--O{ ORDER : places
ORDER ||--|{ LINE_ITEM : contains
CUSTOMER }|..|{ DELIVERY_ADDRESS : uses
```
---
## USER JOURNEY DIAGRAM

```mermaid
journey
title My working day
section Go to work
	Make tea: 5: me
	Go upstairs: 3: me
	Do work: 1: me, cat
section Go home
	Go downstairs: 5: me
	Sit down: 5: m3
```
---

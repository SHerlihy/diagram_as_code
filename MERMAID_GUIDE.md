# Mermaid.js Diagramming Guide

This guide explains how to create, edit, and view Mermaid.js diagrams using the local rendering environment.

## 1. Create a Diagram File
Create a new file with the `.mmd` extension. For example, `flowchart.mmd`.

### Basic Syntax Examples

#### Flowchart
```mermaid
graph TD
    A[Start] --> B{Is it working?}
    B -- Yes --> C[Fantastic!]
    B -- No --> D[Fix it!]
    D --> B
```

#### Sequence Diagram
```mermaid
sequenceDiagram
    Alice->>John: Hello John, how are you?
    John-->>Alice: Great!
    Alice-)John: See you later!
```

## 2. Render the Diagram
Use the `render-mermaid.sh` script to convert your `.mmd` file into an image.

```bash
./render-mermaid.sh your-file.mmd
```

- **Default Output:** Generates an `.svg` file with the same name.
- **Custom Output:** Specify a second argument for a different name or format (e.g., `.png`).
  ```bash
  ./render-mermaid.sh your-file.mmd output.png
  ```

## 3. View the Diagram
Since the output is a standard image file, you can view it locally:

- **Browser:** Drag and drop the `.svg` or `.png` file into Chrome or Firefox.
- **Image Viewer:** Open with tools like `eog`, `display`, or `gwenview`.
- **Command Line (Open in default app):**
  ```bash
  xdg-open your-file.svg
  ```

## 4. Include in README.md
To display your diagram in a Markdown file, use the standard image syntax:

```markdown
![Diagram Description](./your-file.svg)
```

---
*Note: This environment uses `mermaid-cli` via `npx` and requires a headless browser (Puppeteer) which has been pre-installed in your cache.*

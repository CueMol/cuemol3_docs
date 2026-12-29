<!-- source: ja/reference/plugins/ai-agent.md @ d8bd85c -->

# AI Agent

A chat panel in which a model builds a scene by calling CueMol3 operations in sequence, based on a text description of the state you want to see. This plugin is **disabled by default**, and an API key from OpenAI, Anthropic, or Google (Gemini) is required to use it (usage costs are borne by the user).

!!! info "In preparation"
    Examples of how to write instructions will be added later.

## Enabling the plugin

Enable **AI Agent** in **Settings &gt; Plugins &gt; Installed** (→ [Plugins](index.md)). Once enabled, an **AI Agent** icon is added to the activity bar. The panel can be opened only from this activity view (not from a menu or a command).

## Model and API key settings

The settings are in **Settings &gt; Plugins &gt; AI Agent** (this page appears when the plugin is enabled).

| Item | Default | Description |
|---|---|---|
| Model | `openai:gpt-6.2-sol` | The model to use, in the form `provider:model-name`. Choose from the candidates, or enter an ID available to your account directly. The provider part (`openai` / `anthropic` / `google`) determines which of the API keys below is used. |
| Reasoning effort | low | How long the model thinks before answering. Higher values are slower and cost more. |
| Pressing Enter | start a new line | What happens when ++enter++ is pressed in the message box. With *start a new line*, messages are sent with ++cmd+enter++ / ++ctrl+enter++. Choosing *send the message* reverses this. |
| OpenAI API key | (not set) | Key used for `openai:` models |
| Anthropic API key | (not set) | Key used for `anthropic:` models |
| Google AI API key | (not set) | Key used for `google:` models (a Gemini API key issued in Google AI Studio) |

!!! note "Where API keys are stored"
    API keys are encrypted and stored in the OS secure storage (Keychain on macOS, DPAPI on Windows, the desktop keyring on Linux), and are not written to the settings file in plain text. If no stored key exists, the environment variables `OPENAI_API_KEY` / `ANTHROPIC_API_KEY` / `GEMINI_API_KEY` are used.

    Leaving a field empty does not delete a stored key. To delete it, press **Clear**. In environments where the OS cannot encrypt keys, keys are not stored and you are directed to use environment variables.

## Usage

![The AI Agent panel. After an instruction is sent, the operations called are listed one per row, followed by the reply](../../../assets/images/reference/plugins/ai-agent/panel.webp){ width="180" .on-glb }

- Type an instruction such as "Load 1CRN and show it as a cartoon" in the input box and send it. By default, ++enter++ inserts a line break and ++cmd+enter++ / ++ctrl+enter++ sends (this can be swapped with **Pressing Enter** above).
- While a task is running, **Send** changes to **Stop**, which stops it midway.
- The **Model** at the top of the panel switches the model to use. It is the same setting as **Model** in Settings. The list shows only the models that can be used with the saved keys, among the providers whose API key is saved, and is updated immediately when a key is saved or cleared. The model cannot be switched while a task is running.
  For each provider, the list shows candidates with a description of their use (GPT-6.x for OpenAI, Claude 5.x for Anthropic, and Gemini for Google), and **&lt;provider&gt;: other models** (the other chat models available with that key, newest first).
- ++up++ / ++down++ recall previously sent instructions.
- **One instruction is grouped into one Undo.** A single ++cmd+z++ undoes all the changes made by that instruction. The operations performed by an instruction are recorded in the [History panel of the Actions view](../actions.md).
    - If the scene is saved during an instruction, only the changes after the save can be undone (you cannot go back to before the save).
    - If an instruction operates on several scenes, each scene gets one Undo.
- **Clear chat** at the top right of the panel clears the conversation.

## What it can do

AI Agent can use all the operations that AI clients can use through the [MCP Server](mcp-server.md).

**Operations always available**

- Opening files (scene files `.qsc` can also be opened) and fetching from the PDB
- Selecting molecules; creating, showing, hiding, and deleting Renderers; coloring (including Paint); changing properties
- Moving and rotating the view, and Focus on a selection
- Measuring interatomic distances, angles, and dihedral angles
- Saving images (PNG) of the view, and saving the scene

**Operations used when needed**

The other operations are divided into groups by area (toolsets). The model chooses the groups an instruction needs and makes them available itself.

| Group | Main operations |
|---|---|
| Analysis | Distances between selections, listing contacts around a selection, atom labels, listing the residues of a chain |
| Files | Saving molecules, exporting the scene to other formats (VRML / POV-Ray, etc.), fetching from PDBe / PDBj / PDB-REDO / AlphaFold DB / PubChem or a URL |
| Reader formats | Loading with a specified reader format and its options (PDB / mmCIF / MTZ / CCP4/MRC / MSMS / PSF / AMBER) |
| Coloring | Named colorings; listing, changing, adding, reordering, and deleting Paint rows; multi-color gradients |
| View | Perspective and orthographic projection, translating the view, fitting the view to an Object, Renderer, or selection |
| Camera | Listing, saving, applying, renaming, reordering, and deleting named cameras; the Renderers shown by a camera; camera files |
| Density map | Fetching maps; contour level, extent, and color; moving the map center; creating surfaces from a map |
| Molecule editing | Superposition, molecular surfaces, deleting atoms, renaming chains, renumbering residues, adding and removing bonds, merging molecules, secondary structure |
| Crystal | Symmetry molecules, copying them as molecules, the unit cell, setting the cell parameters and space group |
| Styles | Renderer types and presets, changing the Renderer type, named styles |
| Style sets | Creating, deleting, and locking style sets; loading and saving style files; named colors |
| Selection | Defining and deleting named selections |
| Scene | Listing, creating, switching, and closing scene tabs; renaming, moving, copying, and pasting in the scene tree; Renderer groups; resetting properties to their defaults |
| Tools | Electrostatic potential (APBS) from the Tools menu and coloring by it, clip planes of Renderers, cutting and recalculating molecular surfaces, morphing |
| Rendering | Saving ray-traced (GI) and hatching images as PNG, render settings |
| Animation | Playing and listing animations; adding, deleting, and reordering elements; changing their time and properties |
| MD trajectory | Loading topologies and trajectories, adding trajectory files, deleting and reordering blocks |

The model can view the current view as an image (`capture_view`) and proceeds while checking the results of its own operations. That image is shown as a reduced thumbnail in the tool row of the log. Only the latest image is kept in the conversation.

### Scene tabs

With an instruction such as "in a new scene", a new scene tab is created and the following operations continue in that scene. Instructions to switch or close scenes work the same way. When a scene file (`.qsc`) is opened, the opened scene also becomes the target of the following operations.

### Where files are saved

Files such as images and scenes are saved to **the path written in the instruction** (for example, "save it to ~/work/fig1"; the extension is added). Paths containing Japanese characters should be enclosed in quotes. If only a file name is written, the file is saved to the desktop. Files are not saved to folders not written in the instruction. The full path of a saved file is reported in the reply.

## Limitations

- While an instruction is running (including while waiting for the response of the model), the target scene cannot be edited in the GUI. Trying to edit it shows the notification **The scene was not changed.** Changing the view and editing other scenes are possible.
- While a [Console](console/index.md) command or an [MCP Server](mcp-server.md) call is running, instructions you send are not executed (conversely, while an instruction is running, Console and MCP Server operations are rejected).
- The conversation is lost when the application is quit.
- The behavior when the provider is switched in the middle of a conversation has not been verified.

## See also

- [Plugins](index.md) / [Console](console/index.md) / [MCP Server](mcp-server.md)
- [Settings reference](../settings.md#plugins)
- [Side panels](../../ui/side-panels.md)

---

*Verified against: CueMol3 3.0.11.592*

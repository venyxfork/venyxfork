# Section:addKeybind
```
<Keybind> Section:addKeybind(<table> options)
```
Creates a keybind.

## BindKey
BindKey is either an `Enum.KeyCode` or an `Enum.UserInputType`.

## Parameters
* table `options` (optional)
> A table that configures the new keybind

| Field                | Type                      | Default Value          | Description                                                                                                      |
| -------------------- | ------------------------- | ---------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `title`              | `string`                  | `nil text`             | The title of the keybind                                                                                         |
| `key`                | `BindKey (see above)`     | `Enum.KeyCode.Unknown` | The bounded key to the keybind                                                                                   |
| `gameProcessedEvent` | `boolean`                 | `false`                | The keybind only fires when the `gameProcessedEvent` value from `UserInputService.InputBegan` matches this value |
| `callback`           | `function`                |                        | Called when key is pressed                                                                                       |
| `changedCallback`    | `function(<BindKey> key)` |                        | Called when keybind is changed                                                                                   |

## Returns
* `table`

| Name       | Type       | Description                  |
| ---------- | ---------- | ---------------------------- |
| `Instance` | `Instance` | The UI Element Instance made |
| `Options`  | `table`    | See below                    |

## Options
| Field                            | Type                      | Default Value          | Description                                                                                                      |
| -------------------------------- | ------------------------- | ---------------------- | ---------------------------------------------------------------------------------------------------------------- |
| `title`                          | `string`                  | `nil text`             | The title of the keybind                                                                                         |
| `key`                            | `BindKey (see above)`     | `Enum.KeyCode.Unknown` | The bounded key to the keybind                                                                                   |
| `gameProcessedEvent`             | `boolean`                 | `false`                | The keybind only fires when the `gameProcessedEvent` value from `UserInputService.InputBegan` matches this value |
| `callback`                       | `function`                |                        | Called when key is pressed                                                                                       |
| `changedCallback`                | `function(<BindKey> key)` |                        | Called when keybind is changed                                                                                   |
| `<nil> :Update(<table> Options)` | `method`                  |                        | Update any of the options present in this table                                                                  |
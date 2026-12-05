# Section:addColorPicker
```
<Color Picker> Section:addColorPicker(<table> options)
```
Creates a color picker.

## Parameters
* table `options` (optional)
> A table that configures the new color picker

| Field      | Type                        | Default Value                   | Description                              |
| ---------- | --------------------------- | ------------------------------- | ---------------------------------------- |
| `title`    | `string`                    |                                 | The title of the color picker (required) |
| `default`  | `Color3`                    | `Color3.fromRGB(255, 150, 150)` | The inital color of the color picker     |
| `callback` | `function(<Color3> color3)` |                                 | Called when color changed                |

## Returns
* `table`

| Name       | Type       | Description                  |
| ---------- | ---------- | ---------------------------- |
| `Instance` | `Instance` | The UI Element Instance made |
| `Options`  | `table`    | See below                    |

## Options
| Field                            | Type                        | Default Value                   | Description                                                                                                                    |
| -------------------------------- | --------------------------- | ------------------------------- | ------------------------------------------------------------------------------------------------------------------------------ |
| `title`                          | `string`                    |                                 | The title of the color picker (required)                                                                                       |
| `default`                        | `Color3`                    | `Color3.fromRGB(255, 150, 150)` | The inital color of the color picker                                                                                           |
| `color3`                         | `Color3`                    |                                 | The current color of the color picker                                                                                          |
| `callback`                       | `function(<Color3> color3)` |                                 | Called when color changed                                                                                                      |
| `<nil> :Update(<table> Options)` | `method`                    |                                 | Update any of `title`, `default` (a `Color3` or a `{hue, saturation, brightness}` table with values from 0 to 1) or `callback` |
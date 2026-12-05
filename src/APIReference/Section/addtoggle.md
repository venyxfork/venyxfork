# Section:addToggle
```
<Toggle> Section:addToggle(<table> options)
```
Creates a toggle.

## Parameters
* table `options` (optional)
> A table that configures the new toggle

| Field      | Type                          | Default Value | Description                    |
| ---------- | ----------------------------- | ------------- | ------------------------------ |
| `title`    | `string`                      | `nil text`    | The title of the toggle        |
| `default`  | `boolean`                     | `false`       | The inital value of the toggle |
| `callback` | `function(<boolean> toggled)` |               | Called when clicked            |

## Returns
* `table`

| Name       | Type       | Description                  |
| ---------- | ---------- | ---------------------------- |
| `Instance` | `Instance` | The UI Element Instance made |
| `Options`  | `table`    | See below                    |

## Options
| Field                            | Type                          | Default Value | Description                                    |
| -------------------------------- | ----------------------------- | ------------- | ---------------------------------------------- |
| `title`                          | `string`                      | `nil text`    | The title of the toggle                        |
| `toggled`                        | `boolean`                     | `false`       | The current value of the toggle                |
| `callback`                       | `function(<boolean> toggled)` |               | Called when clicked                            |
| `<nil> :Update(<table> Options)` | `method`                      |               | Update any of `title`, `toggled` or `callback` |
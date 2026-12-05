# Section:addDropdown
```
<Dropdown> Section:addDropdown(<table> options)
```
Creates a dropdown.

## Parameters
* table `options` (optional)
> A table that configures the new dropdown

| Field      | Type                       | Default Value | Description                         |
| ---------- | -------------------------- | ------------- | ----------------------------------- |
| `title`    | `string`                   | `nil text`    | The title of the dropdown           |
| `default`  | `any`                      |               | The default value of thing selected |
| `list`     | `{any}`                    | `{}`          | The inital value of the dropdown    |
| `callback` | `function(<string> value)` |               | Called when clicked                 |

## Returns
* `table`

| Name       | Type       | Description                  |
| ---------- | ---------- | ---------------------------- |
| `Instance` | `Instance` | The UI Element Instance made |
| `Options`  | `table`    | See below                    |

## Options
| Field                            | Type                       | Default Value | Description                                 |
| -------------------------------- | -------------------------- | ------------- | ------------------------------------------- |
| `title`                          | `string`                   | `nil text`    | The title of the dropdown                   |
| `default`                        | `any`                      |               | The default value of thing selected         |
| `list`                           | `{string}`                 | `{}`          | The inital value of the dropdown            |
| `callback`                       | `function(<string> value)` |               | Called when clicked                         |
| `<nil> :Update(<table> Options)` | `method`                   |               | Update any of `title`, `list` or `callback` |
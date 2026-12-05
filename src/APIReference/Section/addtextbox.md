# Section:addTextbox
```
<Text Box> Section:addTextbox(<table> options)
```
Creates a text box.

## Parameters
* table `options` (optional)
> A table that configures the new text box

| Field      | Type                                           | Default Value | Description                                                                                                 |
| ---------- | ---------------------------------------------- | ------------- | ----------------------------------------------------------------------------------------------------------- |
| `title`    | `string`                                       | `nil text`    | The title of the text box                                                                                   |
| `default`  | `string`                                       | `nil text`    | The inital value of the text box                                                                            |
| `callback` | `function(<string> text, <boolean> focusLost)` |               | Called with the text whenever it changes, and again with `focusLost` set to `true` when the box loses focus |

## Returns
* `table`

| Name       | Type       | Description                  |
| ---------- | ---------- | ---------------------------- |
| `Instance` | `Instance` | The UI Element Instance made |
| `Options`  | `table`    | See below                    |

## Options
| Field                            | Type                                           | Default Value | Description                                                                                                 |
| -------------------------------- | ---------------------------------------------- | ------------- | ----------------------------------------------------------------------------------------------------------- |
| `title`                          | `string`                                       | `nil text`    | The title of the text box                                                                                   |
| `default`                        | `string`                                       | `nil text`    | The inital value of the text box                                                                            |
| `callback`                       | `function(<string> text, <boolean> focusLost)` |               | Called with the text whenever it changes, and again with `focusLost` set to `true` when the box loses focus |
| `<nil> :Update(<table> Options)` | `method`                                       |               | Update any of the options present in this table                                                             |
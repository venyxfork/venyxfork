# Section:addSlider
```
<Slider> Section:addSlider(<table> options)
```
Creates a slider.

## Parameters
* table `options` (optional)
> A table that configures the new slider

| Field       | Type                       | Default Value | Description                                                                            |
| ----------- | -------------------------- | ------------- | -------------------------------------------------------------------------------------- |
| `title`     | `string`                   |               | The title of the slider (required)                                                     |
| `min`       | `number`                   | `0`           | The minimum value of the slider                                                        |
| `max`       | `number`                   | `100`         | The maximum value of the slider                                                        |
| `default`   | `number`                   | `Options.min` | The inital value of the slider                                                         |
| `precision` | `number`                   | `0`           | The number of decimal places to round to (`0` for whole numbers, `-1` for no rounding) |
| `callback`  | `function(<number> value)` |               | Called when slider changed                                                             |

## Returns
* `table`

| Name       | Type       | Description                  |
| ---------- | ---------- | ---------------------------- |
| `Instance` | `Instance` | The UI Element Instance made |
| `Options`  | `table`    | See below                    |

## Options
| Field                            | Type                       | Default Value     | Description                                                                            |
| -------------------------------- | -------------------------- | ----------------- | -------------------------------------------------------------------------------------- |
| `title`                          | `string`                   |                   | The title of the slider (required)                                                     |
| `min`                            | `number`                   | `0`               | The minimum value of the slider                                                        |
| `max`                            | `number`                   | `100`             | The maximum value of the slider                                                        |
| `default`                        | `number`                   | `Options.min`     | The inital value of the slider                                                         |
| `precision`                      | `number`                   | `0`               | The number of decimal places to round to (`0` for whole numbers, `-1` for no rounding) |
| `value`                          | `number`                   | `Options.default` | The current value of the slider                                                        |
| `callback`                       | `function(<number> value)` |                   | Called when slider changed                                                             |
| `<nil> :Update(<table> Options)` | `method`                   |                   | Update any of `title`, `min`, `max`, `default`, `precision`, `value` or `callback`     |
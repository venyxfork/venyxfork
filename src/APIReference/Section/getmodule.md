# Section:getModule
```
<table> Section:getModule(<string or Instance> info)
```
Gets a UI element that was added to the section. Throws an error if no UI element matches.

## Parameters
* string or Instance `info`
> The Instance of the UI element, or its title text

## Returns
* `table`

| Name       | Type       | Description                   |
| ---------- | ---------- | ----------------------------- |
| `Instance` | `Instance` | The UI Element Instance       |
| `Options`  | `table`    | The options of the UI element |
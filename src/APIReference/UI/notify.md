# UI:Notify
```
<nil> UI:Notify(<table> options)
```
Creates and displays a notification.

## Parameters
* table `options` (optional)
> A table that configures the new Notification

| Field      | Type                           | Default Value  | Description                                                       |
| ---------- | ------------------------------ | -------------- | ----------------------------------------------------------------- |
| `title`    | `string`                       | `Notification` | The title of the Notification                                     |
| `text`     | `string`                       | `nil text`     | The description of the Notification                               |
| `callback` | `function(<boolean> accepted)` |                | Called when the notification is accepted or cancelled. True/False |

## Returns
* nil
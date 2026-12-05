# Getting Started

## Loading the Library

Load the library from the Github repo using `loadstring` and `game:HttpGet`

```luau
const Venyx = loadstring(game:HttpGet("https://raw.githubusercontent.com/venyxfork/venyxfork/refs/heads/main/source.luau"))()
```

## Creating a new UI

Create a new UI using the `Venyx.new` function:

```luau
const Venyx = loadstring(game:HttpGet("https://raw.githubusercontent.com/venyxfork/venyxfork/refs/heads/main/source.luau"))()

const UI = Venyx.new({
    title = "Getting Started"
})
```

!!! Tip
    Store the result of `Venyx.new()` in a variable so you can add pages to it later
## Creating a Page

A page allows you add sections to a new UI. Create a page using the `UI:addPage` function:

```luau
const Venyx = loadstring(game:HttpGet("https://raw.githubusercontent.com/venyxfork/venyxfork/refs/heads/main/source.luau"))()

const UI = Venyx.new({
    title = "Getting Started"
})

const Page = UI:addPage({
    title = "Main"
})
```

!!! Tip
    Store the result of `UI:addPage()` in a variable so you can add sections to it later
## Creating a Section

Then a section allows you to add UI elements to the section. Create a new section using the `Page:addSection` function:

```luau
const Venyx = loadstring(game:HttpGet("https://raw.githubusercontent.com/venyxfork/venyxfork/refs/heads/main/source.luau"))()

const UI = Venyx.new({
    title = "Getting Started"
})

const Page = UI:addPage({
    title = "Main"
})

const Section = Page:addSection({
    title = "Section"
})
```

!!! Tip
    Store the result of `Page:addSection()` in a variable so you can add UI elements to it later
## Creating UI Elements
Now we can add UI elements by calling their corresponding methods. For example, if we want to add a button to the UI, we can call `Section:addButton`:

```luau
const Venyx = loadstring(game:HttpGet("https://raw.githubusercontent.com/venyxfork/venyxfork/refs/heads/main/source.luau"))()

const UI = Venyx.new({
    title = "Getting Started"
})

const Page = UI:addPage({
    title = "Main"
})

const Section = Page:addSection({
    title = "Section"
})

Section:addButton({
    title = "Click Me!",
    callback = function()
        print("Clicked!")
    end
})
```

## Final Results
If you did everything correctly, you should get a UI which looks like this:

![UI](./UI.png)

Clicking the button will output a message in the developer console:

![Console Ouput](./ConsoleOutput.png)

!!! Tip
    Press `F9` to open the developer console

Read the API Reference section of this documentation to learn about the available UI element methods.
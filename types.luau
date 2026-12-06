type Theme = "Background" | "Glow" | "Accent" | "LightContrast" | "DarkContrast" | "TextColor"
type BindKey = Enum.KeyCode | Enum.UserInputType

type WindowOptions = {title: string?}
type PageOptions = {title: string?, icon: (number | string)?}
type SectionOptions = {title: string?}
type SelectPageOptions = {page: Page, toggle: boolean?}
type ThemeOptions = {theme: Theme, color3: Color3}
type NotifyOptions = {title: string?, text: string?, callback: ((accepted: boolean) -> ())?}

type ButtonOptions = {
	title: string?,
	callback: (() -> ())?
}

type ToggleOptions = {
	title: string?,
	default: boolean?,
	callback: ((toggled: boolean) -> ())?
}

type ToggleUpdate = {
	title: string?,
	toggled: boolean?,
	callback: ((toggled: boolean) -> ())?
}

type TextboxOptions = {
	title: string?,
	default: string?,
	callback: ((text: string, focusLost: boolean?) -> ())?
}

type KeybindOptions = {
	title: string?,
	key: BindKey?,
	gameProcessedEvent: boolean?,
	callback: (() -> ())?,
	changedCallback: ((key: BindKey) -> ())?
}

type KeybindUpdate = {
	title: string?,
	key: (BindKey | InputObject)?,
	gameProcessedEvent: boolean?,
	callback: (() -> ())?,
	changedCallback: ((key: BindKey) -> ())?
}

type ColorPickerOptions = {
	title: string,
	default: (Color3 | {number})?,
	callback: ((color3: Color3) -> ())?
}

type ColorPickerUpdate = {
	title: string?,
	default: (Color3 | {number})?,
	callback: ((color3: Color3) -> ())?
}

type SliderOptions = {
	title: string,
	min: number?,
	max: number?,
	default: number?,
	precision: number?,
	callback: ((value: number) -> ())?
}

type SliderUpdate = {
	title: string?,
	min: number?,
	max: number?,
	default: number?,
	precision: number?,
	value: number?,
	callback: ((value: number) -> ())?
}

type DropdownOptions = {
	title: string?,
	list: {any}?,
	default: any?,
	callback: ((value: string) -> ())?
}

type DropdownUpdate = {
	title: string?,
	list: {any}?,
	default: any?,
	callback: ((value: string) -> ())?
}

type DropdownRefresh = {
	update: {string}?,
	noOpen: boolean?
}

type Module<T> = {
	Instance: Instance,
	Options: T
}

type ButtonSettings = {
	title: string,
	callback: () -> (),
	Update: (self: ButtonSettings, data: ButtonOptions) -> ()
}

type ToggleSettings = {
	title: string,
	toggled: boolean,
	callback: (toggled: boolean) -> (),
	Update: (self: ToggleSettings, data: ToggleUpdate) -> ()
}

type TextboxSettings = {
	title: string,
	default: string,
	callback: (text: string, focusLost: boolean?) -> (),
	Update: (self: TextboxSettings, data: TextboxOptions) -> ()
}

type KeybindSettings = {
	title: string,
	key: BindKey,
	gameProcessedEvent: boolean,
	callback: () -> (),
	changedCallback: (key: BindKey) -> (),
	Update: (self: KeybindSettings, data: KeybindUpdate) -> ()
}

type ColorPickerSettings = {
	title: string,
	default: Color3,
	color3: Color3?,
	callback: (color3: Color3) -> (),
	Update: (self: ColorPickerSettings, data: ColorPickerUpdate) -> ()
}

type SliderSettings = {
	title: string,
	min: number,
	max: number,
	default: number,
	precision: number,
	value: number,
	lvalue: number?,
	callback: (value: number) -> (),
	Update: (self: SliderSettings, data: SliderUpdate) -> number
}

type DropdownSettings = {
	title: string?,
	list: {string},
	default: any?,
	callback: (value: string) -> (),
	Update: (self: DropdownSettings, data: DropdownUpdate) -> ()
}

type ButtonModule = Module<ButtonSettings>
type ToggleModule = Module<ToggleSettings>
type TextboxModule = Module<TextboxSettings>
type KeybindModule = Module<KeybindSettings>
type ColorPickerModule = Module<ColorPickerSettings>
type SliderModule = Module<SliderSettings>
type DropdownModule = Module<DropdownSettings> & {
	opened: boolean,
	entryButtons: {ImageButton},
	entryValues: {string}
}

type ColorPickerEntry = {
	tab: ImageLabel,
	inputs: {R: TextBox, G: TextBox, B: TextBox},
	callback: (prop: string, value: number) -> ()
}

type KeybindEntry = {
	callback: () -> (),
	connection: {UnBind: () -> ()}?
}

type Section = {
	page: Page,
	container: Frame,
	layout: UIListLayout,
	modules: {Module<any>},
	colorpickers: {[ImageButton]: ColorPickerEntry},
	binds: {[ImageButton]: KeybindEntry},
	lists: {any},
	addButton: (self: Section, data: ButtonOptions?) -> ButtonModule,
	addToggle: (self: Section, data: ToggleOptions?) -> ToggleModule,
	addTextbox: (self: Section, data: TextboxOptions?) -> TextboxModule,
	addKeybind: (self: Section, data: KeybindOptions?) -> KeybindModule,
	addColorPicker: (self: Section, data: ColorPickerOptions) -> ColorPickerModule,
	addSlider: (self: Section, data: SliderOptions) -> SliderModule,
	addDropdown: (self: Section, data: DropdownOptions?) -> DropdownModule,
	getModule: (self: Section, info: string | Instance) -> Module<any>,
	updateButton: (self: Section, module: ButtonModule) -> (),
	updateToggle: (self: Section, module: ToggleModule) -> (),
	updateTextbox: (self: Section, module: TextboxModule) -> (),
	updateKeybind: (self: Section, module: KeybindModule) -> (),
	updateColorPicker: (self: Section, module: ColorPickerModule) -> (),
	updateSlider: (self: Section, module: SliderModule, typedValue: number?, instant: boolean?) -> number,
	updateDropdown: (self: Section, module: DropdownModule, options: DropdownRefresh?) -> (),
	Resize: (self: Section, smooth: boolean?) -> ()
}

type Page = {
	library: Library,
	container: ScrollingFrame,
	button: TextButton,
	layout: UIListLayout,
	sections: {Section},
	lastPosition: number?,
	addSection: (self: Page, data: SectionOptions?) -> Section,
	setOrderPos: (self: Page, newPos: number) -> (),
	Resize: (self: Page, scroll: boolean?) -> ()
}

type Library = {
	container: ScreenGui,
	pagesContainer: ScrollingFrame,
	pages: {Page},
	focusedPage: Page?,
	toggling: boolean?,
	position: UDim2?,
	activePicker: ((visible: boolean?, overwrite: boolean?) -> ())?,
	reorderPageButtons: (self: Library) -> (),
	setTitle: (self: Library, title: string) -> (),
	addPage: (self: Library, data: PageOptions?) -> Page,
	SelectPage: (self: Library, data: SelectPageOptions) -> (),
	setTheme: (self: Library, data: ThemeOptions) -> (),
	toggle: (self: Library) -> (),
	Notify: (self: Library, data: NotifyOptions?) -> ()
}

type Venyx = {
	new: (data: WindowOptions?) -> Library
}
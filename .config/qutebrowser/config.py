config.source('colors.py')

c.auto_save.session = True
c.content.blocking.adblock.lists = ['https://raw.githubusercontent.com/217heidai/adblockfilters/dist/adblockdns.txt']
c.content.user_stylesheets = ['~/.config/qutebrowser/styles/yt.css']
c.downloads.position = 'bottom'
c.downloads.remove_finished = 3
c.editor.command = ['editor', '{file}']
c.fonts.default_family = 'graphical'
c.input.insert_mode.auto_load = True
c.qt.args = [
	'enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoEncoder,TouchpadOverscrollHistoryNavigation,VaapiVideoDecoder',
	'enable-gpu-rasterization',
	'enable-zero-copy',
	'ignore-gpu-blocklist',
	'ozone-platform-hint=auto'
]
c.statusbar.show = 'in-mode'
c.tabs.indicator.width = 0
c.tabs.padding = {'top': 5, 'right': 9, 'bottom': 5, 'left': 9}
c.tabs.position = 'left'
c.tabs.width = '15%'
c.url.searchengines = {
	'DEFAULT': 'https://duckduckgo.com/?q={}',
	'g': 'https://google.com/search?hl=en&q={}'
}
c.window.transparent = True
config.load_autoconfig(False)
config.bind('<Alt-Left>', 'back')
config.bind('<Alt-Right>', 'forward')
config.bind('<Ctrl-A>', 'fake-key <Ctrl-A>')
config.bind('<Ctrl-F>', 'fake-key <Ctrl-F>')
config.bind('<Ctrl-X>', 'fake-key <Ctrl-X>')
config.bind(';p', 'hint links spawn open {hint-url}')
config.bind('pi', 'spawn open {url}')
config.set('input.mode_override', 'passthrough', 'rmjs.rmadvanced.com')

CREATE TABLE colorScheme (
    csName varchar(255),
    PRIMARY KEY (csName)
);

CREATE TABLE port (
    program varchar(255),
    PRIMARY KEY (program)
);

CREATE TABLE flavor (
    fname varchar(255),
    userCount int,
    PRIMARY KEY (fname)
);

CREATE TABLE color (
    hex varchar(255),
    rgb varchar(255),
    cname varchar(255),
    PRIMARY KEY (hex)
);

CREATE TABLE supports (
    csName varchar(255),
    program varchar(255),
    PRIMARY KEY (csName, program),
    FOREIGN KEY (csName) REFERENCES colorScheme(csName),
    FOREIGN KEY (program) REFERENCES port(program)
);

CREATE TABLE flavorOf (
    fname varchar(255),
    csName varchar(255),
    PRIMARY KEY (fname),
    FOREIGN KEY (fname) REFERENCES flavor(fname),
    FOREIGN KEY (csName) REFERENCES colorScheme(csName)
);

CREATE TABLE colorOf (
    hex varchar(255),
    fname varchar(255),
    PRIMARY KEY (hex, fname),
    FOREIGN KEY (fname) REFERENCES flavor(fname),
    FOREIGN KEY (hex) REFERENCES color(hex)
);



INSERT INTO colorScheme VALUES
('nord');

INSERT INTO port VALUES
('alacritty'),
('atom syntax'),
('atom ui'),
('brackets'),
('coda'),
('conemu'),
('eclipse syntax'),
('emacs'),
('gnome terminal'),
('guake'),
('hyper'),
('java'),
('jetbrains'),
('konsole'),
('mintty'),
('notepad++'),
('putty'),
('slack'),
('sublime text'),
('terminal.app'),
('terminator'),
('termite'),
('tilix'),
('vim'),
('visual studio code'),
('xcode'),
('xfce terminal'),
('xresources'),
('dircolors'),
('gedit'),
('highlight.js'),
('iterm2'),
('tmux');

INSERT INTO supports VALUES
('nord','alacritty'),
('nord','atom syntax'),
('nord','atom ui'),
('nord','brackets'),
('nord','coda'),
('nord','conemu'),
('nord','eclipse syntax'),
('nord','emacs'),
('nord','gnome terminal'),
('nord','guake'),
('nord','hyper'),
('nord','java'),
('nord','jetbrains'),
('nord','konsole'),
('nord','mintty'),
('nord','notepad++'),
('nord','putty'),
('nord','slack'),
('nord','sublime text'),
('nord','terminal.app'),
('nord','terminator'),
('nord','termite'),
('nord','tilix'),
('nord','vim'),
('nord','visual studio code'),
('nord','xcode'),
('nord','xfce terminal'),
('nord','xresources'),
('nord','dircolors'),
('nord','gedit'),
('nord','highlight.js'),
('nord','iterm2'),
('nord','tmux');



INSERT INTO colorScheme VALUES
('gruvbox'),
('dracula'),
('catppuccin');

INSERT INTO flavor VALUES
('gruvbox_light', 523),
('gruvbox_dark', 29034);

INSERT INTO flavorOf VALUES
('gruvbox_dark', 'gruvbox'),
('gruvbox_light', 'gruvbox');

INSERT INTO supports VALUES
('gruvbox','vim'),
('gruvbox','visual studio code'),
('gruvbox','jetbrains');

INSERT INTO color (hex,cname) VALUES
('#282828', 'bg'),
('#ebdbb2', 'fg'),
('#cc241d', 'red'),
('#98971a', 'green'),
('#fbf1c7', 'bg'),
('#3c3836', 'fg');

INSERT INTO colorOf VALUES
('#282828', 'gruvbox_dark'),
('#ebdbb2', 'gruvbox_dark'),
('#cc241d', 'gruvbox_dark'),
('#98971a', 'gruvbox_dark'),
('#fbf1c7', 'gruvbox_light'),
('#3c3836', 'gruvbox_light'),
('#cc241d', 'gruvbox_light'),
('#98971a', 'gruvbox_light');


INSERT INTO color VALUES
('#dc8a78', 'rgb(220, 138, 120)', 'Rosewater'),
('#dd7878', 'rgb(221, 120, 120)', 'Flamingo'),
('#ea76cb', 'rgb(234, 118, 203)', 'Pink'),
('#8839ef', 'rgb(136, 57, 239)', 'Mauve'),
('#d20f39', 'rgb(210, 15, 57)', 'Red'),
('#e64553', 'rgb(230, 69, 83)', 'Maroon'),
('#fe640b', 'rgb(254, 100, 11)', 'Peach'),
('#df8e1d', 'rgb(223, 142, 29)', 'Yellow'),
('#40a02b', 'rgb(64, 160, 43)', 'Green'),
('#179299', 'rgb(23, 146, 153)', 'Teal'),
('#04a5e5', 'rgb(4, 165, 229)', 'Sky'),
('#209fb5', 'rgb(32, 159, 181)', 'Sapphire'),
('#1e66f5', 'rgb(30, 102, 245)', 'Blue'),
('#7287fd', 'rgb(114, 135, 253)', 'Lavender'),
('#4c4f69', 'rgb(76, 79, 105)', 'Text'),
('#5c5f77', 'rgb(92, 95, 119)', 'Subtext 1'),
('#6c6f85', 'rgb(108, 111, 133)', 'Subtext 0'),
('#7c7f93', 'rgb(124, 127, 147)', 'Overlay 2'),
('#8c8fa1', 'rgb(140, 143, 161)', 'Overlay 1'),
('#9ca0b0', 'rgb(156, 160, 176)', 'Overlay 0'),
('#acb0be', 'rgb(172, 176, 190)', 'Surface 2'),
('#bcc0cc', 'rgb(188, 192, 204)', 'Surface 1'),
('#ccd0da', 'rgb(204, 208, 218)', 'Surface 0'),
('#eff1f5', 'rgb(239, 241, 245)', 'Base'),
('#e6e9ef', 'rgb(230, 233, 239)', 'Mantle'),
('#dce0e8', 'rgb(220, 224, 232)', 'Crust'),
('#f2d5cf', 'rgb(242, 213, 207)', 'Rosewater'),
('#eebebe', 'rgb(238, 190, 190)', 'Flamingo'),
('#f4b8e4', 'rgb(244, 184, 228)', 'Pink'),
('#ca9ee6', 'rgb(202, 158, 230)', 'Mauve'),
('#e78284', 'rgb(231, 130, 132)', 'Red'),
('#ea999c', 'rgb(234, 153, 156)', 'Maroon'),
('#ef9f76', 'rgb(239, 159, 118)', 'Peach'),
('#e5c890', 'rgb(229, 200, 144)', 'Yellow'),
('#a6d189', 'rgb(166, 209, 137)', 'Green'),
('#81c8be', 'rgb(129, 200, 190)', 'Teal'),
('#99d1db', 'rgb(153, 209, 219)', 'Sky'),
('#85c1dc', 'rgb(133, 193, 220)', 'Sapphire'),
('#8caaee', 'rgb(140, 170, 238)', 'Blue'),
('#babbf1', 'rgb(186, 187, 241)', 'Lavender'),
('#c6d0f5', 'rgb(198, 208, 245)', 'Text'),
('#b5bfe2', 'rgb(181, 191, 226)', 'Subtext 1'),
('#a5adce', 'rgb(165, 173, 206)', 'Subtext 0'),
('#949cbb', 'rgb(148, 156, 187)', 'Overlay 2'),
('#838ba7', 'rgb(131, 139, 167)', 'Overlay 1'),
('#737994', 'rgb(115, 121, 148)', 'Overlay 0'),
('#626880', 'rgb(98, 104, 128)', 'Surface 2'),
('#51576d', 'rgb(81, 87, 109)', 'Surface 1'),
('#414559', 'rgb(65, 69, 89)', 'Surface 0'),
('#303446', 'rgb(48, 52, 70)', 'Base'),
('#292c3c', 'rgb(41, 44, 60)', 'Mantle'),
('#232634', 'rgb(35, 38, 52)', 'Crust'),
('#f4dbd6', 'rgb(244, 219, 214)', 'Rosewater'),
('#f0c6c6', 'rgb(240, 198, 198)', 'Flamingo'),
('#f5bde6', 'rgb(245, 189, 230)', 'Pink'),
('#c6a0f6', 'rgb(198, 160, 246)', 'Mauve'),
('#ed8796', 'rgb(237, 135, 150)', 'Red'),
('#ee99a0', 'rgb(238, 153, 160)', 'Maroon'),
('#f5a97f', 'rgb(245, 169, 127)', 'Peach'),
('#eed49f', 'rgb(238, 212, 159)', 'Yellow'),
('#a6da95', 'rgb(166, 218, 149)', 'Green'),
('#8bd5ca', 'rgb(139, 213, 202)', 'Teal'),
('#91d7e3', 'rgb(145, 215, 227)', 'Sky'),
('#7dc4e4', 'rgb(125, 196, 228)', 'Sapphire'),
('#8aadf4', 'rgb(138, 173, 244)', 'Blue'),
('#b7bdf8', 'rgb(183, 189, 248)', 'Lavender'),
('#cad3f5', 'rgb(202, 211, 245)', 'Text'),
('#b8c0e0', 'rgb(184, 192, 224)', 'Subtext 1'),
('#a5adcb', 'rgb(165, 173, 203)', 'Subtext 0'),
('#939ab7', 'rgb(147, 154, 183)', 'Overlay 2'),
('#8087a2', 'rgb(128, 135, 162)', 'Overlay 1'),
('#6e738d', 'rgb(110, 115, 141)', 'Overlay 0'),
('#5b6078', 'rgb(91, 96, 120)', 'Surface 2'),
('#494d64', 'rgb(73, 77, 100)', 'Surface 1'),
('#363a4f', 'rgb(54, 58, 79)', 'Surface 0'),
('#24273a', 'rgb(36, 39, 58)', 'Base'),
('#1e2030', 'rgb(30, 32, 48)', 'Mantle'),
('#181926', 'rgb(24, 25, 38)', 'Crust'),
('#f5e0dc', 'rgb(245, 224, 220)', 'Rosewater'),
('#f2cdcd', 'rgb(242, 205, 205)', 'Flamingo'),
('#f5c2e7', 'rgb(245, 194, 231)', 'Pink'),
('#cba6f7', 'rgb(203, 166, 247)', 'Mauve'),
('#f38ba8', 'rgb(243, 139, 168)', 'Red'),
('#eba0ac', 'rgb(235, 160, 172)', 'Maroon'),
('#fab387', 'rgb(250, 179, 135)', 'Peach'),
('#f9e2af', 'rgb(249, 226, 175)', 'Yellow'),
('#a6e3a1', 'rgb(166, 227, 161)', 'Green'),
('#94e2d5', 'rgb(148, 226, 213)', 'Teal'),
('#89dceb', 'rgb(137, 220, 235)', 'Sky'),
('#74c7ec', 'rgb(116, 199, 236)', 'Sapphire'),
('#89b4fa', 'rgb(137, 180, 250)', 'Blue'),
('#b4befe', 'rgb(180, 190, 254)', 'Lavender'),
('#cdd6f4', 'rgb(205, 214, 244)', 'Text'),
('#bac2de', 'rgb(186, 194, 222)', 'Subtext 1'),
('#a6adc8', 'rgb(166, 173, 200)', 'Subtext 0'),
('#9399b2', 'rgb(147, 153, 178)', 'Overlay 2'),
('#7f849c', 'rgb(127, 132, 156)', 'Overlay 1'),
('#6c7086', 'rgb(108, 112, 134)', 'Overlay 0'),
('#585b70', 'rgb(88, 91, 112)', 'Surface 2'),
('#45475a', 'rgb(69, 71, 90)', 'Surface 1'),
('#313244', 'rgb(49, 50, 68)', 'Surface 0'),
('#1e1e2e', 'rgb(30, 30, 46)', 'Base'),
('#181825', 'rgb(24, 24, 37)', 'Mantle'),
('#11111b', 'rgb(17, 17, 27)', 'Crust');

INSERT INTO flavor (fname) VALUES
('Latte'),
('Frappé'),
('Macchiato'),
('Mocha');

INSERT INTO flavorOf VALUES
('Latte', 'catppuccin'),
('Frappé', 'catppuccin'),
('Macchiato', 'catppuccin'),
('Mocha','catppuccin');

INSERT INTO colorOf VALUES
('#dc8a78', 'Latte'),
('#dd7878', 'Latte'),
('#ea76cb', 'Latte'),
('#8839ef', 'Latte'),
('#d20f39', 'Latte'),
('#e64553', 'Latte'),
('#fe640b', 'Latte'),
('#df8e1d', 'Latte'),
('#40a02b', 'Latte'),
('#179299', 'Latte'),
('#04a5e5', 'Latte'),
('#209fb5', 'Latte'),
('#1e66f5', 'Latte'),
('#7287fd', 'Latte'),
('#4c4f69', 'Latte'),
('#5c5f77', 'Latte'),
('#6c6f85', 'Latte'),
('#7c7f93', 'Latte'),
('#8c8fa1', 'Latte'),
('#9ca0b0', 'Latte'),
('#acb0be', 'Latte'),
('#bcc0cc', 'Latte'),
('#ccd0da', 'Latte'),
('#eff1f5', 'Latte'),
('#e6e9ef', 'Latte'),
('#dce0e8', 'Latte');
INSERT INTO colorOf VALUES
('#f2d5cf', 'Frappé'),
('#eebebe', 'Frappé'),
('#f4b8e4', 'Frappé'),
('#ca9ee6', 'Frappé'),
('#e78284', 'Frappé'),
('#ea999c', 'Frappé'),
('#ef9f76', 'Frappé'),
('#e5c890', 'Frappé'),
('#a6d189', 'Frappé'),
('#81c8be', 'Frappé'),
('#99d1db', 'Frappé'),
('#85c1dc', 'Frappé'),
('#8caaee', 'Frappé'),
('#babbf1', 'Frappé'),
('#c6d0f5', 'Frappé'),
('#b5bfe2', 'Frappé'),
('#a5adce', 'Frappé'),
('#949cbb', 'Frappé'),
('#838ba7', 'Frappé'),
('#737994', 'Frappé'),
('#626880', 'Frappé'),
('#51576d', 'Frappé'),
('#414559', 'Frappé'),
('#303446', 'Frappé'),
('#292c3c', 'Frappé'),
('#232634', 'Frappé');
INSERT INTO colorOf VALUES
('#f4dbd6', 'Macchiato'),
('#f0c6c6', 'Macchiato'),
('#f5bde6', 'Macchiato'),
('#c6a0f6', 'Macchiato'),
('#ed8796', 'Macchiato'),
('#ee99a0', 'Macchiato'),
('#f5a97f', 'Macchiato'),
('#eed49f', 'Macchiato'),
('#a6da95', 'Macchiato'),
('#8bd5ca', 'Macchiato'),
('#91d7e3', 'Macchiato'),
('#7dc4e4', 'Macchiato'),
('#8aadf4', 'Macchiato'),
('#b7bdf8', 'Macchiato'),
('#cad3f5', 'Macchiato'),
('#b8c0e0', 'Macchiato'),
('#a5adcb', 'Macchiato'),
('#939ab7', 'Macchiato'),
('#8087a2', 'Macchiato'),
('#6e738d', 'Macchiato'),
('#5b6078', 'Macchiato'),
('#494d64', 'Macchiato'),
('#363a4f', 'Macchiato'),
('#24273a', 'Macchiato'),
('#1e2030', 'Macchiato'),
('#181926', 'Macchiato');
INSERT INTO colorOf VALUES
('#f5e0dc', 'Mocha'),
('#f2cdcd', 'Mocha'),
('#f5c2e7', 'Mocha'),
('#cba6f7', 'Mocha'),
('#f38ba8', 'Mocha'),
('#eba0ac', 'Mocha'),
('#fab387', 'Mocha'),
('#f9e2af', 'Mocha'),
('#a6e3a1', 'Mocha'),
('#94e2d5', 'Mocha'),
('#89dceb', 'Mocha'),
('#74c7ec', 'Mocha'),
('#89b4fa', 'Mocha'),
('#b4befe', 'Mocha'),
('#cdd6f4', 'Mocha'),
('#bac2de', 'Mocha'),
('#a6adc8', 'Mocha'),
('#9399b2', 'Mocha'),
('#7f849c', 'Mocha'),
('#6c7086', 'Mocha'),
('#585b70', 'Mocha'),
('#45475a', 'Mocha'),
('#313244', 'Mocha'),
('#1e1e2e', 'Mocha'),
('#181825', 'Mocha'),
('#11111b', 'Mocha');

UPDATE flavor
SET userCount = 64
WHERE fname = 'Macchiato';

UPDATE flavor
SET userCount = 784
WHERE fname = 'Latte';

UPDATE flavor
SET userCount = 1254
WHERE fname = 'Frappé';

UPDATE flavor
SET userCount = 95423
WHERE fname = 'Mocha';

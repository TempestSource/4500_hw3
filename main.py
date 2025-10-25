import requests
import lxml
from bs4 import BeautifulSoup

url = "https://catppuccin.com/palette/"
got = requests.get(url)
bs = BeautifulSoup(got.text, 'lxml')
fgrid = bs.find('section', class_='flavor-grid')
flavors = fgrid.select('div')
flavorList = []
colorList = []
colorOf = []
for flavor in flavors:
    flavorName = flavor.find('h2', class_='flavor-name').text.strip()
    flavorList.append(flavorName)
    colors = []
    cgrid = flavor.find('tbody')
    for color in cgrid:
        cname = color.find('h5')
        if (not isinstance(cname, int)):
            hex = color.find('astro-slot').text.strip()
            rgbSpan = color.find('td', class_='color-rgb')
            rgb = rgbSpan.find('astro-slot').text.strip()
            colors.append((hex,rgb,cname.text.strip()))
    i = 0
    colorOf.append("INSERT INTO colorOf VALUES")
    while (i < len(colors) - 1):
        colorList.append(colors[i])
        colorOf.append("('" + colors[i][0] + "', '" + flavorName + "'),")
        i += 1
    colorList.append(colors[i])
    colorOf.append("('" + colors[i][0] + "', '" + flavorName + "');")

print()
print("INSERT INTO color VALUES")
i = 0
while (i < len(colorList) - 1):
    cur = colorList[i]
    print("('" + cur[0] + "', '" + cur[1] + "', '" + cur[2] + "'),")
    i += 1
cur = colorList[i]
print("('" + cur[0] + "', '" + cur[1] + "', '" + cur[2] + "');")

print()
print("INSERT INTO flavor (fname) VALUES")
i = 0
while (i < len(flavorList) - 1):
    print("('" + flavorList[i] + "'),")
    i += 1
print("('" + flavorList[i] + "');")

print()
print("INSERT INTO flavorOf VALUES")
i = 0
while (i < len(flavorList) - 1):
    print("('" + flavorList[i] + "', 'catppuccin'),")
    i += 1
print("('" + flavorList[i] + "','catppuccin');")

print()
for cof in colorOf:
    print(cof)

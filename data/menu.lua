
local params = ...

disable_anchor()

local bg = CreateFrame("Texture")
bg:SetLayer(-1000)
bg:SetTexture("intro")
bg:SetPoint("TOPLEFT", UIParent, "TOPLEFT")

local name = CreateFrame("Text")
name:SetText("NIEUWE AARDE")
name:SetSize(80)
name:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -40, 40)
name:SetColor(0, 0, 0)

local desc_bg = CreateFrame("Frame")
local descr = CreateFrame("Text_Multiline", desc_bg)
descr:SetText([[The planet is dying.

Monsters raise themselves out of the ocean monthly. The skies themselves blacken.

You, and your civilization, have but one choice: amass enough magical power to leap across the starless void, to another, safer planet. But you're racing against time - every day the attacks get stronger.

The planet is dying, and it's taking you with it.



(Detailed instructions are provided via tooltip.)]])
descr:SetSize(15)
descr:SetWidth(400)
descr:SetColor(1, 1, 1)
descr:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -40, 140)

desc_bg:SetPoint("TOPLEFT", descr, "TOPLEFT", -10, -10)
desc_bg:SetPoint("BOTTOMRIGHT", descr, "BOTTOMRIGHT", 10, 10)
desc_bg:SetBackgroundColor(0, 0, 0, 0.7)

menu.ok_text:SetPoint("TOPRIGHT", descr, "BOTTOMRIGHT", 0, 70)
menu.ok_text:SetText("Begin.")

menu.exit_text:SetPoint("TOPRIGHT", menu.ok_text, "BOTTOMRIGHT", 0, 70)
menu.exit_text:SetText("Flee.")

local menu_ok_backdrop = CreateFrame("Frame", menu.ok_button)
menu_ok_backdrop:SetPoint("TOPLEFT", menu.ok_text, "TOPLEFT", -10, -10)
menu_ok_backdrop:SetPoint("BOTTOMRIGHT", menu.ok_text, "BOTTOMRIGHT", 10, 10)
menu_ok_backdrop:SetBackgroundColor(0, 0, 0, 0.7)
menu_ok_backdrop:SetLayer(-1)

local menu_exit_backdrop = CreateFrame("Frame", menu.exit_button)
menu_exit_backdrop:SetPoint("TOPLEFT", menu.exit_text, "TOPLEFT", -10, -10)
menu_exit_backdrop:SetPoint("BOTTOMRIGHT", menu.exit_text, "BOTTOMRIGHT", 10, 10)
menu_exit_backdrop:SetBackgroundColor(0, 0, 0, 0.7)
menu_exit_backdrop:SetLayer(-1)

local mcbg = CreateFrame("Frame")
local music_creds = CreateFrame("Text", mcbg)
mcbg:SetPoint("RIGHT", menu_ok_backdrop, "RIGHT")
mcbg:SetPoint("BOTTOM", UIParent, "BOTTOM", nil, -10)

music_creds:SetText("Music by Robert Seaton [http://www.seatonweb.com]")
music_creds:SetPoint("BOTTOMRIGHT", mcbg, "BOTTOMRIGHT", -8, -8)
music_creds:SetColor(1, 1, 1)
music_creds:SetSize(15)

mcbg:SetPoint("TOPLEFT", music_creds, "TOPLEFT", -8, -8)

mcbg:SetBackgroundColor(0, 0, 0, 0.7)


local vtxt = CreateFrame("Frame")
vtxt:SetPoint("BOTTOM", mcbg, "BOTTOM")
vtxt:SetPoint("LEFT", UIParent, "LEFT", 20)

local vtxtxt = CreateFrame("Text", vtxt)
vtxtxt:SetText("Version " .. params.constants.version)
vtxtxt:SetSize(15)
vtxtxt:SetColor(1, 1, 1)
vtxtxt:SetPoint("BOTTOMLEFT", vtxt, "BOTTOMLEFT", 8, -8)

vtxt:SetPoint("TOPRIGHT", vtxtxt, "TOPRIGHT", 8, -8)
vtxt:SetBackgroundColor(0, 0, 0, 0.7)



local started = false
local rendered = false

function menu.ok_button:Click()
  local bigscreen = CreateFrame("Frame")
  bigscreen:SetAllPoints()
  bigscreen:SetBackgroundColor(0, 0, 0)
  local tex = CreateFrame("Text", bigscreen)
  tex:SetColor(1, 1, 1)
  tex:SetText("Loading")
  tex:SetSize(80)
  tex:SetPoint("CENTER", bigscreen, "CENTER")
  started = true
end

function loop()
  if rendered then
    GlorpController("start_game")
  end
end
function render()
  if started then rendered = true end
end

params.gtable.music.fight:Gain(0)

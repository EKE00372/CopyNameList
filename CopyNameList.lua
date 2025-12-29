local FORMAT = "$name" -- 如果要公會和伺服器名字就"$name $guild $realm"

----------
-- Core --
----------
-- 別碰這裡

StaticPopupDialogs["NameGuildRealm"] = {
	text = "Ctrl+C复制名单",
	button1 = OKAY,
	timeout = 0,
	whileDead = true,
	hideOnEscape = true,
	preferredIndex = 3,
	hasEditBox = true,
	maxLetters = 1000,
	OnShow = function(self)
	
	end,
}

local temp = {}

local function makeStr()
	return FORMAT:gsub("$(%a+)", temp)
end

SlashCmdList.NAME_GUILD_REALM = function(input)
	temp.name, temp.realm, temp.guild, temp.rank = "名字", "阵营", "公会", "等级"
	--temp.name, temp.realm, temp.guild, temp.rank = "Name", "Realm", "Guild", "Rank"
	local str = makeStr()
	
	local prefix = IsInRaid() and "raid" or "party"
	for i = 1, GetNumGroupMembers() do
		local unit = prefix .. i
		
		temp.name, temp.realm = UnitName(unit)
		temp.guild, temp.rank = GetGuildInfo(unit)
		str = str .. "\n" .. makeStr()
	end
	
	local dialog = StaticPopup_Show("NameGuildRealm")
	local editBox = dialog.editBox
	editBox:SetText(str)
	editBox:HighlightText()
	editBox:SetFocus()
end

SLASH_NAME_GUILD_REALM1 = "/nl"
SLASH_NAME_GUILD_REALM2 = "/名字"

-- 格式
local FORMAT = "$name" -- 如果要公會和伺服器名字就改成"$name $guild $realm"

----------
-- Core --
----------
-- 別碰這裡

-- popup
StaticPopupDialogs["NameGuildRealm"] = {
    text = "Ctrl+C复制名单",
    button1 = OKAY,
    timeout = 0,
    whileDead = true,
    hideOnEscape = true,
    preferredIndex = 3,
    hasEditBox = true,
    maxLetters = 4096,
}

-- cache
local temp = {}

-- temp table
local function makeStr()
    return FORMAT:gsub("$(%a+)", temp)
end

-- SlashCMD
SlashCmdList.NAME_GUILD_REALM = function(input)
    -- 初始 title
    temp.name, temp.guild, temp.realm = "名字", "公会", "服务器"
    local output = makeStr() .. "\n"

    -- 判斷是否有隊伍並獲取人數
    local total = GetNumGroupMembers()
	-- 沒有隊伍直接結束
    if total == 0 then print("不在队伍中") return end

    -- 遍歷隊伍
	if total > 0 then
        for i = 1, total do
            local unit
			if IsInRaid() then
				unit = "raid"..i
			else
				-- 隊伍時無法獲取自己名字
				unit = "party"..i
			end

            -- 取得名字和伺服器
            local name, realm = UnitName(unit)
            temp.name = name or ""
            temp.realm = realm or ""

            -- 取得公會資訊，若無公會返回空值
            local guildName = GetGuildInfo(unit)
            temp.guild = guildName or ""

            output = output .. makeStr() .. "\n"
        end
    end

    -- popup
    local dialog = StaticPopup_Show("NameGuildRealm")
    if dialog and dialog.EditBox then
        dialog.EditBox:SetText(output)
        dialog.EditBox:HighlightText()
        dialog.EditBox:SetFocus()
    end
end

SLASH_NAME_GUILD_REALM1 = "/nl"
SLASH_NAME_GUILD_REALM2 = "/名字"

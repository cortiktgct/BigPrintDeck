local suits = {"Spades", "Hearts", "Diamonds", "Clubs"}

-- Standard
local atlas_hc = SMODS.Atlas {
	key = "skin_hc",
	path = "BigPrint_Deck_HC.png",
	px = 71,
	py = 95,
}

local atlas_lc = SMODS.Atlas {
	key = "skin_lc",
	path = "BigPrint_Deck.png",
	px = 71,
	py = 95,
}

for i, suitname in ipairs(suits) do
	SMODS.DeckSkin {
		key = "bigp" .. string.lower(suitname),
		suit = suitname,
		loc_txt = "Big Print Deck",
		palettes = {
			{
				key = 'bigplc' .. string.lower(suitname),
				loc_txt = "Low Contrast Colors",
				ranks = {'2', '3', '4', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', "King", "Ace",},
				display_ranks = {"2", "King", "Ace"},
				atlas = atlas_lc.key,
				pos_style = 'deck',
				suit_icon = {
					atlas = icon_lc.key,
					pos = 1,
				},
			},
			{
				key = 'bigphc' .. string.lower(suitname),
				loc_txt = "High Contrast Colors",
				ranks = {'2', '3', '4', '5', '6', '7', '8', '9', '10', 'Jack', 'Queen', "King", "Ace",},
				display_ranks = {"2", "King", "Ace"},
				atlas = atlas_hc.key,
				pos_style = 'deck',
				suit_icon = {
					atlas = icon_hc.key,
					pos = 1,
				},
			},
		},
	}
end
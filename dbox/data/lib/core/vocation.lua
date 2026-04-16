function Vocation.getBase(self)
	local base = self
	while base:getDemotion() do
		base = base:getDemotion()
	end
	return base
end

-- Dragon Ball X Transform/Revert System
function Creature:setOutfitLookType(value)
  local outfit = self:getOutfit()
  outfit.lookType = value
  self:setOutfit(outfit)
  return(true)
end
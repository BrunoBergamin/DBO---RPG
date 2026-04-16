local ec = EventCallback

ec.onGainSkillTries = function(self, skill, tries)
  if self:getStorageValue(910158) ~= 1 then
    return tries
  end

  return math.floor((tries * 1.5) + 0.5)
end

ec:register()
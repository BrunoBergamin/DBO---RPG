local ec = EventCallback

ec.onGainExperience = function(self, source, exp, rawExp)
  if not source or not source:isMonster() or self:getStorageValue(910168) ~= 1 then
    return exp
  end

  return math.floor((exp * 1.15) + 0.5)
end

ec:register()
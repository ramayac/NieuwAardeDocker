
local params = ...

params.gtable.music = {}
params.gtable.music.main = CreateSound("NieuweAarde-Building"):Pitch(1):Gain(0.5):Looping(true)
params.gtable.music.fight = CreateSound("NieuweAarde-Monsters"):Pitch(1):Gain(0):Looping(true)
  
al.SourcePlayv({params.gtable.music.main.id:get(), params.gtable.music.fight.id:get()})

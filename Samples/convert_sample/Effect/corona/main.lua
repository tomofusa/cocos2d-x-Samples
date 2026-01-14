-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------
require('SsPlayer')

require('data.effect003_explosion')
require('data.effect002_heavyblow')



-- Your code here
-- SsPlayerのオブジェクトを作成します
local ssplayer = SsPlayer.new()

-- 使用するアニメーションを登録します
-- ここでイメージが読み込まれ内部に保管されます
ssplayer:addAnimation( effect003_explosion_animation, effect003_explosion_images, "data/" )
ssplayer:addAnimation( effect002_heavyblow_animation, effect002_heavyblow_images, "data/" )

-- アニメーションオブジェクトを作成します
-- 返されるオブジェクトは DisplayObject として扱えます
local anime1 = ssplayer:newObject()
local anime2 = ssplayer:newObject()
anime1.x = 270
anime1.y = 640
anime2.x = 270
anime2.y = 640


-- 再生するアニメーションを設定します
anime1:setAnimation( effect003_explosion_animation )
anime1.loop = 0			-- アニメーションを無限ループ
anime1.timeScale = 1.0	-- アニメーションの再生スピード

anime2:setAnimation( effect002_heavyblow_animation )
anime2.loop = 0			-- アニメーションを無限ループ
anime2.timeScale = 1.0	-- アニメーションの再生スピード

-- アニメーション再生開始
anime1:play()
anime2:play()

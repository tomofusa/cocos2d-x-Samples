-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------
require('SsPlayer')

require('data.robo_01_Gurad')


-- Your code here
-- SsPlayerのオブジェクトを作成します
local ssplayer = SsPlayer.new()

-- 使用するアニメーションを登録します
-- ここでイメージが読み込まれ内部に保管されます
ssplayer:addAnimation( robo_01_Gurad_animation, robo_01_Gurad_images, "data/" )

-- アニメーションオブジェクトを作成します
-- 返されるオブジェクトは DisplayObject として扱えます
local anime = ssplayer:newObject()
anime.x = 270
anime.y = 640

-- 再生するアニメーションを設定します
anime:setAnimation( robo_01_Gurad_animation )
anime.loop = 0			-- アニメーションを無限ループ
anime.timeScale = 1.0	-- アニメーションの再生スピード

-- アニメーション再生開始
anime:play()

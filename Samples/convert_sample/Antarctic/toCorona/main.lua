-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------
require('SsPlayer')

require('data.antarctic3_anime1')


-- Your code here
-- SsPlayerのオブジェクトを作成します
local ssplayer = SsPlayer.new()

-- 使用するアニメーションを登録します
-- ここでイメージが読み込まれ内部に保管されます
ssplayer:addAnimation( antarctic3_anime1_animation, antarctic3_anime1_images, "data/" )

-- アニメーションオブジェクトを作成します
-- 返されるオブジェクトは DisplayObject として扱えます
local anime = ssplayer:newObject()
anime.x = 120
anime.y = 50

-- 再生するアニメーションを設定します
anime:setAnimation( antarctic3_anime1_animation )
anime.loop = 0			-- アニメーションを無限ループ
anime.timeScale = 1.0	-- アニメーションの再生スピード

-- アニメーション再生開始
anime:play()

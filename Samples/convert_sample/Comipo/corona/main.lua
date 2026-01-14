-----------------------------------------------------------------------------------------
--
-- main.lua
--
-----------------------------------------------------------------------------------------
require('SsPlayer')

require('data.run_run')


-- Your code here
-- SsPlayerのオブジェクトを作成します
local ssplayer = SsPlayer.new()

-- 使用するアニメーションを登録します
-- ここでイメージが読み込まれ内部に保管されます
ssplayer:addAnimation( run_run_animation, run_run_images, "data/" )

-- アニメーションオブジェクトを作成します
-- 返されるオブジェクトは DisplayObject として扱えます
local anime = ssplayer:newObject()
anime.x = 270
anime.y = 640

-- 再生するアニメーションを設定します
anime:setAnimation( run_run_animation )
anime.loop = 0			-- アニメーションを無限ループ
anime.timeScale = 1.0	-- アニメーションの再生スピード

-- アニメーション再生開始
anime:play()

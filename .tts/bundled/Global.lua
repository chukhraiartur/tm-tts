--[[
TODO
!автоматизация торговли с колониями
!автовыкладывание нейтральных делегатов
!переделать делегатов как в правилах
!перенести счетчики показателей в глобальный скрипт

!подключить генератор полей
^^венера 2+
^^луна+
^^меркурий-
^^эпилог+
^бетермент++
^идес++
^роб антиллес++
^солярис++
^ядерный удар++
^повестка дня+
^"аукцион" проектов?

улучшения
*добавить описания партий
*сортировка порядка тайлов
*генерировать названия на карте (для генератора карт)
*логировать все
*^	политику, колонии, параметры, карты
*во время драфта рисовать стрелку направления драфта на верхней руке
*вывод прогресса драфта в панель готовности
*"ушки" в стопке океанов вместо жетонов

баги
#обновление UI при возобновлении игры
+#перещитывать политику при загрузке

#"техники борьбы с опустыниванием" не переведена (pathfinders_prolog)
#неправильный текст на Bio-Sol (pathfinders_corp)
#неправильный текст на Odyssey (pathfinders_corp)
#неправильный текст на Polaris (pathfinders_corp)
#на Utopia нет M€ (crisis_corp)
#хакеры - машинный перевод (underworld_proj)
]]
--[[
+База
+Эра корпораций
+Пролог
+Венера
+Колонии
+Кризис

+Первооткрыватели
+Арес
+Подземный мир
+Спонсорство
Меркурий vs Марс
Эпилог
Венера 2.0
Луна
Высокая орбита

Бетермент
Идес
Роб Антиллес
Солярис
Ядерный удар
]]
--[[
getObjectFromGUID()
67a37b
objs.politicTile = getObjectFromGUID("174043")
objs.eventTile = getObjectFromGUID("debba0")
Wait.time(function()
end, 1)
]]

STEP = -1
objs = {}
deckPos = {
	project = {{-21.29, 1.46, 11.62}, {0.00, 180.00, 180.00}},
	corporation = {{-58.00, 2.00, 19.00}, {0.00, 180.00, 180.00}},
	prolog = {{-58.00, 2.00, 23.00}, {0.00, 180.00, 180.00}},
	event = {{-58.00, 2.00, 27.00}, {0.00, 90.00, 180.00}},
	milstone = {{-58.0, 2.00, 31.00}, {0.00, 90.00, 180.00}},
	award = {{-56.00, 2.00, 31.00}, {0.00, 90.00, 180.00}},
	sponsor = {{-60.00, 2.00, 31.00}, {0.00, 90.00, 180.00}}
}
DLCBoxCard = {
	base = {guid = "e660e5", content = {  -- база
		{name = "Колода проектов", pos = deckPos.project},
		{name = "Колода корпораций", pos = deckPos.corporation},
		{name = "Стопка достижений", pos = deckPos.milstone},
		{name = "Стопка наград", pos = deckPos.award},
		{name = "Жетоны спонсорства", pos = deckPos.sponsor}
	}},
	eraCorp = {guid = "637217", content = {  -- эра корпораций
		{name = 'Проекты "Эра корпораций"', pos = deckPos.project},
		{name = 'Корпорации "Эра корпораций"', pos = deckPos.corporation},
		{name = "Промо карты", pos = deckPos.project}
	}},
	prologe = {guid = "f75867", content = {  -- пролог
		{name = 'Проекты "Пролог"', pos = deckPos.project},
		{name = 'Корпорации "Пролог"', pos = deckPos.corporation},
		{name = 'Прологи "Пролог"', pos = deckPos.prolog},
		{name = "Подборщики партнеров по покупке", pos = deckPos.sponsor}
	}},
	venus = {guid = "3340b2", content = {  -- венера
		{name = 'Проекты "Венера"', pos = deckPos.project},
		{name = 'Корпорации "Венера"', pos = deckPos.corporation},
		{name = "Авиатор", pos = deckPos.milstone},
		{name = "Венерианец", pos = deckPos.award},
		{name = "Венерианские Гига-Буры", pos = deckPos.sponsor}
	}},
	colony = {guid = "9a3d5a", content = {  -- колонии
		{name = 'Проекты "Колонии"', pos = deckPos.project},
		{name = 'Корпорации "Колонии"', pos = deckPos.corporation},
		{name = 'Жетоны спонсорства "Колонии"', pos = deckPos.sponsor},
		{name = 'Пионер', pos = deckPos.milstone}
	}},
	crisis = {guid = "9f688b", content = {  -- кризис
		{name = 'Проекты "Кризис"', pos = deckPos.project},
		{name = 'Корпорации "Кризис"', pos = deckPos.corporation},
		{name = 'События "Кризис"', pos = deckPos.event},
		{name = "Политик", pos = deckPos.milstone},
		{name = 'Жетоны спонсорства "Кризис"', pos = deckPos.sponsor}
	}},
	pathfinders = {guid = "4c6c45", content = {  -- первооткрыватели
		{name = 'Проекты "Первооткрыватели"', pos = deckPos.project},
		{name = 'Корпорации "Первооткрыватели"', pos = deckPos.corporation},
		{name = 'Прологи "Первооткрыватели"', pos = deckPos.prolog},
		{name = 'События "Первооткрыватели"', pos = deckPos.event}
	}},
	ares = {guid = "7acbfe", content = {  -- арес
		{name = 'Проекты "Арес"', pos = deckPos.project},
		{name = 'Усиление пылевых бурь', pos = {{-2.57, 1.06, 13.29}, {0.00, 165.00, 0.00}}},
		{name = 'Усиление эрозии', pos = {{13.42, 1.06, 4.95}, {0.00, 180.00, 0.00}}}
	}},
	underworld = {guid = "0e8d4c", content = {  -- подземный мир
		{name = 'Проекты "Подземный мир"', pos = deckPos.project},
		{name = 'Корпорации "Подземный мир"', pos = deckPos.corporation},
		{name = 'Прологи "Подземный мир"', pos = deckPos.prolog},
		{name = 'События "Подземный мир"', pos = deckPos.event},
		{name = "Туннельщик", pos = deckPos.milstone},
		{name = 'Стопка наград "Подземный мир"', pos = deckPos.award}
	}},
	sponsorship = {guid = "39be6a", content = {  -- спонсорство
		{name = 'Спонсорство', pos = {{-7.95, 1.06, -10.55}, {0.00, 180.00, 0.00}}},  -- переместить в выкладку тайлов
		{name = 'Жетоны спонсорства', pos = deckPos.sponsor}
	}},
	randomMA = {guid = "39be6a", content = {  -- случайные достижения и награды
		{name = 'Стопка достижений', pos = deckPos.milstone},
		{name = 'Стопка наград', pos = deckPos.award}
	}}
}
PLData = {
	Clr2Name = {
		White = "Белый",
		Red = "Красный",
		Yellow = "Желтый",
		Green = "Зеленый",
		Blue = "Синий"
	},
	Name2Clr = {
		["Белый"] = "White",
		["Красный"] = "Red",
		["Желтый"] = "Yellow",
		["Зеленый"] = "Green",
		["Синий"] = "Blue"
	},
	readyRokets = {
		{
			White = "c5ccb8",
			Red = "9a43e6",
			Yellow = "80e59b",
			Green = "df9c0d",
			Blue = "8a3e15"
		},
		{
			White = "6a16d5",
			Red = "c71edc",
			Yellow = "1290fb",
			Green = "6fbe62",
			Blue = "da0da0"
		}
	},
	resLists = {
		White = "3c2ce3",
		Red = "361498",
		Yellow = "f5b199",
		Green = "777c48",
		Blue = "e8af76"
	},
	handPos = {
		White = {{46.69, 3, -16.28}, {0.00, 270.00, 0.00}},
		Red = {{2.80, 3, -42.09}, {0.00, 0.00, 0.00}},
		Yellow = {{-29.41, 3, -42.09}, {0.00, 0.00, 0.00}},
		Green = {{-30.01, 3, 42.07}, {0.00, 180.00, 0.00}},
		Blue = {{2.50, 3, 42.11}, {0.00, 180.00, 0.00}}
	},
	colorMarkerBag = {
		White = "4d3813",
		Red = "12c991",
		Yellow = "534757",
		Green = "6ae624",
		Blue = "7e9299"
	},
	cityMarkerBag = {
		White = "73ddfc",
		Red = "129e98",
		Yellow = "5d8831",
		Green = "09b7a5",
		Blue = "869ca2"
	}
}
Turns.enable = false
locker = {"9354f9", "d68373", "961278", "6a8317", "4265e6", "67a37b", "317983", "bcde74", "909ee9", "d3468a", "c3eb5f", "2be370", "5368d3", "e7f466", "1df3c5", "8f0349", "37d67b", "cbd6ad", "6d2f58", "3e934d", "95911b"}
Notes.setNotes('ИНСТРУКЦИЯ К СТОЛУ\n\nРейтинг измеряется не кубиком, а счетчиком рядом с планшетом игрока\nДля обозначения своей готовности/паса переключите ракету в нужное состояние\nПри нажатии на "СБРОС" сбрасывается только ваша малая рука по нужным стопкам\n\nВ игре все выполняется автоматически, кроме разыгрывания карт событий и выкладывания нейтральных делегатов\n\nПриятной игры!\n\n\n\n\n\n\n\n\n\nBy 4EPBRK_6RK_6RK')
--setTip('ИНСТРУКЦИЯ К СТОЛУ', 'Рейтинг измеряется не кубиком, а счетчиком рядом с планшетом игрока\nДля обозначения своей готовности/паса переключите ракету в нужное состояние\nПри нажатии на "СБРОС" сбрасывается только ваша малая рука по нужным стопкам\n\nВ игре все выполняется автоматически, кроме разыгрывания карт событий и выкладывания нейтральных делегатов\n\nПриятной игры!\n\n\n\n\n\n\n\n\n\nBy 4EPBRK_6RK_6RK')



function setup()  -- подготовка игры
	setLogs()  -- создание вкладок логов
	
	Notes.setNotes("")
	STEP = 0
	generation = 1
	printToAll("")
	broadcastToAll("►    ".. generation .." ПОКОЛЕНИЕ!")
	printToAll("")
	
	getObjectFromGUID("a63f90").setDescription(generation)  -- установка кубика поколений
	configs = getObjectFromGUID("86fef0").getTable("config")  -- получение настроек игры
	getObjectFromGUID("86fef0").destroy()
	log(configs)
	
	
	setPlayerTurns()  -- запоминание сидящих игроков
	setUI()  -- установка интерфейса
	mapSelect()  -- выбор поля
	placeTiles()  -- раскладка полей
	placeColonys()  -- раскладка колоний
	placeCrisis()  -- расстановка делегатов
	addTiles()  -- добавление специальных тайлов
	cardSetup()  -- сбор колод и выдача карт
	cardDeal()  -- выдача карт
	tokenSetup()  -- сбор наград и спонсоров
	moveFirstPlayerToken(playersTurns[math.random(#playersTurns)])  -- определение первого игрока
	setRockets(2)  -- отключение всех рокет
	
	Wait.time(function()
		if configs.controlStart > 0 then
			controlStart()  -- настраиваемый старт
		else
			buyCard() -- фаза исследований (покупка карт)
		end
	end, 3)
	
	log("")
end

function buyCard() -- фаза исследований (покупка карт)
	STEP = 1
	printToAll("")
	broadcastToAll("► Фаза исследований!")
	setRockets(2)
	if generation == 0 then
		--Notes.setNotes('ФАЗА ПОДГОТОВКИ\n\nВыберите 1 корпорацию и 2 пролога, разыграйте их и выложите в заготовленных для них местах (прологи разыгрываются в порядке ходов)\nВыберите и купите желаемые проекты из 10 карт в руке (каждая стоит 3 M$)\n\nПри готовности переключите ракету в 1 состояние "Активен!"')
		setTip('ФАЗА ПОДГОТОВКИ', 'Выберите 1 корпорацию и 2 пролога, разыграйте их и выложите в заготовленных для них местах (прологи разыгрываются в порядке ходов)\nВыберите и купите желаемые проекты из 10 карт в руке (каждая стоит 3 M$)\n\nПри готовности переключите ракету в 1 состояние "Активен!"')
	else
		--Notes.setNotes('ФАЗА ИССЛЕДОВАНИЙ\n\nВыберите и купите желаемые проекты из 4 карт в руке (каждая стоит 3 M$)\n\nПри готовности переключите ракету в 1 состояние "Активен!"')
		setTip('ФАЗА ИССЛЕДОВАНИЙ', 'Выберите и купите желаемые проекты из 4 карт в руке (каждая стоит 3 M$)\n\nПри готовности переключите ракету в 1 состояние "Активен!"')
	end
	
	Wait.condition(function()
		updateTurns()
		actions()  -- фаза действий
	end, function()
		return allReady(1)  -- ожидание готовности
	end)
end

function actions()  -- фаза действий
	STEP = 2
	printToAll("")
	broadcastToAll("► Фаза действий!")
	Turns.enable = true
	Turns.reverse_order = configs.altTurns == true and generation%2 == 1  -- чередование хода: нечетные поколения против часовой
	if configs.altTurns then
		if Turns.reverse_order then
			printToAll("Ход передается против часовой ( → )")
		else
			printToAll("Ход передается по часовой ( ← )")
		end
	end
	Turns.turn_color = getObjectFromGUID("2f276a").getDescription()
	--Notes.setNotes('ФАЗА ДЕЙСТВИЙ\n\nВ этой фазе вы можете разыгрывать карты проектов, выполнять стандартные проекты и действия с карт\nЗа свой ход вы можете совершить 1 или 2 действия\nЕсли вы пасуете, переключите ракету во 2 состояние "Пас" и ждите пока спасуют оставшиеся игроки')
	setTip('ФАЗА ДЕЙСТВИЙ', 'В этой фазе вы можете разыгрывать карты проектов, выполнять стандартные проекты и действия с карт\nЗа свой ход вы можете совершить 1 или 2 действия\nЕсли вы пасуете, переключите ракету во 2 состояние "Пас" и ждите пока спасуют оставшиеся игроки')
	
	Wait.condition(function()
		Turns.enable = false
		automatisation()  -- окончание фазы действий и выполнение остальных действий
	end, function()
		-- пропуск спасовавших игроков
		return allReady(2)  -- ожидание паса
	end)
end

function automatisation()  -- автоматизация всего что можно
	STEP = 3
	flipActionMarkers()  -- переворот жетончиков действий

	-- производство
	NotLog.log("ResLog", "\nПРОИЗВОДСТВО\n(".. generation .." поколения)", false)
	for _, player in pairs(playersTurns) do
		local prev = GOG(PLData.resLists[player]).call("Get")
		GOG(PLData.resLists[player]).call("Generate")
		Wait.time(function()
			local after = GOG(PLData.resLists[player]).call("Get")  -- логгирование производства
			NotLog.log("ResLog", "[".. player .."]   M€: ".. prev["Мега Кредиты"].c .." -> ".. after["Мега Кредиты"].c .." (".. prev["Мега Кредиты"].p .." + ".. GOG(PLData.resLists[player]).getVar("RT") .."РТ), Сталь: ".. prev["Сталь"].c .." -> ".. after["Сталь"].c .." (".. prev["Сталь"].p .."), Титан: ".. prev["Титан"].c .." -> ".. after["Титан"].c .." (".. prev["Титан"].p .."), Растения: ".. prev["Растения"].c .." -> ".. after["Растения"].c .." (".. prev["Растения"].p .."), Энергия: ".. prev["Энергия"].c .." -> ".. after["Энергия"].c .." (".. prev["Энергия"].p .."), Тепло: ".. prev["Тепло"].c .." -> ".. after["Тепло"].c .." (".. prev["Тепло"].p ..")")
		end, 0.1)
	end
	Wait.time(function()
		NotLog.log("ResLog", "", false)
	end, 0.2)
	
	-- проверка конца игры
	if configs.reqVenus then
		endGame = GOG("c9adc5").getVar("index") + GOG("4fdd36").getVar("index") + GOG("d6af9e").getVar("holdOcean") + GOG("9d6aeb").getVar("index") -3 == 0
	else
		endGame = GOG("c9adc5").getVar("index") + GOG("4fdd36").getVar("index") + GOG("d6af9e").getVar("holdOcean") -2 == 0
	end
	if endGame then
		broadcastToAll("")
		broadcastToAll("Игра окончена!")
		gameOver()
	else
		if configs.colony then  -- возвращаются торговые флоты
			objs.colonyHub.call("returnShips")
		end
		colonyMarkerMove()  -- движение курсов на колониях
		govermentSupport()  -- правительственная поддержка
		
		if configs.crisis then  -- политика
			if configs.minusrt then
				for i, PL in ipairs(playersTurns) do
					Wait.time(function()
						GOG(PLData.resLists[PL]).setVar("RT", math.max(0, GOG(PLData.resLists[PL]).getVar("RT") - 1))
						GOG(PLData.resLists[PL]).call("RTupd")
					end, i)
				end
			end
			
			Wait.time(function()
				solarStage()  -- фаза солнечной системы
			end, 1)
		else
			reserch() -- фаза исследований (подготовка)
		end
	end
end

function gameOver()  -- конец игры: подсказка и скрытие панели готовности
	STEP = 6
	-- почему конец: какие параметры требуются с учетом Венеры
	local reason = "Температура, кислород и океаны на максимуме"
	if configs.venus and configs.reqVenus then
		reason = "Температура, кислород, океаны и Венера на максимуме"
	elseif configs.venus then
		reason = reason .." (Венера для конца игры не нужна)"
	end

	-- что по правилам не проводится в последнем поколении
	local skipped = ""
	if configs.colony then skipped = skipped .."\n- торговые флоты и курсы колоний не двигаются" end
	if configs.support then skipped = skipped .."\n- правительственная поддержка" end
	if configs.crisis then skipped = skipped .."\n- фаза Кризиса: без -1 РТ, глобального события и нового председателя" end
	if skipped ~= "" then skipped = "\n\nНе проводятся:".. skipped end

	-- подсчет очков
	local score = "РТ, достижения, награды, озеленение (1 за тайл), города (1 за каждое соседнее озеленение), карты"
	if configs.underworld then score = score ..", коррупция (по правилам Подземного мира)" end

	local text = reason ..", производство выполнено. Поколение ".. generation .." последнее."
		.. skipped
		.."\n\nПеред подсчетом каждый игрок по порядку хода может превратить растения в озеленение."
		.."\n\nОчки: ".. score .."."

	Global.UI.setAttribute("TipPanel", "height", "460")  -- текст длиннее обычной подсказки
	setTip('ИГРА ОКОНЧЕНА', text)
	printToAll("[b]ИГРА ОКОНЧЕНА[/b]\n".. text, {1, 0.8, 0.3})  -- в чате текст не пропадет
	Global.UI.hide("ActivePanel")
end
function solarStage()  -- фаза солнечной системы
	STEP = 4
	printToAll("")
	if generation ~= 1 then
		broadcastToAll("► Выполните событие!")  -- выполнение события
		--Notes.setNotes('РАЗЫГРЫВАНИЕ КАРТЫ ГЛОБАЛЬНОГО СОБЫТИЯ\n\nПрочитайте и выполните глобальное событие на правой карте на поле событий с учетов вашего влияния (влияние можно посмотреть в чате)\n\nВыложите верхнего нейтрального делегата с левой карты собития и нижнего с правой\n\nПри готовности переключите ракету в 1 состояние "Активен!"')
		setTip('РАЗЫГРЫВАНИЕ КАРТЫ ГЛОБАЛЬНОГО СОБЫТИЯ', 'Прочитайте и выполните глобальное событие на правой карте на поле событий с учетов вашего влияния (влияние можно посмотреть в чате)\n\nВыложите верхнего нейтрального делегата с левой карты собития и нижнего с правой\n\nПри готовности переключите ракету в 1 состояние "Активен!"')
		
		if not pcall(function()
			objs.politicTile.call("influenceScore")
			if type(objs.politicTile.getTable("influence")) == "table" then
				printToAll("   Влияние игроков:")
				for clr, score in pairs(objs.politicTile.getTable("influence")) do
					printToAll("      ".. clr .." - ".. score)
				end
			else
				log("influence не является массивом!")
			end
		end) then log("Ошибка в influenceScore!") end
	else
		eventSkip = true
	end
	
	
	Wait.condition(function()  -- выполнение оставшихся действий
		eventSkip = nil
		printToAll("[b]Выложите новых нейтральных делегатов[/b]")
		eventMove()  -- перемещение карт событий
		if not pcall(function() objs.politicTile.call("selectPresident") end) then log("Ошибка в selectPresident!") end  -- новый председатель
		if not pcall(function() objs.politicTile.call("refillLobby") end) then log("Ошибка в refillLobby!") end  -- заполнение очереди
		
		reserch() -- фаза исследований (подготовка)
	end, function()
		return eventSkip or allReady(1)  -- ожидание готовности
	end)
end

function reserch() -- фаза исследований (подготовка)
	STEP = 5
	generation = generation + 1  -- перемещение жетона поколений
	getObjectFromGUID("a63f90").setDescription(generation)
	printToAll("")
	printToAll("")
	broadcastToAll("►    ".. generation .." ПОКОЛЕНИЕ!")
	printToAll("")
	
	nextFirstPlayer()  -- определение первого игрока
	deal4card()  -- выдача карт
	if configs.draft then
		--Notes.setNotes('ДРАФТ ПРОЕКТОВ\n\nПосле получения карт выберите 1 и передайте остальные (для выбора, переместите карту из руки в зону над ней), повторяйте пока вам не передадут последнюю карту. Теперь это ваши карты для покупки, выберите и купите нужные.')
		setTip('ДРАФТ ПРОЕКТОВ', 'Перетащите 1 карту из руки в драфтовую зону под рукой и нажмите кнопку драфта справа (станет зеленой). Когда все будут готовы, оставшиеся карты уйдут соседу. Повторяйте, пока не наберете 4 карты, затем купите нужные.')
		spawnDraftHand()
		startDraft()
	else
		buyCard() -- этап покупки карт
	end
end



function setPlayerTurns()  -- запоминание сидящих игроков
	local cube = {White = "Белый", Red = "[FF0200]Красный", Yellow = "[FFFC00]Желтый", Green = "[09D900]Зеленый", Blue = "[0076FF]Синий"}

	local restored = playersTurns ~= nil and #playersTurns > 0  -- загрузка сохранения: игроки уже известны
	if not restored then playersTurns = {} end
	for clr, nm in pairs(cube) do
		if Player[clr].seated and not restored then  -- отключившийся игрок не выпадает из партии при загрузке
			table.insert(playersTurns, clr)
			Wait.time(function()
				takeName("bfa029", {name = cube[clr]})
				if GOG(PLData.resLists[clr]).getVar("RT") == 0 then
					GOG(PLData.resLists[clr]).setVar("RT", 20)
					GOG(PLData.resLists[clr]).call("RTupd")
				end
			end, #playersTurns)
		end
	end
	--table.insert(playersTurns, "Red")
	--table.insert(playersTurns, "Blue")
	log("Порядок ходов:")
	log(playersTurns)
	
	updateTurns()
	
	
	addHotkey("Готовность", function(playerColor, object, pointerPosition, isKeyUp)
		if not isKeyUp then
			toggleRocket(Player[playerColor])
		end
	end, true)
end
function setUI()  -- создание интерфейса
	XMLcolor = {
		{White = "FFFFFF", Red = "FF0000", Yellow = "FFFF00", Green = "00FF00", Blue = "0000FF"},
		{White = "888888", Red = "880000", Yellow = "888800", Green = "008800", Blue = "000088"}
	}
	UI = {[[<Panel
		id="ActivePanel"
		width="300"
		height="150"
		allowDragging="true"
		active="false"
		rectAlignment="MiddleRight"
		returnToOriginalPositionWhenReleased="false"
		padding="5 5 5 5"
		color="#00000040"
		showAnimation="SlideIn_Right"
		hideAnimation="SlideOut_Right"
		>
	<VerticalLayout>
		<Button
				id="ActiveButton"
				onClick="toggleRocket"
				fontSize="30"
				fontStyle="Bold"
				showAnimation="Grow"
				hideAnimation="Shrink"
				>
			Готов!
		</Button>
		<HorizontalLayout>]],
[[
		</HorizontalLayout>
	</VerticalLayout>
</Panel>

<Panel
		id="TipPanel"
		width="400"
		height="300"
		active="false"
		rectAlignment="LowerRight"
		color="#00000040"
		ignoreLayout="true"
		showAnimation="SlideIn_Right"
		hideAnimation="SlideOut_Right"
		offsetXY="-10 10"
		>
	<Text
			id="TipTitle"
			height="95%"
			color="#FFFFFF"
			fontSize="30"
			showAnimation="FadeIn"
			hideAnimation="FadeOut"
			alignment="UpperRight"
			>
	</Text>
	<Text
			id="TipSubTitle"
			width="95%"
			height="95%"
			color="#FFFFFF"
			fontSize="20"
			showAnimation="FadeIn"
			hideAnimation="FadeOut"
			alignment="LowerRight"
			>
	</Text>
</Panel>

<Text
		id="Title"
		color="#FFFFFF"
		fontSize="50"
		showAnimation="Grow"
		active="false"
		>
	Test
</Text>]]}

	XML = ""
	for _, clr in ipairs(Global.getVar("playersTurns")) do
		XML = XML ..[[
		<Text
				id="]].. clr ..[["
				color="#]].. XMLcolor[2][clr] ..[["
				fontSize="50"
				fontStyle="Bold"
				>
			✘
		</Text>]]
	end
	-- панель драфта: общая строка с направлением + у каждого игрока своя кнопка, видимая только ему
	local draftXML = [[
<Panel
		id="DraftPanel"
		width="300"
		height="130"
		active="false"
		allowDragging="true"
		rectAlignment="MiddleRight"
		returnToOriginalPositionWhenReleased="false"
		offsetXY="0 150"
		color="#00000000"
		>
	<Text
			id="DraftDirection"
			height="35"
			rectAlignment="UpperCenter"
			fontSize="24"
			fontStyle="Bold"
			color="#FFFFFF"
			outline="#000000"
			>
	</Text>
	<Panel
			height="95"
			rectAlignment="LowerCenter"
			color="#00000000"
			>]]
	for _, clr in ipairs(Global.getVar("playersTurns")) do
		draftXML = draftXML ..[[
	<Button
			id="Draft]].. clr ..[["
			visibility="]].. clr ..[["
			onClick="toggleDraftReady"
			fontSize="24"
			fontStyle="Bold"
			textColor="#FF4040"
			colors="#000000B0|#202020C0|#303030D0|#00000060"
			>
		Готов передать карты
	</Button>]]
	end
	draftXML = draftXML ..[[
	</Panel>
</Panel>]]

	Global.UI.setXml(UI[1] .. XML .. UI[2] .. draftXML)
	Wait.time(function()
		if STEP ~= 6 then Global.UI.show("ActivePanel") end  -- после конца игры панель готовности не нужна
	end, 1)
end
function setLogs()  -- создание вкладок логов
	log(NotLog.create("ResLog", "Лог ресурсов"))
end
function mapSelect()  -- выбор поля
	mapTile = getObjectFromGUID("317983")
	if configs.map == 4 then  -- "Рандом": случайное из трех полей
		configs.map = math.random(3)
		broadcastToAll("Случайное поле: ".. ({"База", "Эллада", "Элизий"})[configs.map])
	end
	if configs.map == 1 then
		mapTile.setPosition({0.3, 0, 0.6})
	elseif configs.map == 2 then
		mapTile.setPosition({0.3, 0.75, 0.6})
		mapTile.setRotation({0, 180, 0})
	elseif configs.map == 3 then
		mapTile.setPosition({0.3, 0.95, 0.6})
		mapTile.setRotation({0, 180, 180})
	end
end
function cardSetup()  -- сбор колод
	local decks = {}
	table.insert(decks, DLCBoxCard.base)
	for dls, activate in pairs(configs) do
		if activate then
			table.insert(decks, DLCBoxCard[dls])
			log("Добавление ".. dls)
		end
		if dls == "sponsorship" then
			break
		end
	end
	
	takeDecks(decks)
	if configs.ares == false then  -- замена карт Ареса
		takeName(DLCBoxCard.base.guid, {name = 'Базовые без "Ареса"'}).setPositionSmooth(deckPos.project[1])
		takeName(DLCBoxCard.base.guid, {name = 'Базовые без "Ареса"'}).setRotationSmooth(deckPos.project[2])
		if configs.eraCorp then  -- без Эры корпораций ее карт в колоде быть не должно
			takeName(DLCBoxCard.eraCorp.guid, {name = 'Эра корпораций без "Арес"'}).setPositionSmooth(deckPos.project[1])
			takeName(DLCBoxCard.eraCorp.guid, {name = 'Эра корпораций без "Арес"'}).setRotationSmooth(deckPos.project[2])
		end
	end
end
function cardDeal()  -- выдача карт
	Wait.time(function()
		for _, obj in ipairs(getObjectFromGUID("1ae58d").getObjects()) do  -- перемешивание и раздача начальных карт
			objs.projectDeck = obj
			obj.shuffle()
			obj.setName("Колода проектов")
			
			for __, PL in ipairs(playersTurns) do
				obj.deal(10, PL, 2)
			end
		end
		
		for _, obj in ipairs(getObjectFromGUID("2966ae").getObjects()) do  -- перемешивание и раздача остальных карт
			obj.shuffle()
			if obj.getPosition()[3] >= 18.9 and obj.getPosition()[3] <= 19.1 then
				obj.setName("Колода корпораций")
				
				for __, PL in ipairs(playersTurns) do
					obj.deal(configs.corpCount, PL, 3)
				end
			elseif obj.getPosition()[3] >= 22.9 and obj.getPosition()[3] <= 23.1 then
				obj.setName("Колода прологов")
				
				for __, PL in ipairs(playersTurns) do
					obj.deal(configs.prologeCount, PL, 4)
				end
			elseif obj.getPosition()[3] >= 26.9 and obj.getPosition()[3] <= 27.1 and configs.crisis then
				obj.setName("Колода событий")
				obj.setPositionSmooth(objs.eventTile.getPosition() + Vector(-4.20, 1, -1.72))
				obj.setRotationSmooth({0.00, 180.00, 0.00})
				Wait.time(function()
					eventMove()
				end, 2)
			elseif obj.getPosition()[3] >= 30.9 and obj.getPosition()[3] <= 31.1 and obj.getPosition()[1] >= -60.1 and obj.getPosition()[1] <= -59.9 then
				objs.sponsorDeck = obj
				objs.sponsorDeck.setName("Жетоны спонсорства")
			elseif obj.getPosition()[3] >= 30.9 and obj.getPosition()[3] <= 31.1 and obj.getPosition()[1] >= -58.1 and obj.getPosition()[1] <= -57.9 then
				objs.milstoneDeck = obj
				objs.milstoneDeck.setName("Стопка достижений")
			elseif obj.getPosition()[3] >= 30.9 and obj.getPosition()[3] <= 31.1 and obj.getPosition()[1] >= -56.1 and obj.getPosition()[1] <= -55.9 then
				objs.awardDeck = obj
				objs.awardDeck.setName("Стопка наград")
			end
		end
	end, 3)
end
function tokenSetup()  -- сбор наград и спонсоров
	Wait.time(function()
		if configs.sponsorship == true then  -- выкладывание спонсоров
			GOG("a8f658").setLock(true)
			GOG("a8f658").setPosition({-7.95, 0.9, -10.55})
			objs.sponsorDeck.shuffle()
			for i, pos in ipairs({{-14.27, 1.5, -9.62}, {-11.74, 1.5, -9.22}, {-9.21, 1.5, -9.02}, {-6.69, 1.5, -9.02}, {-4.16, 1.5, -9.22}, {-1.63, 1.5, -9.62}}) do
				Wait.time(function()
					objs.sponsorDeck.takeObject({
						position = pos,
						rotation = {0.00, 180.00, 0.00},
					})
				end, i*0.2)
				if i >= 6 - #playersTurns and configs.controlStart > 0 then
					break
				end
			end
		end
	end, 3)
	
	objs.milstonesTile = takeName(DLCBoxCard.randomMA.guid, {name = "Достижения"})  -- выкладывание планшетов для магнитиков
	objs.milstonesTile.setRotation({0, 180, 0})
	objs.milstonesTile.setLock(true)
	objs.awardsTile = takeName(DLCBoxCard.randomMA.guid, {name = "Награды"})
	objs.awardsTile.setRotation({0, 180, 0})
	objs.awardsTile.setLock(true)
	
	local MACount = 5
	if configs.venus then
		MACount = 6
	end
	
	Wait.time(function()
		objs.milstonesTile.setPosition({-7.95, 0.7, -12.24})
		objs.awardsTile.setPosition({8.46, 0.7, -12.24})
		
		local SP = {}
		for i = 1, MACount do
			table.insert(SP, {position = {-7+14*(i-1)/(MACount-1), 0, -0.1}, rotation = {0, 0, 0}, rotation_snap = true})
		end
		objs.milstonesTile.setSnapPoints(SP)
		objs.awardsTile.setSnapPoints(SP)
	end, 1)

	if configs.randomMA == true then  -- выкладывание достижений и наград
		Wait.time(function()
			objs.milstonesTile.setPosition({-7.95, 0.8, -12.24})
			objs.awardsTile.setPosition({8.46, 0.8, -12.24})
			
			objs.milstoneDeck.shuffle()
			objs.awardDeck.shuffle()
			count = MACount
			if configs.controlStart > 0 then
				count = MACount - #playersTurns
			end
			for i = 1, count do
				Wait.time(function()
					objs.milstoneDeck.takeObject({
						position = {-14.2+12.6/(MACount-1)*(i-1), 1.5, -12.15},
						rotation = {0.00, 180.00, 0.00},
					})
					Wait.time(function()
						objs.awardDeck.takeObject({
							position = {2.26+12.6/(MACount-1)*(i-1), 1.5, -12.15},
							rotation = {0.00, 180.00, 0.00},
						})
					end, (count+1)*0.2)
				end, i*0.2)
			end
		end, 4)
	end
end
function setRockets(state)  -- отключение всех рокет
	for _, roket in pairs(PLData.readyRokets[(state)%2+1]) do
		if getObjectFromGUID(roket) then
			getObjectFromGUID(roket).setState((state-1)%2+1)
			toggleRocket(Player[_], state)
		end
	end
end
function placeTiles()  -- раскладка полей
	sizes = {}
	if configs.venus then  -- запись длинн
		table.insert(sizes, 11.5)
	end
	if configs.crisis then
		table.insert(sizes, 10.5)
		table.insert(sizes, 10.5)
	end
	if configs.pathfinders then
		table.insert(sizes, 11.5)
	end
	poses = posTiles(sizes)
	
	i = 1
	if configs.venus then  -- раскладка полей
		objs.venusTile = takeName(DLCBoxCard.venus.guid, {name = "Атмосфера Венеры"})
		objs.venusTile.setPositionSmooth({-35.5-6.37, 1.52, poses[i]+3.57})
		objs.venusTile.setLock(true)
		objs.venusMarker = takeName(DLCBoxCard.venus.guid, {name = "Поле Венеры"})
		objs.venusMarker.setPositionSmooth({-35.5, 1, poses[i]})
		objs.venusMarker.setRotation({0.00, 180.00, 0.00})
		objs.venusMarker.setLock(true)
		i = i + 1
	end
	if configs.crisis then
		objs.eventTile = takeName(DLCBoxCard.crisis.guid, {name = "Поле событий"})
		objs.eventTile.setPositionSmooth({-35.5, 1, poses[i]})
		objs.eventTile.setRotation({0.00, 180.00, 0.00})
		objs.eventTile.setLock(true)
		objs.politicTile = takeName(DLCBoxCard.crisis.guid, {name = "Поле правительства"})
		objs.politicTile.setPositionSmooth({-35.5, 1, poses[i+1]})
		objs.politicTile.setRotation({0.00, 180.00, 0.00})
		objs.politicTile.setLock(true)
		i = i + 2
	end
	if configs.pathfinders then
		objs.planetTracks = takeName(DLCBoxCard.pathfinders.guid, {name = "Планетарные треки"})
		objs.planetTracks.setPositionSmooth({-35.5, 1, poses[i]})
		objs.planetTracks.setRotation({0.00, 180.00, 0.00})
		objs.planetTracks.setLock(true)
		i = i + 1
	end
	if configs.underworld then
		for _, guid in ipairs({"8f0349", "37d67b", "cbd6ad", "6d2f58", "3e934d", "d1608f", "4464b8", "66b027", "46bc95", "a3c43c"}) do
			getObjectFromGUID(guid).setPosition(getObjectFromGUID(guid).getPosition() + Vector(0, 1, 0))
			getObjectFromGUID(guid).setInvisibleTo({})
		end
	end
	
end
function placeColonys()  -- раскладка колоний
	if configs.colony then
		objs.colonyBag = takeName(DLCBoxCard.colony.guid, {name = "Колонии"})
		objs.colonyBag.setPositionSmooth({-63.00, 1.00, 0.00})
		objs.colonyBag.setLock(true)
		
		Wait.time(function()
			objs.colonyShipBag = takeName(DLCBoxCard.colony.guid, {name = "Корабли"})
			objs.colonyShipBag.setPositionSmooth({-63.00, 1.00, -2.00})
			objs.colonyShipBag.setLock(true)
			objs.colonyMarkerBag = takeName(DLCBoxCard.colony.guid, {name = "Маркеры курса"})
			objs.colonyMarkerBag.setPositionSmooth({-63.00, 1.00, -4.00})
			objs.colonyMarkerBag.setLock(true)
			
			if configs.venus then
				objs.colonyBag.putObject(takeName(DLCBoxCard.venus.guid, {name = "Титан"}))
			end
			if configs.pathfinders then
				objs.colonyBag.putObject(takeName(DLCBoxCard.pathfinders.guid, {name = "Япет"}))
				objs.colonyBag.putObject(takeName(DLCBoxCard.pathfinders.guid, {name = "Станция Ливитт"}))
			end
			if configs.underworld then
				objs.colonyBag.putObject(takeName(DLCBoxCard.underworld.guid, {name = "Амальтея"}))
				objs.colonyBag.putObject(takeName(DLCBoxCard.underworld.guid, {name = "Оберон"}))
				objs.colonyBag.putObject(takeName(DLCBoxCard.underworld.guid, {name = "Фобос"}))
			end
			
			if configs.venus or configs.crisis or configs.pathfinders then  -- разметка позиций колоний
				tilePos = -50
			else
				tilePos = -29
			end
			sizes = {5}
			for i = 1, math.max(#playersTurns+2, 5) do
				table.insert(sizes, 4.5)
			end
			poses = posTiles(sizes)
			addColonySnapPoints(tilePos, poses, math.max(#playersTurns+2, 5))

			objs.colonyHub = takeName(DLCBoxCard.colony.guid, {name = "Торговый флот"})  -- выкладывание колоний
			objs.colonyHub.setPositionSmooth({tilePos, 1.00, poses[1]})
			objs.colonyHub.setRotation({0.00, 180.00, 0.00})
			objs.colonyHub.setLock(true)
			
			objs.colonyBag.shuffle()
			if configs.controlStart > 0 then
				colonyPoses = poses
				colonytilePos = tilePos
				for i = 1, math.max(#playersTurns+2, 5)-#playersTurns do
					local tile = objs.colonyBag.takeObject()
					tile.setPositionSmooth({tilePos, 1.00, poses[i+1]})
					tile.setRotation({0.00, 180.00, 0.00})
					tile.setLock(true)
					placeColonyMarker(tile, tilePos, poses[i+1])
					log(i)
				end
				Wait.time(function()
					for _, PL in ipairs(playersTurns) do
						-- у жетонов колоний выключено "можно держать в руке": deal клал их на стол, и выбор не засчитывался
						for k = 1, configs.controlStart do
							objs.colonyBag.takeObject({position = Player[PL].getHandTransform(3).position + Vector(0, 2, 0), callback_function = function(colony)
								colony.use_hands = true
								colony.setRotation({0, Player[PL].getHandTransform(3).rotation.y + 180, 0})  -- лицом вверх, к игроку (как карты)
								colony.setPosition(Player[PL].getHandTransform(3).position)
							end})
						end
					end
				end, 2)
			else
				for i = 1, math.max(#playersTurns+2, 5) do
					local tile = objs.colonyBag.takeObject()
					tile.setPositionSmooth({tilePos, 1.00, poses[i+1]})
					tile.setRotation({0.00, 180.00, 0.00})
					tile.setLock(true)
					placeColonyMarker(tile, tilePos, poses[i+1])
				end
			end
			
			
			tilePos = -45  -- выкладывание кораблей
			sizes = {}
			for i = 1, #playersTurns do
				table.insert(sizes, 1)
			end
			shipName = {White = "Белый", Red = "Красный", Yellow = "Желтый", Green = "Зеленый", Blue = "Синий"}
			poses = posTiles(sizes)
			for i, name in ipairs(playersTurns) do
				takeName(objs.colonyShipBag, {name = shipName[name]}).setPositionSmooth({-45, 1+i*.2, 0})
			end
			
			Wait.time(function()
				objs.colonyHub.call("returnShips")
			end, 2)
		end, 1)
	end
end
function placeCrisis()  -- расстановка делегатов
	if configs.crisis then
		objs.delegats = takeName(DLCBoxCard.crisis.guid, {name = "Делегаты", position = {-63, 1, -8}})
		objs.delegats.setLock(true)
		
		Wait.time(function()
			objs.politics = takeName(DLCBoxCard.crisis.guid, {desc = "Политика", position = objs.politicTile.getPosition() + Vector(0, 0.3, 3.54), rotation = {0, 180, 0}})
			objs.politics.setLock(true)
		
			objs.liderMarker = takeName(DLCBoxCard.crisis.guid, {name = "Лидирующая партия", position = objs.politicTile.getPosition() + Vector(5.84, 1, 0.56)})

			objs.delegatsBag = {}
			objs.delegatsBag[1] = takeName(objs.delegats.guid, {desc = "Нейтральный", position = objs.politicTile.getPosition() + Vector(-2.97, 0.20, 3.65), rotation = {0, 90, 0}})
			objs.delegatsBag[2] = takeName(objs.delegats.guid, {desc = "Белый", position = objs.politicTile.getPosition() + Vector(2.91, 0.20, 3.47), rotation = {0, 90, 0}})
			objs.delegatsBag[3] = takeName(objs.delegats.guid, {desc = "Красный", position = objs.politicTile.getPosition() + Vector(4.16, 0.20, 3.47), rotation = {0, 90, 0}})
			objs.delegatsBag[4] = takeName(objs.delegats.guid, {desc = "Желтый", position = objs.politicTile.getPosition() + Vector(5.56, 0.20, 3.44), rotation = {0, 90, 0}})
			objs.delegatsBag[5] = takeName(objs.delegats.guid, {desc = "Зеленый", position = objs.politicTile.getPosition() + Vector(2.90, 0.20, 2.57), rotation = {0, 90, 0}})
			objs.delegatsBag[6] = takeName(objs.delegats.guid, {desc = "Синий", position = objs.politicTile.getPosition() + Vector(4.18, 0.20, 2.58), rotation = {0, 90, 0}})
			for _, obj in ipairs(objs.delegatsBag) do
				obj.setLock(true)
			end
			
			objs.politicTile.call("refillLobby")
		end, 2)
	end
end
function moveToSpecBag(bag)  -- все тайлы мешка дополнения - внутрь мешка "Специальные тайлы" (без кучи на столе)
	local specTilesBag = getObjectFromGUID("0d97f2")
	for _, obj in ipairs(bag.getObjects()) do
		specTilesBag.putObject(bag.takeObject({position = specTilesBag.getPosition() + Vector(0, 4, 0), smooth = false}))
	end
	bag.destruct()
end
function addTiles()  -- добавление специальных тайлов
	i = 1
	if configs.ares then  -- спецтайлы Ареса заменяют обычные
		specTilesBag = getObjectFromGUID("0d97f2")
		for _, obj in ipairs(specTilesBag.getObjects()) do
			specTilesBag.takeObject().destruct()
		end
	end
	if configs.pathfinders then
		objs.PFTiles = takeName(DLCBoxCard.pathfinders.guid, {name = 'Тайлы "Первооткрыватели"'})
		moveToSpecBag(objs.PFTiles)
	end
	
	if configs.ares then
		objs.aresTiles = takeName(DLCBoxCard.ares.guid, {name = 'Тайлы "Арес"'})
		local tilePos = {}  -- выкладывание песчанных бурь: разные случайные клетки
		local freeHexes = {}
		for n = 1, 61 do table.insert(freeHexes, n) end
		for i = 1, math.min(3, 6-#playersTurns) do  -- 3/2/1 буря при 1-3/4/5 игроках, как в правилах
			table.insert(tilePos, table.remove(freeHexes, math.random(#freeHexes)))  -- взятая клетка больше не выпадет
		end
		for _, pos in ipairs(tilePos) do
			local tile = takeName(objs.aresTiles.guid, {name = 'Пылевая буря'})
			pos = hexGrid(pos)
			pos[2] = pos[2] + 1
			tile.setPosition(pos)
			tile.setRotation({0, 270, 0})
		end
		
		moveToSpecBag(objs.aresTiles)  -- остальные тайлы Ареса, включая эрозии
		
		-- эрозии и пылевые бури срабатывают сами на 3-м и 6-м океане из мешка (aresOceanTaken)
	end
	
	if configs.underworld then
		objs.groundRes = takeName(DLCBoxCard.underworld.guid, {name = 'Подземные ресурсы', callback_function = function(bag)
			objs.groundRes = groundResourcesCards(bag)
		end})
		objs.groundRes.setPosition({-8.50, 1.00, -6.50})
		objs.groundRes.setRotation({0.00, 180.00, 0.00})
		objs.groundRes.setLock(true)
		
		objs.excavationBag = takeName(DLCBoxCard.underworld.guid, {name = 'Маркеры раскопок', callback_function = function(bag)
			objs.excavationBag = flatExcavationMarkers(bag)
		end})
		objs.excavationBag.setPosition({-9.00, 1.00, -4.50})
		objs.excavationBag.setRotation({0.00, 180.00, 0.00})
		objs.excavationBag.setLock(true)
	end
end
GROUND_RES_CARD_SCALE = 0.2612  -- карта 0.8 x 0.8, как прежний уменьшенный жетон (замерено в TTS)
GROUND_RES_DECK_ID = 7700       -- номера CustomDeck карт ресурсов: не пересекаются с колодами мода
function groundResourcesCards(bag)  -- жетоны в мешке "Подземные ресурсы" -> карты рубашкой "?" вверх
	-- разные жетоны в стопку не складываются (TTS стакает только одинаковые), а карты складываются в стопку любые;
	-- мешок остается: закреплен и сам перемешивает
	local data = bag.getData()
	local ids, n, cards = {}, 0, {}  -- картинка ресурса -> номер CustomDeck
	for _, res in ipairs(data.ContainedObjects or {}) do
		local img, p = res.CustomImage, res.Transform
		if not ids[img.ImageURL] then
			n = n + 1
			ids[img.ImageURL] = GROUND_RES_DECK_ID + n
		end
		local id = ids[img.ImageURL]
		table.insert(cards, {Name = "Card", CardID = id * 100, Hands = false, HideWhenFaceDown = true,
			Transform = {posX = p.posX, posY = p.posY, posZ = p.posZ, rotX = 0, rotY = 180, rotZ = 180,
				scaleX = GROUND_RES_CARD_SCALE, scaleY = 1, scaleZ = GROUND_RES_CARD_SCALE},
			CustomDeck = {[id] = {FaceURL = img.ImageURL, BackURL = img.ImageSecondaryURL,
				NumWidth = 1, NumHeight = 1, BackIsHidden = true, UniqueBack = false, Type = 1}}})
	end
	data.ContainedObjects = cards
	bag.destruct()  -- содержимое мешка не поменять на месте: мешок пересоздается
	return spawnObjectData({data = data})
end
function isGroundRes(obj)  -- карта или стопка карт подземных ресурсов
	if obj == nil or (obj.type ~= "Card" and obj.type ~= "Deck") then return false end
	local data = obj.getData()
	local id = obj.type == "Card" and data.CardID or (data.DeckIDs or {})[1]
	return id ~= nil and math.floor(id / 100) > GROUND_RES_DECK_ID and math.floor(id / 100) < GROUND_RES_DECK_ID + 100
end
GROUND_RES_BAG = "Подземные ресурсы"  -- мешок, откуда берут карты ресурсов
function onObjectEnterContainer(container, obj)  -- карту вернули в мешок: перемешать
	if container.getName() == GROUND_RES_BAG and container.type == "Bag" then
		Wait.time(function() if container ~= nil and not container.isDestroyed() then container.shuffle() end end, 0.3)
	end
end
function unstackIntoBag(stack, bag)  -- разобрать стопку карт ресурсов и положить в мешок по одной рубашкой вверх
	if stack == nil or stack.isDestroyed() or bag == nil or bag.isDestroyed() then return end
	local data = stack.getData()
	local p = bag.getPosition()
	stack.destruct()
	for i, card in ipairs(data.ContainedObjects or {}) do
		local t = card.Transform
		t.posX, t.posY, t.posZ = p.x, p.y + 2 + i * 0.1, p.z
		t.rotX, t.rotZ = 0, 180
		spawnObjectData({data = card, callback_function = function(o) bag.putObject(o) end})
	end
end
GROUND_RES_STACK_RADIUS = 0.7  -- карта 0.8: отпущенная почти вплотную к стопке добавляется в нее
function stackGroundRes(obj, dropPos)  -- TTS складывает карты, только если попасть точно в центр: помогаем
	if obj == nil or obj.isDestroyed() then return end  -- уже вошла в стопку сама
	local pos = obj.getPosition()
	dropPos = dropPos or pos  -- где отпустили: с края высокой колоды карта соскальзывает дальше
	local best, bestDist = nil, GROUND_RES_STACK_RADIUS
	for _, o in ipairs(getObjects()) do
		if o ~= obj and (o.type == "Card" or o.type == "Deck") and o.held_by_color == nil then
			local p = o.getPosition()
			local d = math.min(math.sqrt((p.x - pos.x)^2 + (p.z - pos.z)^2), math.sqrt((p.x - dropPos.x)^2 + (p.z - dropPos.z)^2))
			if d < bestDist and isGroundRes(o) then best, bestDist = o, d end
		end
	end
	if best == nil then return end
	if best.type == "Deck" then
		best.putObject(obj)  -- в стопку
	else
		group({best, obj})  -- карта к карте: putObject с картой не работает, group - как клавиша G
	end
end
EXCAVATION_MARKER_SCALE = 0.2083  -- размер маркера раскопок (был 0.25 и растянут по высоте до 0.4)
EXCAVATION_MARKER_IMAGE = "https://steamusercontent-a.akamaihd.net/ugc/14334237474247455428/F9A4347AECD8175C366B58F4114D641FF3AB57CE/"  -- с толстым черным контуром (8 px): не сливается с городом
function flatExcavationMarkers(bag)  -- маркер раскопок ложится плашмя, а не встает: цвет игрока виден сверху
	local data = bag.getData()
	local marker = (data.ContainedObjects or {})[1]  -- образец в бесконечном мешке
	if not marker then return bag end
	local t, token = marker.Transform, marker.CustomImage.CustomToken
	token.StandUp = false
	marker.CustomImage.ImageURL = EXCAVATION_MARKER_IMAGE
	marker.Snap = false  -- точки гексов повернули бы маркер на 270: центрирует сам скрипт (dropExcavationMarker)
	token.Thickness = 0.2  -- как у остальных жетонов мода (было 1.0 для стоячего): тонкий при любом размере
	t.scaleX, t.scaleY, t.scaleZ = EXCAVATION_MARKER_SCALE, EXCAVATION_MARKER_SCALE, EXCAVATION_MARKER_SCALE  -- одинаково по осям: картинка без искажений
	bag.destruct()  -- образец в мешке не поменять на месте: мешок пересоздается с исправленным образцом
	return spawnObjectData({data = data})
end
function eventMove()  -- перемещение карт событий
	hitList = Physics.cast({
		origin = objs.eventTile.getPosition() + Vector(-4.20, 1, -1.72),
		direction = {0,-0.2,0},
		max_distance = 2,
	})
	eventDeckReady = false
	for _, obj in ipairs(hitList) do
		if obj.hit_object.type == "Deck" then
			eventDeckReady = true
			break
		end
	end
	if not eventDeckReady then
		hitList = Physics.cast({
			origin = objs.eventTile.getPosition() + Vector(4.30, 1, -1.72),
			direction = {0,-0.2,0},
			max_distance = 2,
		})
		for _, obj in ipairs(hitList) do
			if obj.hit_object.type == "Deck" then
				obj.hit_object.setPositionSmooth(objs.eventTile.getPosition() + Vector(-4.20, 1, -1.72))
				obj.hit_object.shuffle()
				obj.hit_object.takeObject({position = objs.eventTile.getPosition() + Vector(0.04, 1, -1.72)})
				break
			end
		end
	end
	
	
	hitList = Physics.cast({
		origin = objs.eventTile.getPosition() + Vector(0.04, 1, -1.72),
		direction = {0,-0.2,0},
		max_distance = 2,
	})
	for _, obj in ipairs(hitList) do
		if obj.hit_object.type == "Card" then
			obj.hit_object.setPositionSmooth(objs.eventTile.getPosition() + Vector(4.30, 1, -1.72))
			break
		end
	end
	
	hitList = Physics.cast({
		origin = objs.eventTile.getPosition() + Vector(-4.20, 1, -1.72),
		direction = {0,-0.2,0},
		max_distance = 2,
	})
	for _, obj in ipairs(hitList) do
		if obj.hit_object.type == "Deck" then
			obj.hit_object.takeObject({position = objs.eventTile.getPosition() + Vector(0.04, 1, -1.72)})
			break
		elseif obj.hit_object.type == "Card" then
			obj.hit_object.setPositionSmooth(objs.eventTile.getPosition() + Vector(0.04, 1, -1.72))
			break
		end
	end
end
function flipActionMarkers()  -- переворот жетончиков действий
	for _, obj in pairs(getAllObjects()) do
		if obj.getDescription() == 'Маркер действий' then
			local pos = obj.getPosition()
			pos[2] = pos[2]+0.2
			obj.setPositionSmooth(pos)
			local rot = obj.getRotation()
			rot[1] = 0
			rot[3] = 0
			obj.setRotationSmooth(rot)
		end
	end
end
function toggleRocket(player, state)  -- переключение ракеты
	if type(state) == "number" then
		local text = {"✔", "✘️"}
		Global.UI.setValue(player.color, text[state])
		Global.UI.setAttribute(player.color, "color", "#"..XMLcolor[state][player.color])
	else
		if getObjectFromGUID(PLData.readyRokets[1][player.color]) then
			getObjectFromGUID(PLData.readyRokets[1][player.color]).setState(2)
			Global.UI.setValue(player.color, "✘️")
			Global.UI.setAttribute(player.color, "color", "#"..XMLcolor[2][player.color])
		else
			if getObjectFromGUID(PLData.readyRokets[2][player.color]) then
				getObjectFromGUID(PLData.readyRokets[2][player.color]).setState(1)
				Global.UI.setValue(player.color, "✔")
				Global.UI.setAttribute(player.color, "color", "#"..XMLcolor[1][player.color])
			end
		end
	end
end
function onObjectStateChange(object, old_state_guid)  -- синхронизация интерфейса
	for i = 1, 2 do
		for clr, guid in pairs(PLData.readyRokets[i]) do
			if guid == object.guid then
				toggleRocket(Player[clr], i)
				if Turns.turn_color != clr then
					updateTurns()
				end
				break
			end
		end
	end
end
function onPlayerTurn(player, previous_player)  -- обновление ходов после смены хода
    updateTurns()  -- обновление порядка ходов
	
	if STEP == 2 then  -- лог ресурсов в начале хода
		if player then
			local res = GOG(PLData.resLists[player.color]).call("Get")
			NotLog.log("ResLog", "[".. player.color .."]   M€: ".. res["Мега Кредиты"].c .." (".. res["Мега Кредиты"].p .." + ".. GOG(PLData.resLists[player.color]).getVar("RT") .."РТ), Сталь: ".. res["Сталь"].c .." (".. res["Сталь"].p .."), Титан: ".. res["Титан"].c .." (".. res["Титан"].p .."), Растения: ".. res["Растения"].c .." (".. res["Растения"].p .."), Энергия: ".. res["Энергия"].c .." (".. res["Энергия"].p .."), Тепло: ".. res["Тепло"].c .." (".. res["Тепло"].p ..")")
		end
	end
end
function controlStart()  -- настраиваемый старт: игроки выкладывают выбранные жетоны сами и жмут "Готов"
	local kinds = {}  -- только включенные типы жетонов
	if configs.randomMA then table.insert(kinds, "ДОСТИЖЕНИЕ (на планшет достижений)") table.insert(kinds, "НАГРАДУ (на планшет наград)") end
	if configs.sponsorship then table.insert(kinds, "СПОНСОРА (к спонсорам)") end
	if configs.colony then table.insert(kinds, "КОЛОНИЮ (на свободное место в ряду колоний)") end
	setTip('ФАЗА ПОДГОТОВКИ', 'Выложите на стол по одному: '.. table.concat(kinds, ", ") ..'.\n\nЛишние жетоны оставьте в руке - они вернутся в колоду сами. Затем нажмите "Готов".')
	
	for _, PL in ipairs(playersTurns) do
		if configs.sponsorship then
			objs.sponsorDeck.deal(configs.controlStart, PL, 1)
		end
		if configs.randomMA then
			objs.milstoneDeck.deal(configs.controlStart, PL, 1)
			objs.awardDeck.deal(configs.controlStart, PL, 1)
		end
	end
	
	Wait.condition(function()
		finishControlStart()
		buyCard() -- фаза исследований (покупка карт)
	end, function()
		return allReady(1)  -- ожидание готовности
	end)
end
function finishControlStart()  -- лишние жетоны из рук в колоды, колонии игроков - на места с маркерами
	local backs = {
		["https://steamusercontent-a.akamaihd.net/ugc/28811178277742185/1E5CD93249373D9E124B2060581F43DC5BF921FF/"] = objs.sponsorDeck,
		["https://steamusercontent-a.akamaihd.net/ugc/28812445892062376/2A6C6D3AA5FC654AFFD6F3260AFAC83514571181/"] = objs.milstoneDeck,
		["https://steamusercontent-a.akamaihd.net/ugc/28812445892062293/66A0D24C0E463AED66FBB72DBA00496B34EFC9DE/"] = objs.awardDeck,
	}
	for _, color in ipairs(playersTurns) do  -- все руки игрока: остались только невыбранные жетоны
		for hand = 1, Player[color].getHandCount() do
			for __, obj in ipairs(Player[color].getHandObjects(hand) or {}) do
				if obj.type == "Card" then
					for ___, v in pairs(obj.getData().CustomDeck) do
						if backs[v.BackURL] then backs[v.BackURL].putObject(obj) end
					end
				elseif obj.getDescription() == "Колония" and configs.colony then
					obj.use_hands = false
					objs.colonyBag.putObject(obj)
				end
			end
		end
	end
	
	if configs.colony then  -- места колоний игроков: выровнять выложенную колонию или взять из мешка
		local count = math.max(#playersTurns+2, 5)
		for i = count-#playersTurns+1, count do
			local slot = Vector(colonytilePos, 1.00, colonyPoses[i+1])
			local tile = nil
			for _, obj in ipairs(getObjects()) do
				local pos = obj.getPosition()
				if obj.getDescription() == "Колония" and Vector(pos.x, 0, pos.z):distance(Vector(slot.x, 0, slot.z)) < 2.2 then
					tile = obj
					break
				end
			end
			if tile == nil then
				tile = objs.colonyBag.takeObject()
				printToAll("Пустое место колонии заполнено из мешка: ".. tile.getName())
			end
			tile.use_hands = false
			tile.setPositionSmooth(slot)
			tile.setRotation({0.00, 180.00, 0.00})
			tile.setLock(true)
			placeColonyMarker(tile, colonytilePos, colonyPoses[i+1])
		end
	end
end
INACTIVE_COLONIES = {["Титан"] = true, ["Энцелад"] = true, ["Миранда"] = true}  -- ждут карту с флоатерами / микробами / животными
function placeColonyMarker(tile, x, z)  -- маркер торгового курса: на 2-ю клетку трека или, у неактивной колонии, вне трека
	if INACTIVE_COLONIES[tile.getName()] then
		-- на картинку планеты справа: колония неактивна, colonyMarkerMove такой маркер не двигает
		objs.colonyMarkerBag.takeObject().setPositionSmooth({x+1.6, 1.5, z+0.4})
	else
		objs.colonyMarkerBag.takeObject().setPositionSmooth({x-1.47, 1.5, z-1})
	end
end
function addColonySnapPoints(tilePos, poses, count)  -- магнитные места для колоний
	local points = Global.getSnapPoints()
	for i = 1, count do
		table.insert(points, {position = {tilePos, 1.00, poses[i+1]}, rotation = {0, 180, 0}, rotation_snap = true})
	end
	Global.setSnapPoints(points)
end

function allReady(state)  -- проверка готовности игроков
	local ready = 0
	for _, player in pairs(playersTurns) do
		if getObjectFromGUID(PLData.readyRokets[state][player]) then
			ready = ready + 1
		end
	end
	return ready == #playersTurns
end

function setTip(title, subTitle)
	Global.UI.hide("TipPanel")
	Wait.time(function()
		Global.UI.setValue("TipTitle", title)
		Global.UI.setValue("TipSubTitle", subTitle)
		Global.UI.show("TipPanel")
	end, 0.4)
end

function spawnDraftHand()  -- создание рук для драфта
	draftHands = {}
	for _, color in pairs(playersTurns) do
		hand = spawnObject({
			type = "HandTrigger",
			position = PLData.handPos[color][1],
			rotation = PLData.handPos[color][2],
			scale = {6, 3, 3},
		})
		hand.setValue(color)
		table.insert(draftHands, hand)
	end
end
function removeDraftHand()  -- удаление рук для драфта
	hand = {}
	for _, color in pairs(playersTurns) do
		hand[color] = Player[color].getHandObjects(1)
	end
	
	for _, color in pairs(playersTurns) do
		hand[color] = Player[color].getHandObjects(Player[color].getHandCount())
		for __, obj in pairs(hand[color]) do
			obj.setPositionSmooth(Player[color].getHandTransform(1).position)
		end
	end
	
	for _, obj in pairs(draftHands) do
		obj.destruct()
	end
end
DRAFT_CARDS = 4  -- карт на игрока в драфте

function startDraft()  -- драфт: первый круг
	draftRound = 1  -- сколько карт должно лежать в драфтовой зоне
	draftClockwise = generation%2 == 0  -- четное поколение - по часовой, нечетное - против
	if draftClockwise then
		printToAll("Драфт по часовой ( ← )")
	else
		printToAll("Драфт против часовой ( → )")
	end
	resetDraftReady()
	Global.UI.show("DraftPanel")
	-- направление - отдельный общий текст: setValue на кнопке с visibility у хоста не обновляется
	Wait.time(function()
		Global.UI.setValue("DraftDirection", draftClockwise and "←  по часовой" or "против часовой  →")
	end, 0.3)
end
function resetDraftReady()  -- все кнопки драфта в "не готов"
	draftReady = {}
	for _, color in ipairs(playersTurns) do
		draftReady[color] = false
		updateDraftButton(color)
	end
end
function updateDraftButton(color)  -- текст кнопки драфта постоянный, готовность видна по цвету
	if draftReady[color] then
		Global.UI.setAttribute("Draft".. color, "textColor", "#40FF40")
	else
		Global.UI.setAttribute("Draft".. color, "textColor", "#FF4040")
	end
end
function toggleDraftReady(player)  -- нажатие кнопки драфта
	if draftReady == nil or draftReady[player.color] == nil then return end
	draftReady[player.color] = not draftReady[player.color]
	updateDraftButton(player.color)

	if draftReady[player.color] then
		local ready = 0
		for _, color in ipairs(playersTurns) do
			if draftReady[color] then ready = ready + 1 end
		end
		printToAll(player.color .." готов передать карты (".. ready .."/".. #playersTurns ..")")
		local waiting = {}  -- кого ждем (отключившийся игрок нажмет кнопку, когда вернется)
		for _, color in ipairs(playersTurns) do
			if not draftReady[color] then
				table.insert(waiting, Player[color].seated and color or color .." (не за столом)")
			end
		end
		if #waiting > 0 then printToAll("Драфт: ждем ".. table.concat(waiting, ", ")) end
		checkDraft()
	end
end
function checkDraft()  -- все готовы -> проверка карт и передача соседу
	for _, color in ipairs(playersTurns) do
		if not draftReady[color] then return end
	end

	local wrong = {}
	for _, color in ipairs(playersTurns) do
		local picked = #Player[color].getHandObjects(Player[color].getHandCount())
		local left = #Player[color].getHandObjects(1)
		local holding = #(Player[color].getHoldingObjects() or {})
		if picked ~= draftRound or left ~= DRAFT_CARDS - draftRound or holding > 0 then
			broadcastToColor("Драфт: в драфтовой зоне должно быть ".. draftRound .." карт(ы), в руке - ".. DRAFT_CARDS - draftRound, color, {1, 0.3, 0.3})
			draftReady[color] = false
			updateDraftButton(color)
			table.insert(wrong, color)
		end
	end
	if #wrong > 0 then
		printToAll("Драфт: проверьте карты - ".. table.concat(wrong, ", "), {1, 0.5, 0})
		return
	end

	swichHands(not draftClockwise)
	draftRound = draftRound + 1
	if draftRound == DRAFT_CARDS then  -- осталось по 1 карте: она переходит в руку сама
		Wait.time(finishDraft, 1)
	else
		printToAll("Драфт: круг ".. draftRound .."/".. DRAFT_CARDS)
		resetDraftReady()
	end
end
function finishDraft()  -- драфт завершен -> покупка карт
	Global.UI.hide("DraftPanel")
	draftReady = nil
	printToAll("Драфт завершен!")
	removeDraftHand()
	buyCard()
end
function swichHands(dir)  -- обмен руками
	hand = {}
	for _, color in pairs(playersTurns) do
		hand[color] = Player[color].getHandObjects(1)
	end
	for i, color in ipairs(playersTurns) do
		for _, obj in pairs(hand[color]) do
			if dir then
				givePl = playersTurns[(i - 2 + #playersTurns) % #playersTurns + 1]
			else
				givePl = playersTurns[i % #playersTurns + 1]
			end
			
			obj.setPosition(Player[givePl].getHandTransform(1).position)
			obj.setRotation(Player[givePl].getHandTransform(1).rotation + Vector(0, 180, 0))
		end
	end
end

PROJECT_ZONE, DISCARD_ZONE = "1ae58d", "0e0cb2"  -- зоны колоды проектов и сброса
function zoneDeck(zoneGUID)  -- колода или одиночная карта в зоне
	for _, obj in ipairs(getObjectFromGUID(zoneGUID).getObjects()) do
		if obj.type == "Deck" or obj.type == "Card" then return obj end
	end
end
function refillProjectDeck()  -- колода кончилась: сброс рубашкой вверх на место колоды и перемешать
	local discard = zoneDeck(DISCARD_ZONE)
	if not discard then return false end
	local count = discard.type == "Deck" and discard.getQuantity() or 1
	discard.setRotation(deckPos.project[2])
	discard.setPosition(deckPos.project[1])
	if discard.type == "Deck" then
		discard.shuffle()
		discard.setName("Колода проектов")
	end
	printToAll("Колода проектов закончилась: сброс (".. count .." карт) перемешан и стал новой колодой", {0.6, 0.8, 1})
	return true
end
function dealProjectQueue(queue, hand)  -- раздача по одной карте; перед каждой проверяется колода, пустая пополняется из сброса
	dealingProjects = true
	local retried = false
	local step
	step = function()
		if #queue == 0 then dealingProjects = false return end
		local src = zoneDeck(PROJECT_ZONE)
		if not src then
			if not retried then  -- зона могла еще не увидеть оставшуюся карту: перепроверить
				retried = true
				Wait.time(step, 0.5)
			elseif refillProjectDeck() then
				retried = false
				Wait.time(step, 0.7)
			else
				printToAll("Колода проектов и сброс пусты: не хватило карт - ".. #queue, {1, 0.3, 0.3})
				dealingProjects = false
			end
			return
		end
		retried = false
		local color = table.remove(queue, 1)
		if src.type == "Deck" then
			src.deal(1, color, hand)
		else  -- последняя карта колоды
			local t = Player[color].getHandTransform(hand)
			src.setRotation(t.rotation + Vector(0, 180, 0))
			src.setPosition(t.position)
		end
		Wait.frames(step, 3)
	end
	step()
end
function dealProjectsTo(params)  -- для других объектов: {color = цвет, count = число карт, hand = номер руки}
	local queue = {}
	for k = 1, params.count or 1 do table.insert(queue, params.color) end
	dealProjectQueue(queue, params.hand or 1)
end
function deal4card()  -- выдача по 4 карты; если колода кончится посреди раздачи, в нее замешивается сброс
	local queue = {}
	for _, color in ipairs(playersTurns) do  -- явно по цветам: отключившийся игрок тоже получает карты
		for k = 1, 4 do table.insert(queue, color) end
	end
	dealProjectQueue(queue, 1)
end
function scheduleDeckCheck()  -- игрок сам вытянул последнюю карту: пополнить колоду из сброса
	if deckCheckPending or dealingProjects or not STEP or STEP < 1 then return end
	deckCheckPending = true
	Wait.time(function()
		deckCheckPending = false
		if not dealingProjects and not zoneDeck(PROJECT_ZONE) then refillProjectDeck() end
	end, 1)
end
function nextFirstPlayer()  -- определение первого игрока
	FirstPlayer = getObjectFromGUID("2f276a").getDescription()
	for i, player in pairs(playersTurns) do
		if FirstPlayer == player then
			moveFirstPlayerToken(playersTurns[i % #playersTurns +1])
			log(FirstPlayer .." --> ".. playersTurns[i % #playersTurns +1])
			break
		end
	end
end
function govermentSupport()  -- правительственная поддержка
	if configs.support then
		options = {}
		if getObjectFromGUID("4fdd36").getVar("index") > 1 then table.insert(options, "Уровень кислорода") end
		if getObjectFromGUID("c9adc5").getVar("index") > 1 then table.insert(options, "Температура") end
		if getObjectFromGUID("d6af9e").getVar("holdOcean") > 0 then table.insert(options, "Количество океанов") end
		if configs.venus and configs.reqVenus and getObjectFromGUID("9d6aeb").getVar("index") > 1 then table.insert(options, "Атмосфера Венеры") end
		
		FirstPlayer = getObjectFromGUID("2f276a").getDescription()
		local chooser = FirstPlayer  -- первый игрок отключился: выбирает любой сидящий игрок
		if not Player[chooser].seated then
			for _, color in ipairs(playersTurns) do
				if Player[color].seated then chooser = color break end
			end
			broadcastToAll(playerName(FirstPlayer) .." не за столом, правительственную поддержку выбирает ".. playerName(chooser))
		end
		Player[chooser].showOptionsDialog("Какой показатель повысить?", options, 1,
			function(text, index, player_color)
				if text == "Уровень кислорода" then
					getObjectFromGUID("4fdd36").call("increaseO2")
				elseif text == "Температура" then
					getObjectFromGUID("c9adc5").call("increaseTemp")
				elseif text == "Количество океанов" then
					ocean = getObjectFromGUID("d6af9e").takeObject({position = {11.50, 2.00, 9.00}})
					Player["White"].pingTable({11.50, 1.00, 9.00})
					broadcastToAll(playerName(chooser) ..", выложи океан на поле")
				elseif text == "Атмосфера Венеры" then
					getObjectFromGUID("9d6aeb").call("increaseVenus")
				end
			end
		)
	end
end
function colonyMarkerMove()  -- движение курсов на колониях
	for _, obj in ipairs(getObjects()) do
		if obj.getName() == "Торговый курс" then
			HitList = Physics.cast({
				origin = obj.getPosition(),
				direction = {0,-0.1,0},
				max_distance = 0.4,
			})
			for __, tile in ipairs(HitList) do
				if tile.hit_object.getDescription() == "Колония" then
					cubePos = math.ceil((tile.hit_object.getPosition()[1] - obj.getPosition()[1] - 2.1) / -0.73)
					if cubePos < 6 then
						obj.setPositionSmooth(obj.getPosition() + Vector(0.73, 0, 0))
					end
				end
			end
		end
	end
end
function colonyTrade(param)  -- торговля с колонией  -- переместить проверку наличия торгового флота
	local player_color = param[1]
	local object = param[2]
	
	local PLNames = {["Белый"] = "White", ["Красный"] = "Red", ["Желтый"] = "Yellow", ["Зеленый"] = "Green", ["Синий"] = "Blue"}
	local Sales = {
		White = 0,
		Red = 0,
		Yellow = 0,
		Green = 0,
		Blue = 0
	}
	local BonusMove = {
		White = 0,
		Red = 0,
		Yellow = 0,
		Green = 0,
		Blue = 0
	}
	
	-- проверка занятости колонии
	local hitList = Physics.cast({
		origin = object.getPosition() + Vector(1.9, 1, 0.8),
		direction = {0, -1, 0},
		max_distance = 1,
	})
	local tradeReady = true
	for _, obj in ipairs(hitList) do
		if obj.hit_object.getDescription() == "Торговый флот" then
			broadcastToColor("[FF0000]Колония уже занята!", player_color)
			tradeReady = false
			break
		end
	end
	
	-- торговля с колонией
	if tradeReady then
		for _, obj in ipairs(GOG("62b7cb").getObjects()) do  -- поиск свободного флота
			if obj.getDescription() == "Торговый флот" and PLNames[obj.getName()] == player_color then
				local hitList = Physics.cast({
					origin = obj.getPosition(),
					direction = {0, -1, 0},
					max_distance = 1,
				})
				for __, tile in ipairs(Physics.cast({  -- поиск корабля в доках
							origin = obj.getPosition(),
							direction = {0, -1, 0},
							max_distance = 1})) do
					if tile.hit_object.getName() == "Торговый флот" then  -- торговля с колонией
						local PlayerResList = GOG(PLData.resLists[player_color])  -- запрос ресурса
						local PLres = PlayerResList.call("Get")
						local options = {}
						local optionsIndex = {}
						local defaultRes = 1
						for res, cost in pairs({["Мега Кредиты"] = {9, "FFAE00"}, ["Титан"] = {3, "000000"}, ["Энергия"] = {3, "B100FF"}}) do
							if PLres[res].c >= cost[1] then
								table.insert(options, "[".. cost[2] .."]".. res .." (".. PLres[res].c .."  -> ".. (PLres[res].c - cost[1] + Sales[player_color]) ..")")
								table.insert(optionsIndex, {res, cost[1]})
								if res == "Энергия" then
									defaultRes = #options
								end
							end
						end
						Player[player_color].showOptionsDialog("За какой ресурс использовать для оплаты торговли?", options, defaultRes,
							function(text, index, player_color)
								PlayerResList.call("ResNamesAdd", {name = optionsIndex[index][1], add = -optionsIndex[index][2] + Sales[player_color]})
				
				
								obj.setPositionSmooth(object.getPosition() + Vector(1.96, 0.5, 0.7))  -- перемещение флота
								
								local markers = Physics.cast({
									origin = object.getPosition() + Vector(-3.5, 0.37, -0.95),
									direction = {1, 0, 0},
									max_distance = 7,
								})
								for ___, marker in ipairs(markers) do
									if marker.hit_object.getName() == "Торговый курс" then  -- перемещение курса
										local colonyMarkerPos = -1
										if #markers > 1 then
											colonyMarkerPos = math.ceil((tile.hit_object.getPosition()[1] - markers[___-1].hit_object.getPosition()[1] - 2.1) / -0.73)
										end
										local markerPos = math.ceil((tile.hit_object.getPosition()[1] - marker.hit_object.getPosition()[1] - 2.1) / -0.73)
										marker.hit_object.setPositionSmooth(marker.hit_object.getPosition() + Vector(-0.73 * (markerPos - colonyMarkerPos -1), 0, 0))
										
										printToAll(player_color .." торгует с колонией \"".. object.getName() .."\" (торговый курс перемещается с ".. markerPos +1 .." на ".. colonyMarkerPos +2 ..")")
									end
								end
							end
						)
					end
				end
			end
		end
	end
end

NotLog = {}  -- система логгирования
function NotLog.create(id, name)
	Notes.addNotebookTab({title = name .."\n".. id, body = ""})
	return 'Вкладка логов "'.. id ..'" создана'
end
function NotLog.log(id, text, timestamp)
	for _, tab in ipairs(Notes.getNotebookTabs()) do
		if string.find(tab.title, "\n") then
			if string.sub(tab.title, string.find(tab.title, "\n")+1, -1) == id then
				if timestamp == false then
					timestamp = ""
				else
					timestamp = "[".. os.date("%H:%M:%S") .."] "
				end
				Notes.editNotebookTab({index = tab.index, body = tab.body .."\n".. timestamp .. text})
				logged = "Записано [".. id .."]: ".. text
				break
			end
		end
	end
	return logged
end


function moveFirstPlayerToken(newFirstPlayer)  -- объявление и перемещение первого игрока
	local firstPlayerTokenSpot = {White = {23.02, 2, -3.63}, Red = {15.6, 2, -17.5}, Yellow = {-15, 2, -17.4}, Green = {-14.9, 2, 18.5}, Blue = {15.6, 2, 18.5}}
	local firstPlayerTokenRot = {White = 90, Red = 180, Yellow = 180, Green = 0, Blue = 0}
	
	FPToken = getObjectFromGUID("2f276a")
	FPToken.setDescription(newFirstPlayer)
	FPToken.setPositionSmooth(firstPlayerTokenSpot[newFirstPlayer])
	FPToken.setRotationSmooth({0, firstPlayerTokenRot[newFirstPlayer], 0})
	
	broadcastToAll(playerName(newFirstPlayer) .." теперь первый игрок")
	Turns.turn_color = newFirstPlayer
end
CONDITIONAL_CARDS = {  -- карты колоды, которые идут в игру только вместе с указанным дополнением (GUID карт)
	['Проекты "Первооткрыватели"'] = {
		crisis = {
			"9b588e",  -- Зал для приема лоббистов
			"bda28a",  -- Красный город
			"437cd6",  -- База на Венере
			"72bb9e",  -- Узловая станция
			"34c93d",  -- Детоксификация почвы
			"ccd775",  -- Высокотемпературные сверхпроводники
			"ab8e41",  -- Грант, проспонсированный государством
		},
		venus = {
			"52cd35",  -- Аналитический центр
			"28448a",  -- Solarpedia
			"ac6ca7",  -- Культивация Венеры
			"6acfd7",  -- Экспедиция на поверхность Венеры
			"437cd6",  -- База на Венере
			"c12373",  -- Аэростатный урбанизм
		},
		colony = {
			"8989f3",  -- Обсерватория Пойгенса
			"e3150e",  -- Станция Кассини
			"959a68",  -- Скоординированный рейд
		},
	},
	['Корпорации "Первооткрыватели"'] = {
		crisis = {
			"9b4f3d",  -- Mars Frontier Alliance
			"f3e838",  -- Mind Set Mars
		},
		venus = {
			"6f9dd8",  -- Ambient
			"198657",  -- Robin Haulings
		},
		colony = {
			"422c3b",  -- Collegium Copernicus
			"4e44f9",  -- Adhai High Orbit Constructions
		},
	},
	['Прологи "Первооткрыватели"'] = {
		crisis = {
			"93b7a9",  -- Марсиане с опытом
			"a4de16",  -- Новая космическая гонка
		},
		venus = {
			"986260",  -- Сначала Венера
			"85feaf",  -- Ценные газы
			"6097c3",  -- Редукторы CO2
			"6b56e5",  -- Бомбардировка водородом
		},
		colony = {
			"8aa2ba",  -- Колония ключевого значения
			"6d43b3",  -- Стратегическое планирование базы
		},
	},
	['Проекты "Подземный мир"'] = {  -- по манифесту карт terraforming-mars (compatibility)
		venus = {
			"6bc0ef",  -- Экспорт удобрений
			"fae92e",  -- Линия общественного пространства (еще и Первооткрыватели)
		},
		pathfinders = {
			"fae92e",  -- Линия общественного пространства
		},
	},
	['Корпорации "Подземный мир"'] = {
		venus = {
			"70aa85",  -- Voltagon
		},
		colony = {
			"9a69cf",  -- Hecate Speditions
		},
	},
	['Прологи "Подземный мир"'] = {
		venus = {
			"2c39b7",  -- Облачный вихревой форпост
		},
		colony = {
			"1bc3d8",  -- Порт свободной торговли
			"4e8081",  -- Торговая компания Ганимеда
			"d162ea",  -- Разведка
		},
		crisis = {
			"82eaac",  -- Спонсорские выборы
		},
	},
}
function disabledCards(deckName)  -- условные карты колоды, для которых нет нужного дополнения
	local guids, seen = {}, {}  -- карта может требовать несколько дополнений
	for dlc, cards in pairs(CONDITIONAL_CARDS[deckName] or {}) do
		if not configs[dlc] then
			for _, guid in ipairs(cards) do
				if not seen[guid] then
					seen[guid] = true
					table.insert(guids, guid)
				end
			end
		end
	end
	return guids
end
function takeDeckWithoutCards(container, index, testDeck, guids)  -- колода сначала в стороне, чтобы не смешалась со стопкой
	local side = container.getPosition() + Vector(0, 4, 0)
	container.takeObject({
		index = index,
		position = side,
		rotation = testDeck.pos[2],
		smooth = false,
		callback_function = function(deck)
			for _, guid in ipairs(guids) do
				deck.takeObject({guid = guid, position = side + Vector(0, 6, 0), smooth = false, callback_function = function(card)
					card.destruct()
				end})
			end
			deck.setRotationSmooth(testDeck.pos[2])
			deck.setPositionSmooth(testDeck.pos[1])
		end,
	})
end
function takeDecks(array)  -- выкладывание колод дополнений
	for _, dlc in pairs(array) do
		container = getObjectFromGUID(dlc.guid)
		for __, testDeck in pairs(dlc.content) do
			for ___, obj in pairs(container.getObjects()) do
				if obj.name == testDeck.name then
					local skipped = disabledCards(testDeck.name)
					if #skipped > 0 then
						takeDeckWithoutCards(container, obj.index, testDeck, skipped)
					else
						container.takeObject({
							index = obj.index,
							position = testDeck.pos[1],
							rotation = testDeck.pos[2],
							smooth = true,
						})
					end
				end
			end
		end
	end
end
function posTiles(tileLengths)  -- определение позиции планшетов
    local totalLength = 0

    -- Вычисляем общую длину всех тайлов
    for _, length in ipairs(tileLengths) do
        totalLength = totalLength + length
    end

    -- Вычисляем начальную позицию для первого тайла
    local startPosition = totalLength / 2
    local currentPosition = startPosition

    -- Размещаем тайлы
    local tiles = {}
    for _, length in ipairs(tileLengths) do
        -- Позиция тайла будет смещена на половину его длины
        local centerPosition = currentPosition - length / 2
        table.insert(tiles, centerPosition)
        currentPosition = currentPosition - length
    end

    return tiles
end
function updateTurns()  -- обновление порядка ходов
	if playersTurns then
		PlOrder = {}
		for _, player in ipairs(playersTurns) do
			if getObjectFromGUID(PLData.readyRokets[1][player]) then
				table.insert(PlOrder, player)
			end
		end
		Turns.order = PlOrder
	end
	--if #Turns.order == 1 then
	--	printToAll(Turns.order[1] ..", ты последний неспасовавший игрок")
	--end
end
function takeName(cont, array)  -- доставание объекта по имени/описанию
	if type(cont) == "string" then
		container = GOG(cont)
	else
		container = cont
	end
	if type(array.name) == "string" then
		for _, obj in ipairs(container.getObjects()) do
			if obj.name == array.name then
				array.index = obj.index
				rnrt = container.takeObject(array)
				break
			end
		end
	elseif type(array.desc) == "string" then
		for _, obj in ipairs(container.getObjects()) do
			if obj.description == array.desc then
				array.index = obj.index
				rnrt = container.takeObject(array)
				break
			end
		end
	else
		rnrt = container.takeObject(array)
	end
	return rnrt
end
function hexGrid(num)
	pos = {}
	SizeMap = 5
	OX, OY = 0.27, 0.67
	SX, SY = 1.21, 2.08
	for y = 1, 2 * SizeMap - 1 do
		for x = 1, SizeMap + y - math.max(0, 2 * y - 2 * SizeMap) - 1 do
			offset = 2 * SizeMap - (SizeMap + y - math.max(0, 2 * y - 2 * SizeMap) - 1) -1
			table.insert(pos, {(offset + 2*(x-SizeMap))*SX+OX, 0, (-(y-SizeMap))*SY+OY})
		end
	end
	return pos[num]
end
CITY_TILES = {  -- спецтайлы-города дополнений: счетчики городов и подсчет !поле узнают город по описанию "Город"
	["6078ad"] = true,  -- Столица (Арес)
	["4339b3"] = true,  -- Оушен Сити (Арес)
	["fcf039"] = true,  -- Красный город (Первооткрыватели)
}
function markCityTile(obj)
	if obj and CITY_TILES[obj.getGUID()] and obj.getDescription() ~= "Город" then
		obj.setDescription("Город")
	end
end
function onObjectLeaveContainer(container, obj)  -- предмет достали из мешка или колоды
	markCityTile(obj)
	if container.type == "Deck" then scheduleDeckCheck() end
end
function sameAsBagToken(bag, obj)  -- тот же жетон, что в бесконечном мешке: тип, описание и имя (если у образца есть)
	local template = (bag.getData().ContainedObjects or {})[1]
	if template == nil or obj.getData().Name:gsub("_Stack$", "") ~= template.Name then return false end  -- стопка: Custom_Model_Stack
	if obj.getDescription() ~= (template.Description or "") then return false end
	return (template.Nickname or "") == "" or obj.getName() == template.Nickname
end
function dropStackIntoInfiniteBag(obj)  -- стопку жетонов отпустили над их бесконечным мешком: убрать ее целиком
	if obj == nil or obj.isDestroyed() then return end
	local pos = obj.getPosition()
	for _, bag in ipairs(getObjects()) do
		if bag.type == "Infinite" then
			local b = bag.getBounds()
			if math.abs(pos.x - b.center.x) <= b.size.x / 2 + 0.3 and math.abs(pos.z - b.center.z) <= b.size.z / 2 + 0.3
				and sameAsBagToken(bag, obj) then
				obj.destruct()
				return
			end
		end
	end
end
EXCAVATION_MARKER = "Маркер раскопок"  -- описание маркера раскопок
EXCAVATION_BAG = "Маркеры раскопок"    -- имя его бесконечного мешка
function tryObjectEnterContainer(container, obj)  -- бесконечный мешок уничтожает все, что в него положили: пускаем только свои тайлы
	if obj.getDescription() == EXCAVATION_MARKER then  -- маркер раскопок: только обратно в свой мешок
		return container.getName() == EXCAVATION_BAG
	end
	if container.getName() == GROUND_RES_BAG and container.type == "Bag" then  -- мешок карт ресурсов
		if not isGroundRes(obj) then return false end  -- чужое не принимает
		if obj.type == "Deck" then  -- стопку кладут в мешок: по одной карте, а не стопкой
			Wait.frames(function() unstackIntoBag(obj, container) end, 1)
			return false
		end
		if not obj.is_face_down then  -- мешок помнит сторону: класть только рубашкой "?" вверх
			local rot = obj.getRotation()
			obj.setRotation({0, rot.y, 180})
			Wait.frames(function() if obj ~= nil and not obj.isDestroyed() then container.putObject(obj) end end, 1)
			return false
		end
	end
	if container.type ~= "Infinite" then return true end
	if sameAsBagToken(container, obj) then
		if obj.getQuantity() > 1 then  -- стопку мешок сам не берет: убираем ее целиком (как по одному жетону)
			Wait.frames(function() if obj ~= nil and not obj.isDestroyed() then obj.destruct() end end, 1)
			return false
		end
		return true
	end
	broadcastToAll("«".. (obj.getName() ~= "" and obj.getName() or obj.getDescription()) .."» нельзя положить в мешок «".. container.getName() .."»: он бы пропал", {1, 0.5, 0})
	return false
end
ARES_EROSION_TRIGGER = "437195"  -- спецтайл "Эрозия" из коробки Ареса (на стол не выкладывается)
aresDone = {}  -- уже сработавшие события Ареса (сохраняется в сейве)
function onObjectPickUp(player_color, obj)
	if obj.type == "Card" then scheduleDeckCheck() end  -- могла быть последняя карта колоды
end
function aresOceanTaken(params)  -- из мешка достали океан: {count = сколько океанов уже вынуто, color = кто взял или nil}
	if not configs or not configs.ares then return end
	if params.count >= 3 and not aresDone.erosion then  -- 3-й океан: эрозии
		aresDone.erosion = true
		placeErosions(params.color)
	end
	if params.count >= 6 and not aresDone.dust then  -- 6-й океан: пылевые бури убираются, +1 РТ
		aresDone.dust = true
		removeDustStorms(params.color)
	end
end
function whoName(color)  -- имя для чата; океан мог выложить не игрок (правительство)
	return color and playerName(color) or "Правительство"
end
function onBoard(obj)  -- объект лежит на поле Марса
	local p = obj.getPosition()
	return Vector(p.x, 0, p.z):distance(Vector(0.27, 0, 0.67)) < 11.5
end
function hexOccupied(num)  -- на клетке есть тайл или маркер (незакрепленный объект)
	local p = hexGrid(num)
	for _, hit in ipairs(Physics.cast({origin = {p[1], 6, p[3]}, direction = {0, -1, 0}, max_distance = 10, type = 1})) do
		if not hit.hit_object.getLock() then return true end
	end
	return false
end
function hexName(num)  -- "ряд R, клетка C" для чата
	local rows = {5, 6, 7, 8, 9, 8, 7, 6, 5}
	for r, len in ipairs(rows) do
		if num <= len then return "ряд ".. r ..", клетка ".. num end
		num = num - len
	end
	return "?"
end
function placeErosions(player_color)  -- 2 эрозии: 1-я ищет место слева направо сверху вниз, 2-я справа налево снизу вверх
	local erosions = {}
	for _, o in ipairs(getObjects()) do
		if o.getName() == "Эрозия" and o.getGUID() ~= ARES_EROSION_TRIGGER and not onBoard(o) and #erosions < 2 then
			table.insert(erosions, o)
		end
	end
	local specTilesBag = getObjectFromGUID("0d97f2")  -- эрозии лежат в мешке "Специальные тайлы"
	if specTilesBag then
		for _, item in ipairs(specTilesBag.getObjects()) do
			if item.name == "Эрозия" and #erosions < 2 then
				table.insert(erosions, specTilesBag.takeObject({guid = item.guid, position = specTilesBag.getPosition() + Vector(0, 4 + #erosions, 0), smooth = false}))
			end
		end
	end
	if #erosions == 0 then
		broadcastToAll("Тайлы эрозии не найдены, выложите их вручную", {1, 0.3, 0.3})
		return
	end
	local severe = erosionSevereNow()  -- температура на отметке эрозии или выше: усиленная эрозия
	local taken, placed = {}, {}
	for i, tile in ipairs(erosions) do
		local step = (i == 1) and 1 or -1
		local start = math.random(61)
		for k = 0, 60 do
			local n = (start - 1 + step*k) % 61 + 1  -- обход по кругу в своем направлении
			if not taken[n] and not hexOccupied(n) then
				taken[n] = true
				local p = hexGrid(n)
				tile.setRotation({0, 270, severe and 180 or 0})  -- обратная сторона тайла - усиленная эрозия
				tile.setPosition({p[1], 2, p[3]})
				table.insert(placed, hexName(n))
				break
			end
		end
	end
	printToAll("3-й океан (".. whoName(player_color) .."): ".. (severe and "усиленные" or "обычные") .." эрозии выложены на ".. table.concat(placed, " и "), {1, 0.6, 0.2})
end
ARES_EROSION_MARK = "Усиление эрозии"  -- отметки порогов; карты проектов могут их сдвигать
ARES_DUST_MARK = "Усиление пылевых бурь"
function findByName(name)
	for _, o in ipairs(getObjects()) do
		if o.getName() == name then return o end
	end
end
function erosionThreshold()  -- index термометра у отметки эрозии (по умолчанию 7 = -4 градуса)
	local mark = findByName(ARES_EROSION_MARK)
	if not mark then return 7 end
	local track, z, best = getObjectFromGUID("c9adc5").getTable("temperature"), mark.getPosition().z, 7
	for i, p in ipairs(track) do
		if math.abs(p[3] - z) < math.abs(track[best][3] - z) then best = i end
	end
	return best
end
function dustThreshold()  -- index шкалы кислорода у отметки пылевых бурь (по умолчанию 10 = 5%)
	local mark = findByName(ARES_DUST_MARK)
	if not mark then return 10 end
	local atan2 = math.atan2 or math.atan
	local function angle(x, z) return atan2(z - 0.67, x - 0.27) end  -- шкала - дуга вокруг центра Марса
	local p = mark.getPosition()
	local a, track, best, bestDiff = angle(p.x, p.z), getObjectFromGUID("4fdd36").getTable("oxygen"), 10, 99
	for i, q in ipairs(track) do
		local diff = math.abs(angle(q[1], q[3]) - a)
		if diff < bestDiff then best, bestDiff = i, diff end
	end
	return best
end
function erosionSevereNow()  -- температура уже на отметке эрозии или выше
	return getObjectFromGUID("c9adc5").getVar("index") <= erosionThreshold()
end
function checkAresThresholds()  -- перевернуть эрозии / пылевые бури, если достигнута их отметка
	if not configs or not configs.ares then return end
	if erosionSevereNow() then
		local idx = erosionThreshold()
		flipHazards("Эрозия", "Температура на отметке усиления эрозии (".. (-30 + (20 - idx)*2) .." °C)")
	end
	local dust = dustThreshold()
	if getObjectFromGUID("4fdd36").getVar("index") <= dust then
		flipHazards("Пылевая буря", "Кислород на отметке усиления пылевых бурь (".. (15 - dust) .."%)")
	end
end
function flipHazards(name, reason)  -- тайлы на поле, лежащие обычной стороной, переворачиваются усиленной
	local flipped = 0
	for _, o in ipairs(getObjects()) do
		if o.getName() == name and o.getGUID() ~= ARES_EROSION_TRIGGER and onBoard(o) then
			local r = o.getRotation()
			if r.z < 90 or r.z > 270 then
				o.setRotationSmooth({r.x, r.y, 180})
				flipped = flipped + 1
			end
		end
	end
	if flipped > 0 then
		printToAll(reason ..": усилено тайлов - ".. flipped, {1, 0.6, 0.2})
	end
end
function onObjectDrop(player_color, obj)  -- отметку порога передвинули картой
	local name = obj.getName()
	if configs and configs.ares and (name == ARES_EROSION_MARK or name == ARES_DUST_MARK) then
		Wait.time(checkAresThresholds, 1)
	end
	if obj.getDescription() == EXCAVATION_MARKER then
		Wait.frames(function() dropExcavationMarker(obj) end, 2)  -- сначала TTS мог сам положить его в мешок
	end
	if obj.getQuantity() > 1 and obj.type ~= "Deck" and obj.type ~= "Bag" then  -- стопка жетонов (бактерии, данные...)
		Wait.frames(function() dropStackIntoInfiniteBag(obj) end, 2)
	end
	if isGroundRes(obj) then
		local dropPos = obj.getPosition()
		local function stack() stackGroundRes(obj, dropPos) end  -- когда карта уляжется (TTS мог сложить ее сам)
		Wait.condition(stack, function() return obj == nil or obj.isDestroyed() or obj.resting end, 3, stack)
	end
end
function dropExcavationMarker(obj)  -- маркер раскопок отпустили: в мешок, если над ним, иначе в центр гекса без поворота
	if obj == nil or obj.isDestroyed() then return end
	local pos = obj.getPosition()
	for _, bag in ipairs(getObjects()) do  -- над мешком: вернуть в него (само не срабатывает, мешок плоский)
		if bag.getName() == EXCAVATION_BAG then
			local b = bag.getBounds()
			if math.abs(pos.x - b.center.x) <= b.size.x / 2 + 0.3 and math.abs(pos.z - b.center.z) <= b.size.z / 2 + 0.3 then
				obj.destruct()  -- мешок бесконечный: вернуть = убрать со стола (putObject с ним не работает)
				return
			end
		end
	end
	local best, bestDist = nil, 1.2  -- ближайшая точка привязки (гексы Марса, слоты колоний), не дальше полугекса
	for _, point in ipairs(Global.getSnapPoints()) do
		local d = math.sqrt((point.position.x - pos.x)^2 + (point.position.z - pos.z)^2)
		if d < bestDist then best, bestDist = point, d end
	end
	if best then
		obj.setPositionSmooth({best.position.x, pos.y, best.position.z}, false, true)
	end
end
function hazardProtected(tile)  -- на буре лежит маркер игрока: защищена картой, не убирать
	local p = tile.getPosition()
	for _, hit in ipairs(Physics.cast({origin = {p.x, p.y + 5, p.z}, direction = {0, -1, 0}, max_distance = 5, type = 1})) do
		if hit.hit_object ~= tile and not hit.hit_object.getLock() then return true end
	end
	return false
end
function removeDustStorms(player_color)  -- убрать все пылевые бури с поля, взявшему тайл +1 РТ
	local removed, kept = 0, 0
	for _, o in ipairs(getObjects()) do
		if o.getName() == "Пылевая буря" and onBoard(o) then
			if hazardProtected(o) then
				kept = kept + 1
			else
				o.destruct()
				removed = removed + 1
			end
		end
	end
	local msg = "6-й океан (".. whoName(player_color) .."): убрано пылевых бурь - ".. removed
	if kept > 0 then msg = msg ..", оставлено защищенных (с маркером) - ".. kept end
	local resList = player_color and PLData.resLists[player_color] and getObjectFromGUID(PLData.resLists[player_color])
	if resList then
		resList.setVar("RT", resList.getVar("RT") + 1)
		resList.call("RTupd")
		msg = msg ..", ".. playerName(player_color) .." получает 1 РТ"
	else
		msg = msg ..", РТ не начислен (океан выложил не игрок)"
	end
	printToAll(msg, {1, 0.6, 0.2})
end
function GOG(guid)  -- getObjectFromGUID()-
	return getObjectFromGUID(guid)
end
function playerName(color)  -- имя игрока; если он отключился (steam_name = nil) - его цвет
	if Player[color] and Player[color].seated and Player[color].steam_name then
		return Player[color].steam_name
	end
	return color
end
function isInArray(array, value)  -- поиск значения в массиве
	local find = false
	for _, v in pairs(array) do
		if v == value then
			find = true
			break
		end
	end
	return find
end

function onSave()  -- система сохранения
	local state = {}
	state.generation = generation
	state.configs = configs
	state.playersTurns = playersTurns
	state.STEP = STEP
	state.aresDone = aresDone  -- уже сработавшие спецтайлы Ареса
	
	if objs then
		local objs2 = {}
		for name, value in pairs(objs) do
			if type(value) == "userdata" then
				objs2[name] = value.guid
			elseif type(value) == "table" then
				objs2[name] = {}
				for name2, value2 in pairs(value) do
					objs2[name][name2] = value2.guid
				end
			end
		end
		state.objs = objs2
	end
	
	return JSON.encode(state)
end
function onLoad(saved_data)  -- система загрузки и блокировка объектов
	for guid in pairs(CITY_TILES) do markCityTile(getObjectFromGUID(guid)) end  -- города, уже лежащие на столе
	if not (saved_data == nil or saved_data == "[]" or saved_data == "") then
		saved_data = JSON.decode(saved_data)

		generation = saved_data.generation
		configs = saved_data.configs
		playersTurns = saved_data.playersTurns
		aresDone = saved_data.aresDone or {}
		
		if saved_data.objs then
			local objs2 = saved_data.objs
			objs = {}
			for name, value in pairs(objs2) do
				if type(value) == "string" then
					objs[name] = getObjectFromGUID(value)
				elseif type(value) == "table" then
					objs[name] = {}
					for name2, value2 in pairs(value) do
						objs[name][name2] = getObjectFromGUID(value2)
					end
				end
			end
		end
		
		if saved_data.STEP == 1 then
			buyCard()
		elseif saved_data.STEP == 2 then
			actions()
		elseif saved_data.STEP == 4 then
			solarStage()
		elseif saved_data.STEP == 6 then  -- сохранение после конца игры
			STEP = 6
			Wait.time(gameOver, 2)
		end

		if configs then
			setPlayerTurns()
			setUI()
		end
	end
	
	for _, guid in pairs(locker) do
		object = getObjectFromGUID(guid)
		if object then
			object.interactable = false
		end
	end
	
	
	if configs then
		if configs.underworld == true then
			for _, guid in ipairs({"8f0349", "37d67b", "cbd6ad", "6d2f58", "3e934d", "d1608f", "4464b8", "66b027", "46bc95", "a3c43c"}) do
				getObjectFromGUID(guid).setInvisibleTo({})
			end
		else
			for _, guid in ipairs({"8f0349", "37d67b", "cbd6ad", "6d2f58", "3e934d", "d1608f", "4464b8", "66b027", "46bc95", "a3c43c"}) do
				getObjectFromGUID(guid).setInvisibleTo({"White", "Red", "Yellow", "Green", "Blue"})
			end
		end
		if configs.crisis == true then
			objs.politicTile.call("checkAll")
		end
	else
		for _, guid in ipairs({"8f0349", "37d67b", "cbd6ad", "6d2f58", "3e934d", "d1608f", "4464b8", "66b027", "46bc95", "a3c43c"}) do
			getObjectFromGUID(guid).setInvisibleTo({"White", "Red", "Yellow", "Green", "Blue"})
		end
	end
end
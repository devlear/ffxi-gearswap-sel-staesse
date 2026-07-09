function user_job_setup()
	-- Options: Override default values
    state.OffenseMode:options('Normal','Acc','FullAcc','EnspellAtk')
    state.HybridMode:options('Normal','DT')
	state.WeaponskillMode:options('Match','Acc')
	state.AutoBuffMode:options('Off','Auto','AutoMelee')
	state.CastingMode:options('Normal','Resistant', 'DW', 'Fodder', 'Proc')
    state.IdleMode:options('Normal','PDT','Craft','Nuke')
    state.PhysicalDefenseMode:options('PDT','NukeLock')
	state.MagicalDefenseMode:options('MDT')
	state.ResistDefenseMode:options('MEVA')
	state.Weapons:options('None','Naegling','Crocea','DualCrocea','DualCast','DualWeapons','DualWeaponsAcc','DualWeaponsCDC','DualEvisceration','DualClubs','DualAeolian','DualProcDaggers','Aeolian','EnspellOnly','DualEnspell','Manual', 'Club')
	--state.WeaponType:options('None', 'Swords', 'Dagger', 'Club', 'Proc')
	
	gear.wsd_jse_back = { name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
	gear.stp_jse_back = {name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10',}}
	gear.nuke_jse_back = {name="Sucellos's Cape",augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}}
	gear.mnd_jse_back = { name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10',}}
	gear.dw_jse_back ={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','"Dual Wield"+10',}}

		-- Additional local binds
	send_command('bind ^` gs c cycle ElementalMode')
	send_command('bind @` gs c cycle MagicBurstMode')
	send_command('bind ^backspace input /ja "Saboteur" <me>')
	send_command('bind !backspace input /ja "Spontaneity" <t>')
	send_command('bind @backspace input /ja "Composure" <me>')
	send_command('bind @f8 gs c toggle AutoNukeMode')
	send_command('bind @f10 gs c cycle RecoverMode')
	send_command('bind !p gs c cycle IdleMode')
	autonuke = 'Stonega'
	
	select_default_macro_book()
end

function init_gear_sets()
	--------------------------------------
	-- Start defining the sets
	--------------------------------------
	
	-- Precast Sets
	
	-- Precast sets to enhance JAs
	sets.precast.JA['Chainspell'] = {body="Viti. Tabard +4"}
	

	-- Waltz set (chr and vit)
	sets.precast.Waltz = {}
		
	-- Don't need any special gear for Healing Waltz.
	sets.precast.Waltz['Healing Waltz'] = {}

	-- Fast cast sets for spells
	-- Base 38% + Hat 10 + Ears 13 + cape 10 + ring 4 + legs 8 == 81
	-- Damage Taken
	-- neck 6 + body 14 + ring 10 + hands 7 + feet 7 + ammo 3 == 47
	sets.precast.FC = {main="Crocea Mors",range="Ammurapi Shield",ammo="Crepuscular pebble",
		head="Nahtirah Hat",neck="Loricate Torque +1",ear1="Malignance Earring",ear2="Lethargy Earring +2",
		body="Lethargy Sayon +3",hands="Nyame gauntlets",ring1="Murky Ring",ring2="Kishar Ring",
		back="Fi follet cape +1",waist="Embla Sash",legs="Volte brais",feet="Nyame sollerets"}
		
	sets.precast.FC.Impact = set_combine(sets.precast.FC, {head=empty,body="Twilight Cloak",hands="volte gloves",feet="volte gaiters"})
	sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {main="Daybreak",sub="Sacro Bulwark"})
       
	-- Weaponskill sets
	-- Default set for any weaponskill that isn't any more specifically defined
	sets.precast.WS = {range=empty,ammo="Oshasha's treatise",
		head="Viti. Chapeau +4",neck="Fotia gorget",ear1="Moonshade Earring",ear2="Lethargy Earring +2",
		body="Nyame mail",hands="Atrophy Gloves +4",ring1="Cornelia's Ring",ring2="Ilabrat Ring",
		back=gear.wsd_jse_back,waist="Sailfi Belt +1",legs="Nyame flanchard",feet="Leth. houseaux +3"}
		
	sets.precast.WS.Acc = {range=empty,ammo="Oshasha's treatise",
		head="Viti. Chapeau +4",neck="Null Loop",ear1="Moonshade Earring",ear2="Lethargy Earring +2",
		body="Nyame mail",hands="Atrophy Gloves +4",ring1="Cornelia's Ring",ring2="Ilabrat Ring",
		back=gear.wsd_jse_back,waist="Null belt",legs="Nyame flanchard",feet="Leth. houseaux +3"}
	
	-- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
	sets.precast.WS['Requiescat'] = {head="Viti. Chapeau +4",neck="Fotia gorget",ear1="Regal Earring",ear2="Moonshade Earring",
		body="Lethargy Sayon +3",hands="Leth. Ganth. +3",ring1="Cornelia's Ring",ring2="Metamorph ring +1",
		back=gear.mnd_jse_back,waist="Shadow Belt",legs="Leth. Fuseau +3",feet="Leth. Houseaux +3"}
	
	sets.precast.WS['Chant Du Cygne'] = set_combine(sets.precast.WS, {
		head="Blistering Sallet +1",neck="Fotia gorget",ear1="Sherida Earring",
		body="Malignance Tabard",hands="Malignance Gloves",
		back=gear.crit_jse_back,waist="Fotia belt", feet="Thereoid greaves"})
	sets.precast.WS['Evisceration'] = sets.precast.WS['Chant Du Cygne']

	sets.precast.WS['Savage Blade'] = set_combine(sets.precast.WS, {neck="Fotia gorget"})
	sets.precast.WS['Black Halo'] = set_combine(sets.precast.WS, {neck="Fotia gorget"})
		
	sets.precast.WS['Sanguine Blade'] = {range=empty,ammo="Sroda Tathlum",
		head="Leth. Chappel +3",neck="Fotia gorget",ear1="Regal Earring",ear2="Malignance Earring",
		body="Lethargy Sayon +3",hands="Leth. Ganth. +3",ring1="Cornelia's ring",ring2="Archon Ring",
		back=gear.mnd_jse_back,waist="Orpheus's Sash",legs="Leth. Fuseau +3",feet="Leth. Houseaux +3"}
		
	sets.precast.WS['Seraph Blade'] = set_combine(sets.precast.WS['Sanguine Blade'], 
		{neck="Fotia gorget",ear2="Moonshade Earring",ring2="Freke Ring",waist="Orpheus's Sash"})
	sets.precast.WS['Red Lotus Blade'] = set_combine(sets.precast.WS['Sanguine Blade'], 
		{neck="Fotia gorget",ear2="Moonshade Earring",ring2="Freke Ring",waist="Orpheus's Sash"})
		
	sets.precast.WS['Aeolian Edge'] = set_combine(sets.precast.WS['Seraph Blade'], 
		{neck="Fotia gorget",waist="Orpheus's Sash"})

	-- Midcast Sets

	sets.TreasureHunter = set_combine(sets.TreasureHunter, {feet=gear.chironic_treasure_feet, ammo="Per. Lucky Egg"})
	
	-- Gear that converts elemental damage done to recover MP.	
	sets.RecoverMP = {body="Seidr Cotehardie"}
	
	-- Gear for Magic Burst mode.
    sets.MagicBurst = {
		main="Bunzi's Rod",sub="Ammurapi Shield",head="Ea Hat +1",neck="Sibyl Scarf",
		body="Ea Houppe. +1",hands="Amalric Gages +1",ring1="Freke Ring",ring2="Mujin Band",
		legs="Leth. Fuseau +3",feet="Leth. houseaux +3"}
	
	sets.midcast.FastRecast = {main=gear.grioavolr_fc_staff,sub="Clerisy Strap +1",range=empty,ammo="Hasty Pinion +1",
		head="Atrophy Chapeau +4",neck="Voltsurge Torque",ear1="Enchntr. Earring +1",ear2="Malignance Earring",
		body="Zendik Robe",hands="Gende. Gages +1",ring1="Prolix Ring",ring2="Kishar Ring",
		back="Swith Cape +1",waist="Embla Sash",legs="Psycloth Lappas",feet="Medium's Sabots"}

    sets.midcast.Cure = {main="Bunzi's Rod",sub="Sors Shield",range=empty,ammo="Regal Gem",
        head="Gende. Caubeen",neck="Loricate Torque +1",ear1="Meili Earring",ear2="Mendi. Earring",
        body="Gendewitha Bliaut",hands="Kaykaus Cuffs",ring1="Murky Ring",ring2="Menelaus's Ring",
        back=gear.mnd_jse_back,waist="Luminary Sash",legs="Kaykaus Tights +1",feet="Kaykaus Boots"}
		
    sets.midcast.LightWeatherCure = {main="Chatoyant Staff",sub="Curatio Grip",range=empty,ammo="Hasty Pinion +1",
        head="Gende. Caubeen +1",neck="Incanter's Torque",ear1="Meili Earring",ear2="Mendi. Earring",
        body="Kaykaus Bliaut",hands="Kaykaus Cuffs",ring1="Janniston Ring",ring2="Menelaus's Ring",
        back="Twilight Cape",waist="Hachirin-no-Obi",legs="Carmine Cuisses +1",feet="Kaykaus Boots"}
		
		--Cureset for if it's not light weather but is light day.
    sets.midcast.LightDayCure = {main="Bunzi's Rod",sub="Sors Shield",range=empty,ammo="Hasty Pinion +1",
        head="Gende. Caubeen +1",neck="Incanter's Torque",ear1="Meili Earring",ear2="Mendi. Earring",
        body="Kaykaus Bliaut",hands="Kaykaus Cuffs",ring1="Janniston Ring",ring2="Menelaus's Ring",
        back="Twilight Cape",waist="Hachirin-no-Obi",legs="Carmine Cuisses +1",feet="Kaykaus Boots"}
		
	sets.midcast.Cursna = {main=gear.grioavolr_fc_staff,sub="Curatio Grip",range=empty,ammo="Staunch Tathlum +1",
        head="Bunzi's Hat",neck="Debilis Medallion",ear1="Meili Earring",ear2="Mendi. Earring",
        body="Viti. Tabard +4",hands="Hieros Mittens",ring1="Haoma's Ring",ring2="Menelaus's Ring",
        back="Oretan. Cape +1",waist="Embla Sash",legs="Carmine Cuisses +1",feet="Vanya Clogs"}

	sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast, {main=gear.grioavolr_fc_staff,sub="Clemency Grip"})
		
	sets.midcast.Curaga = sets.midcast.Cure
	sets.Self_Healing = {neck="Phalaina Locket",ear1="Alabaster Earring",hands="Buremte Gloves",ring2="Kunaji Ring",waist="Gishdubar Sash"}
	sets.Cure_Received = {neck="Phalaina Locket",hands="Buremte Gloves",ring2="Kunaji Ring",waist="Gishdubar Sash"}
	sets.Self_Refresh = {back="Grapevine Cape",waist="Gishdubar Sash"}

	--DT24=5+7+10
	sets.midcast['Enhancing Magic'] = {
		head="Telchine Cap",neck="Dls. Torque +2",ear1="Odnowa earring +1",ear2="Lethargy Earring +2",
		body="Viti. Tabard +4",hands="Atrophy Gloves +4",ring1="Murky Ring",ring2="Gelatinous ring +1",
		back=gear.nuke_jse_back,waist="Embla Sash",legs="Telchine Braconi",feet="Leth. Houseaux +3"}

	--Atrophy Gloves are better than Lethargy for me despite the set bonus for duration on others.		
	sets.buff.ComposureOther = {head="Leth. Chappel +3",
		body="Lethargy Sayon +3",hands="Atrophy Gloves +4",
		legs="Leth. Fuseau +3",feet="Leth. Houseaux +3"}
		
	--Red Mage enhancing sets are handled in a different way from most, layered on due to the way Composure works
	--Don't set combine a full set with these spells, they should layer on Enhancing Set > Composure (If Applicable) > Spell
	sets.EnhancingSkill = {main="Pukulatmuj +1",
		head="Befouled Crown",neck="Incanter's Torque",ear2="Mimir Earring",
		body="Viti. Tabard +4",hands="Viti. Gloves +4",
		waist="Olympus Sash",legs="Atrophy Tights +4"}
	sets.midcast.Refresh = {head="Amalric Coif +1",body="Atrophy Tabard +4",legs="Leth. Fuseau +3"}
	sets.midcast.Aquaveil = {head="Amalric Coif +1",hands="Regal Cuffs",waist="Emphatikos Rope",legs="Shedir Seraweels"}
	sets.midcast.BarElement = {legs="Shedir Seraweels"}
	sets.midcast.Temper = sets.EnhancingSkill
	sets.midcast.Temper.DW = set_combine(sets.midcast.Temper, {sub="Pukulatmuj"})
	sets.midcast.Enspell = sets.midcast.Temper
	sets.midcast.Enspell.DW = set_combine(sets.midcast.Enspell, {sub="Pukulatmuj"})
	sets.midcast.BoostStat = {hands="Viti. Gloves +4"}
	sets.midcast.Stoneskin = {neck="Nodens Gorget",ear2="Earthcry Earring",waist="Siegel Sash",legs="Shedir Seraweels"}
	sets.midcast.Protect = {ring2="Sheltered Ring"}
	sets.midcast.Shell = {ring2="Sheltered Ring"}
	
	--MND=15+10+7+33+10+8+40+45+7+43+27
	--Skill=263+24
	--MAcc=40+10+15+51+17+10+54+52+5+5+53+50
	--DT=
	sets.midcast['Enfeebling Magic'] = {main="Crocea Mors",sub="Ammurapi Shield",range=empty,ammo="Regal Gem",
		head="Viti. chapeau +4",neck="Dls. Torque +2",ear1="Malignance Earring",ear2="Lethargy Earring +2",
		body="Lethargy Sayon +3",hands="Leth. Ganth. +3",ring1="Metamor. Ring +1",ring2="Kishar Ring",
		back=gear.mnd_jse_back,waist="Luminary Sash",legs="Leth. Fuseau +3",feet="Vitiation Boots +4"}
		
	sets.midcast['Enfeebling Magic'].DW = {main="Crocea Mors",sub="Bunzi's rod",range=empty,ammo="Regal Gem",
		head="Viti. chapeau +4",neck="Dls. Torque +2",ear1="Malignance Earring",ear2="Lethargy Earring +2",
		body="Lethargy Sayon +3",hands="Leth. Ganth. +3",ring1="Metamor. Ring +1",ring2="Kishar Ring",
		back=gear.mnd_jse_back,waist="Luminary Sash",legs="Leth. Fuseau +3",feet="Vitiation Boots +4"}
		
	sets.midcast['Enfeebling Magic'].Resistant = {main="Crocea Mors",sub="Ammurapi Shield",range="Ullr",
		head="Viti. chapeau +4",neck="Dls. Torque +2",ear1="Malignance Earring",ear2="Regal earring",
		body="Atrophy Tabard +4",hands="Leth. Ganth. +3",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back=gear.mnd_jse_back,waist="Luminary Sash",legs="Atro. Tights +4",feet="Atro. Boots +4"}
		
	sets.midcast.IntEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {waist="Acuity Belt +1"})
	sets.midcast.IntEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})
	sets.midcast.Dispelga = set_combine(sets.midcast.IntEnfeebles, {main="Daybreak",sub="Sacro Bulwark"})

	sets.midcast.MndEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {back="Alaunus's Cape"})
	sets.midcast.MndEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {back="Null Shawl"})
		
	sets.midcast.DurationOnlyEnfeebling = set_combine(sets.midcast['Enfeebling Magic'], {main="Crocea Mors",sub="Ammurapi Shield",body="Atrophy Tabard +4",range="Ullr"})
	sets.midcast.DurationOnlyEnfeebling.DW = set_combine(sets.midcast['Enfeebling Magic'].DW, {main="Crocea Mors",sub="Ammurapi Shield",body="Atrophy Tabard +4",range="Ullr"})
		
	sets.midcast.Silence = sets.midcast.DurationOnlyEnfeebling
	sets.midcast.Silence.DW = sets.midcast.DurationOnlyEnfeebling.DW
	sets.midcast.Silence.Resistant = sets.midcast['Enfeebling Magic'].Resistant
	sets.midcast.Sleep = set_combine(sets.midcast.DurationOnlyEnfeebling,{waist="Acuity Belt +1"})
	sets.midcast.Sleep.DW = sets.midcast.DurationOnlyEnfeebling.DW
	sets.midcast.Sleep.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant,{waist="Acuity Belt +1"})
	sets.midcast.Bind = set_combine(sets.midcast.DurationOnlyEnfeebling,{waist="Acuity Belt +1"})
	sets.midcast.Bind.DW = sets.midcast.DurationOnlyEnfeebling.DW
	sets.midcast.Bind.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant,{waist="Acuity Belt +1"})
	sets.midcast.Break = set_combine(sets.midcast.DurationOnlyEnfeebling,{waist="Acuity Belt +1"})
	sets.midcast.Break.DW = sets.midcast.DurationOnlyEnfeebling.DW
	sets.midcast.Break.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant,{waist="Acuity Belt +1"})
	
	sets.midcast.Dispel = sets.midcast['Enfeebling Magic'].Resistant
	
	sets.midcast.SkillBasedEnfeebling = set_combine(sets.midcast['Enfeebling Magic'], {ear1="Vor Earring",hands="Leth. Ganth. +3",ring1="Stikini Ring +1",legs="Psycloth Lappas"})
	sets.midcast.SkillBasedEnfeebling.DW = set_combine(sets.midcast['Enfeebling Magic'].DW, {ear1="Vor Earring",hands="Leth. Ganth. +3",ring1="Stikini Ring +1",legs="Psycloth Lappas"})
	
	sets.midcast['Frazzle II'] = sets.midcast['Enfeebling Magic'].Resistant
	sets.midcast['Frazzle III'] = sets.midcast.SkillBasedEnfeebling
	sets.midcast['Frazzle III'].DW = sets.midcast.SkillBasedEnfeebling.DW
	sets.midcast['Frazzle III'].Resistant = sets.midcast['Enfeebling Magic'].Resistant
	
	sets.midcast['Distract III'] = sets.midcast.SkillBasedEnfeebling
	sets.midcast['Distract III'].DW = sets.midcast.SkillBasedEnfeebling.DW
	sets.midcast['Distract III'].Resistant = sets.midcast['Enfeebling Magic'].Resistant
	
	sets.midcast['Divine Magic'] = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})

	sets.midcast.Dia = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast.Diaga = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
		
	sets.midcast.Bio = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)

    sets.midcast['Elemental Magic'] = {main="Bunzi's Rod",sub="Ammurapi Shield",range=empty,ammo="Ghastly Tathlum +1",
        head="Leth. Chappel +3",neck="Sibyl Scarf",ear1="Malignance Earring",ear2="Friomisi Earring",
        body="Lethargy Sayon +3",hands="Leth. Ganth. +3",ring1="Metamor. Ring +1c",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist="Orpheus's Sash",legs="Leth. Fuseau +3",feet="Leth. Houseaux +3"}
		
    sets.midcast['Elemental Magic'].Resistant = {main="Bunzi's Rod",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
        head=gear.merlinic_nuke_head,neck="Dls. Torque +2",ear1="Regal Earring",ear2="Friomisi Earring",
        body=gear.merlinic_nuke_body,hands="Amalric Gages +1",ring1="Metamor. Ring +1",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist="Yamabuki-no-Obi",legs="Merlinic Shalwar",feet="Amalric Nails +1"}
		
    sets.midcast['Elemental Magic'].Fodder = {main="Bunzi's Rod",sub="Ammurapi Shield",range=empty,ammo="Ghastly Tathlum +1",
        head="Bunzi's Hat",neck="Baetyl Pendant",ear1="Crematio Earring",ear2="Friomisi Earring",
        body=gear.merlinic_nuke_body,hands="Amalric Gages +1",ring1="Shiva Ring +1",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist=gear.ElementalObi,legs="Merlinic Shalwar",feet="Amalric Nails +1"}

    sets.midcast['Elemental Magic'].Proc = {main=empty,sub=empty,range=empty,ammo="Impatiens",
        head="Vanya Hood",neck="Voltsurge Torque",ear1="Enchntr. Earring +1",ear2="Loquac. Earring",
        body="Zendik Robe",hands="Gende. Gages +1",ring1="Prolix Ring",ring2="Kishar Ring",
        back="Swith Cape +1",waist="Embla Sash",legs="Psycloth Lappas",feet="Regal Pumps +1"}
		
	sets.midcast['Elemental Magic'].HighTierNuke = set_combine(sets.midcast['Elemental Magic'], {ear1="Regal Earring",ring1="Metamor. Ring +1"})
	sets.midcast['Elemental Magic'].HighTierNuke.Resistant = set_combine(sets.midcast['Elemental Magic'].Resistant, {ear1="Regal Earring",ring1="Metamor. Ring +1"})
	sets.midcast['Elemental Magic'].HighTierNuke.Fodder = set_combine(sets.midcast['Elemental Magic'].Fodder, {ear1="Regal Earring",ring1="Metamor. Ring +1"})
		
	sets.midcast.Impact = {main="Bunzi's Rod",sub="Ammurapi Shield",range="Ullr",ammo=empty,
		head=empty,neck="Null Loop",ear1="Regal Earring",ear2="Malignance Earring",
		body="Twilight Cloak",hands="Atrophy Gloves +4",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Luminary Sash",legs="Atrophy Tights +4",feet="Atrophy Boots +4"}

	sets.midcast['Dark Magic'] = {main="Crocea Mors",sub="Ammurapi Shield",range=empty,ammo="Ghastly Tathlum +1",
		head="Viti. chapeau +4",neck="Erra Pendant",ear1="Malignance Earring",ear2="Regal earring",
		body="Atrophy Tabard +4",hands="Leth. Ganth. +3",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Luminary Sash",legs="Atro. Tights +4",feet="Atro. Boots +4"}
		
    sets.midcast.Drain = {main="Rubicundity",sub="Ammurapi Shield",range="Ullr",ammo=empty,
        head="Pixie Hairpin +1",neck="Erra Pendant",ear1="Regal Earring",ear2="Malignance Earring",
        body=gear.merlinic_nuke_body,hands=gear.chironic_enfeeble_hands,ring1="Evanescence Ring",ring2="Archon Ring",
        back=gear.nuke_jse_back,waist="Fucho-no-obi",legs="Chironic Hose",feet=gear.merlinic_aspir_feet}

	sets.midcast.Aspir = sets.midcast.Drain
		
	sets.midcast.Stun = {main="Bunzi's Rod",sub="Ammurapi Shield",range="Ullr",ammo=empty,
		head="Atrophy Chapeau +4",neck="Dls. Torque +2",ear1="Regal Earring",ear2="Malignance Earring",
		body="Zendik Robe",hands="Volte Gloves",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Sailfi Belt +1",legs="Chironic Hose",feet=gear.merlinic_aspir_feet}
		
	sets.midcast.Stun.Resistant = {main="Bunzi's Rod",sub="Ammurapi Shield",range="Ullr",ammo=empty,
		head="Atrophy Chapeau +4",neck="Dls. Torque +2",ear1="Regal Earring",ear2="Malignance Earring",
		body="Atrophy Tabard +4",hands="Volte Gloves",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Chironic Hose",feet=gear.merlinic_aspir_feet}

	-- Sets for special buff conditions on spells.
		
	sets.buff.Saboteur = {hands="Leth. Ganth. +3"}
	
	sets.HPDown = {head="Pixie Hairpin +1",ear1="Mendicant's Earring",ear2="Evans Earring",
		body="Jhakri Robe +2",hands="Jhakri Cuffs +2",ring1="Mephitas's Ring +1",ring2="Mephitas's Ring",
		back="Swith Cape +1",legs="Shedir Seraweels",feet="Jhakri Pigaches +2"}
		
    sets.HPCure = {main="Bunzi's rod",sub="Sors Shield",range=empty,ammo="Hasty Pinion +1",
        head="Gende. Caubeen",neck="Unmoving Collar +1",ear1="Gifted Earring",ear2="Mendi. Earring",
        body="Gendewitha Bliaut",hands="Kaykaus Cuffs",ring1="Gelatinous Ring +1",ring2="Meridian Ring",
        back="Moonlight Cape",waist="Luminary Sash",legs="Kaykaus tights +1",feet="Kaykaus Boots"}
	
	sets.buff.Doom = set_combine(sets.buff.Doom, {})

	-- Sets to return to when not performing an action.
	
	-- Resting sets
	sets.resting = {main="Chatoyant Staff",sub="Oneiros Grip",range=empty,ammo="Impatiens",
		head="Viti. Chapeau +4",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Jhakri Robe +2",hands=gear.merlinic_refresh_hands,ring1="Murky Ring",ring2="Sheltered Ring",
		back="Umbra Cape",waist="Flume Belt +1",legs="Lengo Pants",feet=gear.chironic_refresh_feet}

	-- Idle sets
	sets.idle = {main="Mpaca's Staff",sub="Enki Strap",range=empty,ammo="Homiliary",
		head="Viti. Chapeau +4",neck="Sibyl scarf",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Lethargy Sayon +3",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Shneddick ring",
		back="Umbra Cape",waist="Flume Belt +1",legs="Nyame flanchard",feet="Sworn Sabatons"}
		
	-- Aminon set hat 7/8 body 9/11 glove 5/12 legs 7/10 feet 4/9 back 0/7 ear1 5/5 ring1 10/0 ring2 0/6 ear2 0/5
	-- Total -dt 47 / Store TP 73
	sets.idle.PDT = {main="Terra's Staff",sub="Umbra Strap",range=empty,ammo="Staunch Tathlum +1",
		head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Sherida Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Chirich Ring +1",
		back="Null shawl",waist="Flume Belt +1",legs="Malignance Tights",feet="Malignance Boots"}
		
	sets.idle.Nuke = {
		main="Bunzi's Rod",sub="Ammurapi Shield",ammo="Ghastly Tathlum +1",head="Ea Hat +1",neck="Sibyl Scarf",
		body="Ea Houppe. +1",hands="Amalric Gages +1",ring1="Freke Ring",ring2="Mujin Band",
		legs="Leth. Fuseau +3",feet="Leth. houseaux +3"}
		
	sets.idle.Weak = {main="Bolelabunga",sub="Sacro Bulwark",range=empty,ammo="Homiliary",
		head="Viti. Chapeau +4",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Sanare Earring",
		body="Jhakri Robe +2",hands=gear.merlinic_refresh_hands,ring1="Murky Ring",ring2="Dark Ring",
		back="Umbra Cape",waist="Flume Belt +1",legs="Lengo Pants",feet=gear.chironic_refresh_feet}
	
	sets.idle.Craft = set_combine(sets.crafting, {ring1="Craftmaster's ring"})
	
	-- Defense sets
	sets.defense.PDT = {main="Terra's Staff",sub="Umbra Strap",range=empty,ammo="Staunch Tathlum +1",
		head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Dark Ring",
		back="Moonlight Cape",waist="Flume Belt +1",legs="Malignance Tights",feet="Malignance Boots"}

	sets.defense.NukeLock = sets.midcast['Elemental Magic']
		
	sets.defense.MDT = {main="Bolelabunga",sub="Sacro Bulwark",range=empty,ammo="Staunch Tathlum +1",
		head="Malignance Chapeau",neck="Warder's Charm +1",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Dark Ring",
		back="Moonlight Cape",waist="Carrier's Sash",legs="Malignance Tights",feet="Malignance Boots"}
		
    sets.defense.MEVA = {main="Bunzi's Rod",sub="Sacro Bulwark",range=empty,ammo="Staunch Tathlum +1",
		head="Malignance Chapeau",neck="Warder's Charm +1",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Dark Ring",
		back="Moonlight Cape",waist="Carrier's Sash",legs="Malignance Tights",feet="Malignance Boots"}
		
	sets.Kiting = {legs="Carmine Cuisses +1"}
	sets.latent_refresh = {waist="Fucho-no-obi"}
	sets.latent_refresh_grip = {sub="Oneiros Grip"}
	sets.TPEat = {neck="Chrys. Torque"}
	sets.DayIdle = {}
	sets.NightIdle = {}
	
	-- Weapons sets
	sets.weapons.Naegling = {main="Naegling",sub="Deliverance +1",range=empty}
	sets.weapons.Crocea = {main="Crocea Mors",sub="Ammurapi Shield",range=empty}
	sets.weapons.DualCrocea = {main="Crocea Mors",sub="Ice Brand",range=empty}
	sets.weapons.DualCast = {main="Naegling",sub="Bunzi's Rod",range=empty}
	sets.weapons.DualWeapons = {main="Naegling",sub="Machaera +3",range=empty}
	sets.weapons.DualWeaponsAcc = {main="Naegling",sub="Ice Brand",range=empty}
	sets.weapons.DualWeaponsCDC = {main="Crocea Mors",sub="Gleti's knife",range=empty}
	sets.weapons.DualEvisceration = {main="Tauret",sub="Almace",range=empty}
	sets.weapons.DualAeolian = {main="Tauret",sub="Bunzi's Rod",range=empty}
	sets.weapons.DualProcDaggers = {main="Blurred Knife +1",sub="Atoyac",range=empty}
	sets.weapons.EnspellOnly = {main="Qutrub Knife",sub="Excalipoor II",range="Ullr",ammo="Beetle Arrow"}
	sets.weapons.DualEnspell = {main="Ceremonial Dagger",sub="Qutrub Knife",range="Ullr",ammo="Beetle Arrow"}
	sets.weapons.DualClubs = {main="Maxentius",sub="Machaera +3",range=empty}
	sets.weapons.DualAlmace = {main="Almace",sub="Sequence",range=empty}
	sets.weapons.DualBow = {main="Naegling",sub="Tauret",range="Ullr"}
	sets.weapons.BowMacc = {main="Naegling",sub="Tauret",range="Ullr",ammo=empty}
	sets.weapons.Aeolian = {main="Tauret",sub="Ammurapi Shield",range=empty}
	sets.weapons.Manual = {main=""}
	sets.weapons.Club = {main="Maxentius",sub="Deliverance +1",range=empty}
	
    sets.buff.Sublimation = {waist="Embla Sash"}
    sets.buff.DTSublimation = {waist="Embla Sash"}

	-- Engaged sets

	-- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
	-- sets if more refined versions aren't defined.
	-- If you create a set with both offense and defense modes, the offense mode should be first.
	-- EG: sets.Dagger.Accuracy.Evasion
	
	-- Normal melee group
--	sets.engaged = {ammo="Aurgelmir Orb +1",
--		head="Aya. Zucchetto +2",neck="Asperity Necklace",ear1="Cessance Earring",ear2="Brutal Earring",
--		body="Ayanmo Corazza +2",hands="Aya. Manopolas +2",ring1="Petrov Ring",ring2="Ilabrat Ring",
--		back=gear.stp_jse_back,waist="Windbuffet Belt +1",legs="Carmine Cuisses +1",feet="Carmine Greaves +1"}

	sets.engaged = {main="Crocea Mors",sub="Bunzi's Rod",head="Malignance Chapeau",
		body="Malignance Tabard",hands="Malignance gloves",
		legs="Malignance tights",feet="Sworn sabatons",neck="Anu torque",
		waist="Sailfi belt +1",right_ear="Lethargy Earring +2",left_ear="Sherida Earring",
		ring1="Chirich Ring +1",ring2="Ilabrat Ring",back="Null shawl",}
		
	sets.engaged.EnspellOnly = {
		head="Malignance Chapeau",neck="Dls. Torque +2",ear1="Suppanomimi",ear2="Digni. Earring",
		body="Ayanmo Corazza +2",hands="Malignance gloves",ring1="Metamor. Ring +1",ring2="Ramuh Ring +1",
		back=gear.nuke_jse_back,waist="Orpheus's Sash",legs="Carmine Cuisses +1",feet="Malignance Boots"}

	sets.engaged.Acc = {
		head="Malignance Chapeau",neck="Null Loop",ear1="Brutal Earring",ear2="Trux Earring",
		body="Malignance Tabard",hands="Nyame Gauntlets",ring1="Chirich Ring +1",ring2="Ilabrat Ring",
		back="Sucellos's Cape",waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Malignance Boots"}
		
	sets.engaged.FullAcc = {ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Null Loop",ear1="Cessance Earring",ear2="Sherida Earring",
		body="Ayanmo Corazza +2",hands="Malignance Gloves",ring1="Chirich Ring +1",ring2="Chirich Ring +1",
		back=gear.stp_jse_back,waist="Windbuffet Belt +1",legs="Malignance Tights",feet="Carmine Greaves +1"}

	sets.engaged.DT = {head="Leth. Chappel +3",
		body="Malignance Tabard",hands="Malignance gloves",
		legs="Nyame flanchard",feet="Malignance boots",
		neck="Loricate Torque +1",
		waist="Sailfi belt +1",
		right_ear="Lethargy Earring +2",
		left_ear="Telos Earring",
		ring1="Chirich Ring +1",
		back=gear.wsd_jse_back,}
		
	sets.engaged.Acc.DT = {ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Cessance Earring",ear2="Sherida Earring",
		body="Malignance Tabard",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Dark Ring",
		back="Moonlight Cape",waist="Flume Belt +1",legs="Malignance Tights",feet="Battlecast Gaiters"}
		
	sets.engaged.FullAcc.DT = {ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Cessance Earring",ear2="Sherida Earring",
		body="Malignance Tabard",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Dark Ring",
		back="Moonlight Cape",waist="Flume Belt +1",legs="Malignance Tights",feet="Battlecast Gaiters"}
		
	sets.engaged.EnspellAtk = {
		head="Sworn crown",neck="Anu torque",ear1="Sherida earring",ear2="Lethargy Earring +2",
		body="Sworn Platemail",hands="Sworn Gauntlets",ring1="Chirich Ring +1",ring2="Chirich Ring +1",
		back="Null shawl",waist="Orpheus's Sash",legs="Malignance Tights",feet="Sworn sabatons"}
		
	sets.engaged.DW = {main="Crocea Mors",sub="Bunzi's Rod", head="Malignance Chapeau",
		body="Malignance Tabard",hands="Malignance gloves",
		neck="Anu Torque",
		legs="Malignance Tights",feet="Sworn sabatons",
		left_ear="Sherida Earring",right_ear="Lethargy Earring +2",
		ring1="Chirich Ring +1",ring2="Chirich Ring +1",
		back="Null shawl",waist="Reiki Yotai"}
		
	sets.engaged.DW.Acc = {ammo="Aurgelmir Orb +1",
		head="Malignance Tabard",neck="Null Loop",ear1="Telos Earring",ear2="Lethargy Earring +2",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Chirich Ring +1",ring2="Chirich Ring +1",
		back=gear.wsd_jse_back,waist="Sailfi belt +1",legs="Nyame flanchard",feet="Malignance Boots"}
		
	sets.engaged.DW.FullAcc = {ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Combatant's Torque",ear1="Suppanomimi",ear2="Telos Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Chirich Ring +1",ring2="Chirich Ring +1",
		back=gear.stp_jse_back,waist="Olseni Belt",legs="Carmine Cuisses +1",feet="Malignance Boots"}
		
	sets.engaged.DW.DT = {ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Suppanomimi",ear2="Sherida Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Ilabrat Ring",
		back="Moonlight Cape",waist="Reiki Yotai",legs="Malignance Tights",feet="Malignance Boots"}
		
	sets.engaged.DW.Acc.DT = {ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Suppanomimi",ear2="Sherida Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Ilabrat Ring",
		back="Moonlight Cape",waist="Reiki Yotai",legs="Malignance Tights",feet="Malignance Boots"}
		
	sets.engaged.DW.FullAcc.DT = {ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Loricate Torque +1",ear1="Suppanomimi",ear2="Telos Earring",
		body="Malignance Tabard",hands="Malignance Gloves",ring1="Murky Ring",ring2="Ramuh Ring +1",
		back="Moonlight Cape",waist="Reiki Yotai",legs="Malignance Tights",feet="Malignance Boots"}
		
	sets.engaged.DW.EnspellAtk = {main="Ceremonial Dagger",sub="Qutrub Knife", ammo="Aurgelmir Orb +1",
		head="Malignance Chapeau",neck="Null Loop",ear1="Sherida earring",ear2="Lethargy Earring +2",
		body="Lethargy Sayon +3",hands="Bunzi's Gloves",ring1="Chirich Ring +1",ring2="Chirich Ring +1",
		back=gear.dw_jse_back,waist="Orpheus's Sash",legs="Malignance Tights",feet="Malignance Boots"}
		
end

-- Select default macro book on initial load or subjob change.
-- Default macro set/book
function select_default_macro_book()
	if player.sub_job == 'DNC' then
		set_macro_page(4, 8)
	elseif player.sub_job == 'NIN' then
		set_macro_page(4, 8)
	elseif player.sub_job == 'BLM' then
		set_macro_page(2, 8)
	else
		set_macro_page(3, 8)
	end
end

--Job Specific Trust Overwrite
function check_trust()
	if not moving then
		if state.AutoTrustMode.value and not data.areas.cities:contains(world.area) and (buffactive['Elvorseal'] or buffactive['Reive Mark'] or not player.in_combat) then
			local party = windower.ffxi.get_party()
			if party.p5 == nil then
				local spell_recasts = windower.ffxi.get_spell_recasts()

				if spell_recasts[980] < spell_latency and not have_trust("Yoran-Oran") then
					windower.chat.input('/ma "Yoran-Oran (UC)" <me>')
					tickdelay = os.clock() + 3
					return true
				elseif spell_recasts[984] < spell_latency and not have_trust("August") then
					windower.chat.input('/ma "August" <me>')
					tickdelay = os.clock() + 3
					return true
				elseif spell_recasts[967] < spell_latency and not have_trust("Qultada") then
					windower.chat.input('/ma "Qultada" <me>')
					tickdelay = os.clock() + 3
					return true
				elseif spell_recasts[914] < spell_latency and not have_trust("Ulmia") then
					windower.chat.input('/ma "Ulmia" <me>')
					tickdelay = os.clock() + 3
					return true
				elseif spell_recasts[979] < spell_latency and not have_trust("Selh'teus") then
					windower.chat.input('/ma "Selh\'teus" <me>')
					tickdelay = os.clock() + 3
					return true
				else
					return false
				end
			end
		end
	end
	return false
end

function user_job_buff_change(buff, gain)
	if buff:startswith('Addendum: ') or buff:endswith(' Arts') then
		style_lock = true
	end
	if buff == 'Silence' then
		windower.chat.input('I got Silenced.')
	end
end

function user_job_lockstyle()
	if player.sub_job == 'NIN' or player.sub_job == 'DNC' then
		if player.equipment.main == nil or player.equipment.main == 'empty' then
			windower.chat.input('/lockstyleset 040')
		elseif res.items[item_name_to_id(player.equipment.main)].skill == 3 then --Sword in main hand.
			if res.items[item_name_to_id(player.equipment.sub)].skill == 3 then --Sword/Sword.
				windower.chat.input('/lockstyleset 040')
			elseif res.items[item_name_to_id(player.equipment.sub)].skill == 2 then --Sword/Dagger.
				windower.chat.input('/lockstyleset 040')
			elseif res.items[item_name_to_id(player.equipment.sub)].skill == 11 then --Sword/Club.
				windower.chat.input('/lockstyleset 040')
			else
				windower.chat.input('/lockstyleset 040') --Catchall
			end
		elseif res.items[item_name_to_id(player.equipment.main)].skill == 2 then --Dagger in main hand.
			if res.items[item_name_to_id(player.equipment.sub)].skill == 3 then --Dagger/Sword.
				windower.chat.input('/lockstyleset 040')
			elseif res.items[item_name_to_id(player.equipment.sub)].skill == 2 then --Dagger/Dagger.
				windower.chat.input('/lockstyleset 040')
			elseif res.items[item_name_to_id(player.equipment.sub)].skill == 11 then --Dagger/Club.
				windower.chat.input('/lockstyleset 040')
			else
				windower.chat.input('/lockstyleset 040') --Catchall
			end
		elseif res.items[item_name_to_id(player.equipment.main)].skill == 11 then --Club in main hand.
			if res.items[item_name_to_id(player.equipment.sub)].skill == 3 then --Club/Sword.
				windower.chat.input('/lockstyleset 040')
			elseif res.items[item_name_to_id(player.equipment.sub)].skill == 2 then --Club/Dagger.
				windower.chat.input('/lockstyleset 040')
			elseif res.items[item_name_to_id(player.equipment.sub)].skill == 11 then --Club/Club.
				windower.chat.input('/lockstyleset 040')
			else
				windower.chat.input('/lockstyleset 040') --Catchall
			end
		end
	elseif player.sub_job == 'WHM' or state.Buff['Light Arts'] or state.Buff['Addendum: White'] then
		windower.chat.input('/lockstyleset 040')
	elseif player.sub_job == 'BLM' or state.Buff['Dark Arts'] or state.Buff['Addendum: Black'] then
		windower.chat.input('/lockstyleset 040')
	else
		windower.chat.input('/lockstyleset 040')
	end
end

autows_list = {['Naegling']='Savage Blade',['DualWeapons']='Savage Blade',['DualWeaponsAcc']='Savage Blade',['DualEvisceration']='Evisceration',['DualClubs']='Black Halo',['DualAeolian']='Aeolian Edge',['EnspellDW']='Sanguine Blade'}
-- Setup vars that are user-dependent.
function user_job_setup()
	state.OffenseMode:options('Normal', 'LowHaste', 'Ranged')
    state.HybridMode:options('Normal','DTLite','PDT','Ody')
    state.WeaponskillMode:options('Match','Normal','Acc','FullAcc','Proc')
    state.RangedMode:options('Normal', 'Acc')
    state.PhysicalDefenseMode:options('PDT')
	state.MagicalDefenseMode:options('MDT')
	state.ResistDefenseMode:options('MEVA')
    state.IdleMode:options('Normal','Craft')
	state.Weapons:options('Masamune','Polearm','Bow','Prime','ProcWeapon','ProcSword')

	gear.ws_jse_back = {name="Smertrios's Mantle",augments={'STR+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}}
	gear.stp_jse_back = {name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10','Damage taken-5%',}}
    -- Additional local binds
    send_command('bind ^` input /ja "Hasso" <me>')
    send_command('bind !` input /ja "Seigan" <me>')
	send_command('bind !backspace input /ja "Third Eye" <me>')
	send_command('bind @` gs c cycle SkillchainMode')
	send_command('bind !@^` gs c cycle Stance')
	send_command('bind ^q gs c weapons Bow;gs c update')
	send_command('bind @p gs c set skipprocweapons false;gs c weapons ProcWeapon;gs c set WeaponskillMode Proc;gs c update')
	send_command('bind !p gs c set skipprocweapons true;gs c weapons Default;gs c set WeaponskillMode Normal;gs c update')
	send_command('bind ^p gs c toggle IdleMode')

    select_default_macro_book()
	
	autows = 'Tachi: Gekko'
end

-- Define sets and vars used by this job file.
function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------
    
    -- Precast Sets
    -- Precast sets to enhance JAs
	sets.precast.JA.Meditate = {head="Myochin Kabuto",hands="Saotome Kote"}
	sets.precast.JA['Warding Circle'] = {head="Myochin Kabuto"}
	sets.precast.JA['Blade Bash'] = {hands="Sakonji Kote +3"}
	sets.precast.JA['Sekkanoki'] = {hands="Kasuga Kote +3"}
	sets.precast.JA['Sengikori'] = {feet="Kasuga sune-ate +3"}
	
    sets.precast.Step = {
        head="Kasuga Kabuto +3",neck="Moonbeam Nodowa",ear1="Mache Earring +1",ear2="Telos Earring",
        body="Kasuga Domaru +3",hands="Kasuga kote +3",ring1="Ramuh Ring +1",ring2="Ramuh Ring +1",
        back=gear.stp_jse_back,waist="Olseni Belt",legs="Kasuga Haidate +3",feet="Kasuga sune-ate +3"}
	
	--Treasure Hunter
	sets.precast.Step["Quickstep"] = set_combine(sets.precast.Step, {ammo="Per. Lucky egg",waist="Chaac belt", hands="Valorous Mitts"})
	sets.precast.JA['Provoke'] = {ammo="Per. Lucky egg",waist="Chaac belt", hands="Valorous Mitts"}
	
    sets.precast.JA['Violent Flourish'] = {ammo="Pemphredo Tathlum",
        head="Kasuga Kabuto +3",neck="Sanctity Necklace",ear1="Digni. Earring",ear2="Moonshade Earring",
        body="Kasuga Domaru +3",hands="Kasuga kote +3",ring1="Ramuh Ring +1",ring2="Ramuh Ring +1",
        back=gear.ws_jse_back,waist="Eschan Stone",legs="Kasuga Haidate +3",feet="Kasuga sune-ate +3"}

    -- Waltz set (chr and vit)
	sets.precast.Waltz = {
		head="Kasuga Kabuto +3",
		body="Kasuga Domaru +3",hands="Buremte Gloves",ring1="Spiral Ring",
		back="Iximulew Cape",waist="Caudata Belt",legs="Karieyh Brayettes +1",feet="Otronif Boots +1"}
        
    -- Don't need any special gear for Healing Waltz.
    sets.precast.Waltz['Healing Waltz'] = {}

    -- Fast cast sets for spells
    sets.precast.FC = {neck="Voltsurge Torque",ear1="Enchntr. Earring +1",ear2="Loquac. Earring",hands="Leyline Gloves",body="Sacro Breastplate",ring1="Lebeche Ring",ring2="Prolix Ring"}
	   
    -- Ranged snapshot gear
    sets.precast.RA = {}
	   
    -- Weaponskill sets
    -- Default set for any weaponskill that isn't any more specifically defined
	sets.precast.WS = {
		head="Mpaca's Cap",neck="Sam. Nodowa +2",ear1="Thrud Earring",ear2="Moonshade Earring",
		body="Sakonji Domaru +4",hands="Kasuga Kote +3",ring1="Niqmaddu Ring",ring2="Cornelia's Ring",
		back=gear.stp_jse_back,waist="Sailfi Belt +1",legs="Wakido Haidate +4",feet="Nyame sollerets"}
		
    sets.precast.WS.FullAcc = set_combine(sets.precast.WS, {head="Wakido Kabuto +4",neck="Sam. Nodowa +2",ear1="Mache Earring +1",ear2="Telos Earring",
	body="Sakonji Domaru +4",hands="Wakido Kote +4",ring1="Niqmaddu Ring",feet="Wakido Sune. +3"})
	
	sets.precast.WS.Proc = set_combine(sets.engaged, {})
	
    -- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.
    sets.precast.WS['Tachi: Fudo'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Fudo'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})
	
    sets.precast.WS['Tachi: Shoha'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Shoha'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})

    sets.precast.WS['Tachi: Rana'] = set_combine(sets.precast.WS, {ear2="Kasuga Earring +2",feet="Mpaca's Boots"})
    sets.precast.WS['Tachi: Rana'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})

    sets.precast.WS['Tachi: Kasha'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Kasha'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})

    sets.precast.WS['Tachi: Gekko'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Gekko'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})

    sets.precast.WS['Tachi: Yukikaze'] = set_combine(sets.precast.WS, {})
    sets.precast.WS['Tachi: Yukikaze'].FullAcc = set_combine(sets.precast.WS.FullAcc, {})

    sets.precast.WS['Tachi: Ageha'] = {ammo="Pemphredo Tathlum",
        head="Kasuga Kabuto +3",neck="Sanctity Necklace",ear1="Digni. Earring",ear2="Moonshade Earring",
        body="Kasuga Domaru +3",hands="Kasuga kote +3",ring1="Ramuh Ring +1",ring2="Cornelia's Ring",
        back=gear.ws_jse_back,waist="Eschan Stone",legs="Kasuga Haidate +3",feet="Kasuga sune-ate +3"}
		
    sets.precast.WS['Tachi: Hobaku'] = set_combine(sets.precast.WS['Tachi: Ageha'], {})
		
    sets.precast.WS['Tachi: Jinpu'] = {ammo="Knobkierrie",
        head="Nyame Helm",neck="Sam. Nodowa +2",ear1="Friomisi Earring",ear2="Moonshade Earring",
        body="Sakonji Domaru +4",hands="Kasuga Kote +3",ring1="Niqmaddu Ring",ring2="Cornelia's Ring",
        back=gear.ws_jse_back,waist="Orpheus's Sash",legs="Nyame Flanchard",feet="Nyame sollerets"}

	sets.precast.WS['Namas Arrow'] = {
		head="Nyame Helm",neck="Sam. Nodowa +2",ear1="Telos Earring",ear2="Crepuscular Earring",
        body="Nyame Mail",hands="Kasuga Kote +3",ring1="Cornelia's Ring",ring2="Regal Ring",
        back="Null shawl",waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	sets.precast.WS['Apex Arrow'] = set_combine(sets.precast.WS['Namas Arrow'])
	
    sets.precast.WS['Apex Arrow'].FullAcc = set_combine(sets.precast.WS['Namas Arrow'], {})
	
	sets.precast.WS['Stardiver'] = {
		head="Nyame Helm",neck="Fotia Gorget",ear1="Clearview Earring",ear2="Neritic Earring",
        body="Nyame Mail",hands="Nyame Gauntlets",ring1="Niqmaddu Ring",ring2="Cornelia's Ring",
        back="Terebellum mantle",waist="Fotia Belt",legs="Nyame Flanchard",feet="Thereoid Greaves"}
    sets.precast.WS['Stardiver'].FullAcc = set_combine(sets.precast.WS['Namas Arrow'], {})

	-- Swap to these on Moonshade using WS if at 3000 TP
	sets.MaxTP = {head="Nyame Helm",ear1="Thrud Earring",ear2="Kasuga Earring +2",}
	sets.AccMaxTP = {head="Nyame Helm",ear1="Thrud Earring",ear2="Kasuga Earring +2",}
	sets.AccDayMaxTPWSEars = {head="Nyame Helm",ear1="Mache Earring +1",ear2="Telos Earring"}
	sets.DayMaxTPWSEars = {head="Nyame Helm",ear1="Thrud Earring",ear2="Kasuga Earring +2",}
	sets.AccDayWSEars = {}
	sets.DayWSEars = {}
	--38
    -- Midcast Sets
    sets.midcast.FastRecast = {
        head="Loess Barbuta +1",neck="Voltsurge Torque",ear1="Enchntr. Earring +1",ear2="Loquac. Earring",
        body="Tartarus Platemail",hands="Leyline Gloves",ring1="Murky Ring",ring2="Prolix Ring",
        back="Moonlight Cape",waist="Tempus Fugit",legs="Wakido Haidate +4",feet="Amm Greaves"}
		
    -- Specific spells
    sets.midcast.Utsusemi = set_combine(sets.midcast.FastRecast, {back="Mujin Mantle"})
	
    -- Ranged gear
    sets.midcast.RA = {
        head="Nyame Helm",neck="Combatant's Torque",ear1="Telos Earring",ear2="Crepuscular Earring",
        body="Nyame Mail",hands="Kasuga Kote +3",ring1="Hajduk Ring",ring2="Regal Ring",
        back="Null shawl",waist="Reiki Yotai",legs="Nyame Flanchard",feet="Nyame Sollerets"}

    sets.midcast.RA.Acc = {
        head="Nyame Helm",neck="Combatant's Torque",ear1="Clearview Earring",ear2="Neritic Earring",
        body="Nyame Mail",hands="Kasuga Kote +3",ring1="Ilabrat Ring",ring2="Regal Ring",
        back="Null shawl",waist="Carrier's Sash",legs="Wakido Haidate +4",feet="Wakido Sune. +3"}

    
    -- Sets to return to when not performing an action.
    
    -- Resting sets
    sets.resting = {ammo="Staunch Tathlum +1",
        head=gear.valorous_wsd_head,neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Sacro Breastplate",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Dark Ring",
        back="Moonlight Cape",waist="Flume Belt +1",legs="Nyame Flanchard",feet="Nyame Sollerets"}
    

    -- Idle sets (default idle set not needed since the other three are defined, but leaving for testing purposes)
	
	sets.Kiting = {feet="Danzo Sune-ate"}

    sets.Reraise = {head="Twilight Helm",body="Twilight Mail"}
	
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {hands="Valorous Mitts"})
	--sets.TreasureHunter = {}
	
	sets.Skillchain = {}
	
    sets.idle = {ammo="Crepuscular Pebble",
        head="Wakido Kabuto +4",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Sacro Breastplate",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Shneddick Ring",
        back="Moonlight Cape",waist="Flume Belt +1",legs="Nyame Flanchard",feet="Danzo Sune-ate"}
	sets.idle.Craft = set_combine(sets.crafting, {})
		
    sets.idle.Weak = {ammo="Staunch Tathlum +1",
        head="Twilight Helm",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Twilight Mail",hands="Sakonji Kote +1",ring1="Murky Ring",ring2="Dark Ring",
        back="Moonlight Cape",waist="Flume Belt +1",legs="Nyame Flanchard",feet="Danzo Sune-ate"}
		
	sets.DayIdle = {}
	sets.NightIdle = {}
    
    -- Defense sets
    sets.defense.PDT = {ammo="Staunch Tathlum +1",
        head="Kasuga Kabuto +3",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Kasuga Domaru +3",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Patricius Ring",
        back="Moonlight Cape",waist="Ioskeha Belt",legs="Kasuga Haidate +3",feet="Nyame Sollerets"}

    sets.defense.MDT = {ammo="Staunch Tathlum +1",
        head="Kasuga Kabuto +3",neck="Twilight Torque",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Kasuga Domaru +3",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Archon Ring",
        back="Moonlight Cape",waist="Carrier's Sash",legs="Kasuga Haidate +3",feet="Nyame Sollerets"}
		
    sets.defense.MEVA = {ammo="Staunch Tathlum +1",
        head="Nyame Helm",neck="Warder's Charm +1",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Kasuga Domaru +3",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Shadow Ring",
        back="Moonlight Cape",waist="Carrier's Sash",legs="Nyame Flanchard",feet="Nyame Sollerets"}

    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion
    
    -- Normal melee group
    -- Delay 450 GK, 25 Save TP => 65 Store TP for a 5-hit (25 Store TP in gear)
	sets.engaged = {
		ammo="Crepuscular Pebble",head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Telos Earring",ear2="Kasuga Earring +2",
		body="Kasuga Domaru +3",hands="Tatena. Gote +1",ring1="Niqmaddu Ring",ring2="Chirich Ring +1",
		back="Null shawl",waist="Sailfi belt +1",legs="Tatena. Haidate +1",feet="Mpaca's Boots"}
    sets.engaged.LowHaste = {ammo="Amar Cluster",
        head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Telos Earring",ear2="Kasuga Earring +2",
        body="Kasuga Domaru +3",hands="Wakido Kote +4",ring1="Niqmaddu Ring",ring2="Chirich Ring +1",
        back=gear.stp_jse_back,waist="Sailfi belt +1",legs="Kasuga Haidate +3",feet="Mpaca's Boots"}
    sets.engaged.FullAcc = {ammo="Aurgelmir Orb +1",
        head="Wakido Kabuto +4",neck="Sam. Nodowa +2",ear1="Mache Earring +1",ear2="Telos Earring",
        body="Ken. Samue",hands="Wakido Kote +4",ring1="Regal Ring",ring2="Chirich Ring +1",
        back=gear.stp_jse_back,waist="Sailfi belt +1",legs="Wakido Haidate +4",feet="Wakido Sune. +3"}
    sets.engaged.PDT = {ammo="Staunch Tathlum +1",
        head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Kasuga Domaru +3",hands="Wakido Kote +4",ring1="Murky Ring",ring2="Chirich Ring +1",
        back="Moonlight Cape",waist="Ioskeha Belt",legs="Kasuga Haidate +3",feet="Nyame Sollerets"}
    sets.engaged.LowHaste.PDT = {ammo="Staunch Tathlum +1",
        head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Kasuga Domaru +3",hands="Wakido Kote +4",ring1="Murky Ring",ring2="Chirich Ring +1",
        back="Moonlight Cape",waist="Ioskeha Belt",legs="Kasuga Haidate +3",feet="Nyame Sollerets"}
    sets.engaged.FullAcc.PDT = {ammo="Staunch Tathlum +1",
        head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Kasuga Domaru +3",hands="Wakido Kote +4",ring1="Murky Ring",ring2="Chirich Ring +1",
        back="Moonlight Cape",waist="Ioskeha Belt",legs="Kasuga Haidate +3",feet="Nyame Sollerets"}
	sets.engaged.DTLite = {
		head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Telos Earring",ear2="Kasuga Earring +2",
		body="Kasuga Domaru +3",hands="Nyame Gauntlets",ring1="Niqmaddu Ring",ring2="Chirich Ring +1",
		back="Null shawl",waist="Sailfi belt +1",legs="Kasuga Haidate +3",feet="Nyame Sollerets"}
	sets.engaged.Ody = {
		head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Telos Earring",ear2="Kasuga Earring +2",
		body="Kasuga Domaru +3",hands="Mpaca's Gloves",ring1="Niqmaddu Ring",ring2="Chirich Ring +1",
		back="Null shawl",waist="Sailfi belt +1",legs="Mpaca's Hose",feet="Kasuga sune-ate +3"}
    sets.engaged.LowHaste.DTLite = {ammo="Staunch Tathlum +1",
        head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Kasuga Domaru +3",hands="Wakido Kote +4",ring1="Murky Ring",ring2="Chirich Ring +1",
        back="Moonlight Cape",waist="Ioskeha Belt",legs="Kasuga Haidate +3",feet="Nyame Sollerets"}
    sets.engaged.FullAcc.DTLite = {ammo="Staunch Tathlum +1",
        head="Kasuga Kabuto +3",neck="Sam. Nodowa +2",ear1="Alabaster Earring",ear2="Sanare Earring",
        body="Kasuga Domaru +3",hands="Wakido Kote +4",ring1="Murky Ring",ring2="Chirich Ring +1",
        back="Moonlight Cape",waist="Ioskeha Belt",legs="Kasuga Haidate +3",feet="Nyame Sollerets"}
        
	-- Weapons sets
	sets.weapons.Masamune = {main="Masamune",sub="Utu Grip",}
	sets.weapons.ProcWeapon = {main="Soboro Sukehiro",sub="Utu Grip",}
	sets.weapons.ProcSword = {main="Excalipoor II",sub=empty,}
	sets.weapons.Bow = {range="Yoichinoyumi",ammo="Yoichi's arrow",}
	sets.weapons.Polearm = {main="Shining One",sub="Utu Grip",}
	sets.weapons.Prime = {main="Kusanagi",sub="Utu Grip",}
	
	-- Buff sets
	sets.Cure_Received = {hands="Buremte Gloves",waist="Gishdubar Sash",legs="Kasuga Haidate +3"}
	sets.buff.Doom = set_combine(sets.buff.Doom, {})
	sets.buff.Sleep = {neck="Vim Torque +1"}
	--sets.buff.Hasso = {hands="Wakido Kote +4"}
	sets.buff['Third Eye'] = {} --legs="Sakonji Haidate +3"
    sets.buff.Sekkanoki = {hands="Kasuga Kote +3"}
    sets.buff.Sengikori = {feet="Kas. Sune-Ate +1"}
    sets.buff['Meikyo Shisui'] = {feet="Sak. Sune-Ate +1"}
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    -- Default macro set/book
    if player.sub_job == 'DNC' then
        set_macro_page(3, 1)
    elseif player.sub_job == 'WAR' then
        set_macro_page(1, 1)
    elseif player.sub_job == 'NIN' then
        set_macro_page(10, 1)
    elseif player.sub_job == 'THF' then
        set_macro_page(2, 1)
    else
        set_macro_page(1, 1)
    end
end

--Job Specific Trust Overwrite
function check_trust()
	if not moving then
		if state.AutoTrustMode.value and not data.areas.cities:contains(world.area) and (buffactive['Elvorseal'] or buffactive['Reive Mark'] or not player.in_combat) then
			local party = windower.ffxi.get_party()
			if party.p5 == nil then
				local spell_recasts = windower.ffxi.get_spell_recasts()
			
				if spell_recasts[980] < spell_latency and not have_trust("Trion") then
					windower.send_command('input /ma "Trion" <me>')
					tickdelay = os.clock() + 3
					return true
				elseif spell_recasts[952] < spell_latency and not have_trust("Qultada") then
					windower.send_command('input /ma "Qultada" <me>')
					tickdelay = os.clock() + 3
					return true
				elseif spell_recasts[967] < spell_latency and not have_trust("Joachim") then
					windower.send_command('input /ma "Joachim" <me>')
					tickdelay = os.clock() + 3
					return true
				elseif spell_recasts[914] < spell_latency and not have_trust("Apururu") then
					windower.send_command('input /ma "Apururu (UC)" <me>')
					tickdelay = os.clock() + 3
					return true
				elseif spell_recasts[979] < spell_latency and not have_trust("Shantotto") then
					windower.send_command('input /ma "Shantotto II" <me>')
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

function job_aftercast(spell, spellMap, eventArgs)
	
	if spell.type == 'WeaponSkill' and state.AutoWSMode.value then
		if autows == 'Tachi: Gekko' then
			autows = 'Tachi: Kasha'
			tickdelay = os.clock() + 4.5
		elseif autows == 'Tachi: Kasha' then
			autows = 'Tachi: Shoha'
			tickdelay = os.clock() + 4.5
		elseif autows == 'Tachi: Shoha' then
			autows = 'Tachi: Fudo'
			tickdelay = os.clock() + 4.5
		else
			autows = 'Tachi: Gekko'
			tickdelay = os.clock() + 9
		end
	end
end

function user_job_lockstyle()
	windower.chat.input('/lockstyleset 069')
end
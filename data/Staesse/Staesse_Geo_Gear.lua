function user_job_setup()

	-- Options: Override default values
    state.OffenseMode:options('Normal')
	state.CastingMode:options('Normal', 'Resistant', 'Fodder', 'Proc')
	state.IdleMode:options('Normal', 'PDT', 'Craft')
	state.PhysicalDefenseMode:options('PDT', 'NukeLock', 'GeoLock', 'PetPDT')
	state.MagicalDefenseMode:options('MDT', 'NukeLock')
	state.ResistDefenseMode:options('MEVA')
	state.Weapons:options('None','Maxentius','Prime','Idris','DualWeapons','Mpaca')

	gear.nuke_jse_back = {name="Nantosuelta's Cape",augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10'}}
	gear.idle_jse_back = {name="Nantosuelta's Cape",augments={'HP+60','Eva.+20 /Mag. Eva.+20','Pet: "Regen"+10'}}
	
	gear.obi_cure_back = "Tempered Cape +1"
	gear.obi_cure_waist = "Embla Sash"

	gear.obi_low_nuke_back = gear.nuke_jse_back
	gear.obi_low_nuke_waist = "Sekhmet Corset"

	gear.obi_high_nuke_back = gear.nuke_jse_back
	gear.obi_high_nuke_waist = "Refoccilation Stone"
	
	autoindi = "Fury"
	autogeo = "Frailty"
	
	-- Additional local binds
	send_command('bind ^` gs c cycle ElementalMode')
	send_command('bind !` input /ja "Full Circle" <me>')
	send_command('bind @f8 gs c toggle AutoNukeMode')
	send_command('bind @` gs c cycle MagicBurstMode')
	send_command('bind @f10 gs c cycle RecoverMode')
	send_command('bind ^backspace input /ja "Entrust" <me>')
	send_command('bind !backspace input /ja "Life Cycle" <me>')
	send_command('bind @backspace input /ma "Sleep II" <t>')
	send_command('bind ^delete input /ma "Aspir III" <t>')
	send_command('bind @delete input /ma "Sleep" <t>')
	send_command('bind ^p gs c toggle IdleMode')
	
	indi_duration = 290
	
	autonuke = 'Absorb-TP'
	
	select_default_macro_book()
end

function init_gear_sets()
	
	--------------------------------------
	-- Precast sets
	--------------------------------------

	-- Precast sets to enhance JAs
	sets.precast.JA.Bolster = {body="Bagua Tunic +1"}
	sets.precast.JA['Life Cycle'] = {body="Geo. Tunic +2",back=gear.idle_jse_back}
	sets.precast.JA['Radial Arcana'] = {feet="Bagua Sandals +4"}
	sets.precast.JA['Mending Halation'] = {legs="Bagua Pants +4"}
	sets.precast.JA['Full Circle'] = {head="Azimuth Hood +3",hands="Geo. Mitaines +4"}
	
	-- Indi Duration in slots that would normally have skill here to make entrust more efficient.
	sets.buff.Entrust = {}
	
	-- Relic hat for Blaze of Glory HP increase.
	sets.buff['Blaze of Glory'] = {}
	
	-- Fast cast sets for spells
	-- Ranged 3								=  3
	-- head 14 + neck 4 + ear 4 			= 22
	-- body 12 + hands 6 + ring2 4			= 22
	-- cape 10 + sash 4 + pants 11 + feet 6 = 31
	--										==78
	sets.precast.FC = {range="Dunna",ammo=empty,
		head="Merlinic hood",neck="Baetyl pendant",ear1="Malignance Earring",ear2="Alabaster Earring",
		body="Merlinic jubbah",hands="Volte Gloves",ring1="Murky Ring",ring2="Kishar Ring",
		back="Fi Follet Cape +1",waist="Embla sash",legs="Geo. Pants +4",feet="Volte Gaiters"}

	sets.precast.FC.Geomancy = set_combine(sets.precast.FC, {range="Dunna",ammo=empty})
    sets.precast.FC['Elemental Magic'] = set_combine(sets.precast.FC, {hands="Geo. Mitaines +4"})
	sets.precast.FC.Cure = set_combine(sets.precast.FC, { })
	sets.precast.FC.Curaga = sets.precast.FC.Cure
	
	sets.Self_Healing = {neck="Phalaina Locket",ring1="Kunaji Ring",ring2="Asklepian Ring",waist="Gishdubar Sash"}
	sets.Cure_Received = {neck="Phalaina Locket",ring1="Kunaji Ring",ring2="Asklepian Ring",waist="Gishdubar Sash"}
	sets.Self_Refresh = {back="Grapevine Cape",waist="Gishdubar Sash",feet="Inspirited Boots"}
	
    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, { })
    sets.precast.FC.Stoneskin = set_combine(sets.precast.FC['Enhancing Magic'], {})
	sets.precast.FC.Impact = set_combine(sets.precast.FC, {head=empty,body="Twilight Cloak"})
	sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {main="Daybreak",sub="Genmei Shield"})
	
	-- Weaponskill sets
	-- Default set for any weaponskill that isn't any more specifically defined
	sets.precast.WS = {
		head="Nyame Helm",neck="Null Loop",ear1="Moonshade Earring",ear2="Alabaster earring",
		body="Nyame Mail",hands="Nyame Gauntlets",ring1="Metamor. Ring +1",ring2="Cornelia's Ring",
		back="Null Shawl",waist="Null Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}

	--------------------------------------
	-- Midcast sets
	--------------------------------------

    sets.midcast.FastRecast = {range="Dunna",ammo=empty,
		head="Merlinic hood",neck="Baetyl pendant",ear1="Malignance Earring",ear2="Alabaster earring",
		body="Merlinic jubbah",hands="Volte Gloves",ring1="Murky Ring",ring2="Kishar Ring",
		back="Fi Follet Cape +1",waist="Embla sash",legs="Geo. Pants +4",feet="Volte Gaiters"}

	sets.midcast.Geomancy = {main="Idris",sub="Genmei Shield",range="Dunna",ammo=empty,
		head="Azimuth Hood +3",neck="Loricate torque +1",ear1="Malignance Earring",ear2="Alabaster Earring",
		body="Nyame mail",hands="Geo. Mitaines +4",ring1="Murky Ring",ring2="Dark Ring",
		back="Solemnity Cape",waist="Austerity Belt +1",legs="Azimuth Tights +3",feet="Azimuth gaiters +3"}


	--Extra Indi duration as long as you can keep your 900 skill cap.
	sets.midcast.Geomancy.Indi = set_combine(sets.midcast.Geomancy, {back="Lifestream cape",legs="Bagua Pants +4",feet="Azimuth gaiters +3"})
		
    sets.midcast.Cure = {main="Bunzi's rod",sub="Sors Shield",ammo="Hasty Pinion +1",
        head="Amalric Coif +1",neck="Incanter's Torque",ear1="Gifted Earring",ear2="Alabaster Earring",
        body="Zendik Robe",hands="Bokwus Gloves",ring1="Naji's loop",ring2="Menelaus's Ring",
        back="Tempered Cape +1",waist="Embla Sash",legs="Geo. Pants +4",feet="Vanya Clogs"}
		
    sets.midcast.LightWeatherCure = {main="Chatoyant Staff",sub="Curatio Grip",ammo="Hasty Pinion +1",
        head="Amalric Coif +1",neck="Phalaina Locket",ear1="Gifted Earring",ear2="Alabaster Earring",
        body="Vrikodara Jupon",hands="Telchine Gloves",ring1="Janniston Ring",ring2="Menelaus's Ring",
        back="Twilight Cape",waist="Hachirin-no-Obi",legs="Geo. Pants +4",feet="Vanya Clogs"}
		
		--Cureset for if it's not light weather but is light day.
    sets.midcast.LightDayCure = {main=gear.gada_healing_club,sub="Sors Shield",ammo="Hasty Pinion +1",
        head="Amalric Coif +1",neck="Incanter's Torque",ear1="Gifted Earring",ear2="Alabaster Earring",
        body="Zendik Robe",hands="Telchine Gloves",ring1="Janniston Ring",ring2="Lebeche Ring",
        back="Twilight Cape",waist="Hachirin-no-Obi",legs="Geo. Pants +4",feet="Vanya Clogs"}

    sets.midcast.Curaga = set_combine(sets.midcast.Cure, {main="Bunzi's rod",sub="Sors Shield"})

	sets.midcast.Cursna =  set_combine(sets.midcast.Cure, {neck="Debilis Medallion",hands="Hieros Mittens",
		back="Oretan. Cape +1",ring1="Haoma's Ring",ring2="Menelaus's Ring",waist="Embla Sash",feet="Vanya Clogs"})
	
	sets.midcast.StatusRemoval = set_combine(sets.midcast.FastRecast, {main=gear.grioavolr_fc_staff,sub="Clemency Grip"})
	
    sets.midcast['Elemental Magic'] = {main="Bunzi's rod",sub="Ammurapi Shield",ammo="Ghastly Tathlum +1",
        head="Ea Hat +1",neck="Sibyl scarf",ear1="Regal Earring",ear2="Friomisi Earring",
        body="Ea houppelande +1",hands="Amalric Gages +1",ring1="Mujin Band",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist="Hachirin-no-Obi",legs="Amalric slops +1",feet="Azimuth gaiters +3"}

    sets.midcast['Elemental Magic'].Resistant = {main="Bunzi's rod",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
        head=gear.merlinic_nuke_head,neck="Sanctity Necklace",ear1="Regal Earring",ear2="Malignance Earring",
        body=gear.merlinic_nuke_body,hands="Mallquis Cuffs +2",ring1="Shiva Ring +1",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist="Yamabuki-no-Obi",legs="Merlinic Shalwar",feet="Amalric Nails +1"}
		
    sets.midcast['Elemental Magic'].Proc = {main=empty,sub=empty,ammo="Impatiens",
        head="Vanya Hood",neck="Loricate Torque +1",ear1="Gifted Earring",ear2="Loquac. Earring",
        body="Seidr Cotehardie",hands="Regal Cuffs",ring1="Kishar Ring",ring2="Prolix Ring",
        back="Swith Cape +1",waist="Embla Sash",legs="Assid. Pants +1",feet="Regal Pumps +1"}
		
    sets.midcast['Elemental Magic'].Fodder = {main="Bunzi's rod",sub="Ammurapi Shield",ammo="Ghastly Tathlum +1",
        head=gear.merlinic_nuke_head,neck="Saevus Pendant +1",ear1="Crematio Earring",ear2="Friomisi Earring",
        body=gear.merlinic_nuke_body,hands="Mallquis Cuffs +2",ring1="Shiva Ring +1",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist=gear.ElementalObi,legs="Merlinic Shalwar",feet="Amalric Nails +1"}
		
    sets.midcast['Elemental Magic'].HighTierNuke = {main="Bunzi's rod",sub="Ammurapi Shield",ammo="Ghastly Tathlum +1",
        head="Ea Hat +1",neck="Sibyl scarf",ear1="Regal Earring",ear2="Friomisi Earring",
        body="Ea houppelande +1",hands="Amalric Gages +1",ring1="Mujin Band",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist="Hachirin-no-Obi",legs="Amalric slops +1",feet="Azimuth gaiters +3"}
		
    sets.midcast['Elemental Magic'].HighTierNuke.Resistant = {main="Bunzi's rod",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
        head=gear.merlinic_nuke_head,neck="Sanctity Necklace",ear1="Regal Earring",ear2="Malignance Earring",
        body=gear.merlinic_nuke_body,hands="Amalric Gages +1",ring1="Metamor. Ring +1",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist="Yamabuki-no-Obi",legs="Merlinic Shalwar",feet="Amalric Nails +1"}

	sets.midcast['Elemental Magic'].HighTierNuke.Fodder = {main="Bunzi's rod",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
        head=gear.merlinic_nuke_head,neck="Saevus Pendant +1",ear1="Regal Earring",ear2="Malignance Earring",
        body=gear.merlinic_nuke_body,hands="Amalric Gages +1",ring1="Metamor. Ring +1",ring2="Freke Ring",
        back=gear.nuke_jse_back,waist=gear.ElementalObi,legs="Merlinic Shalwar",feet="Amalric Nails +1"}
		
    sets.midcast['Dark Magic'] = {
        head="Azimuth Hood +3",neck="Erra Pendant",ear1="Malignance Earring",ear2="Alabaster Earring",
        body="Geomancy Tunic +4",hands="Azimuth Gloves +3",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
        back=gear.nuke_jse_back,waist="Null Belt",legs="Azimuth Tights +3",feet="Azimuth Gaiters +3"}
		
    sets.midcast.Drain = {
        head="Bagua Galero +4",neck="Erra Pendant",ear1="Malignance Earring",ear2="Alabaster Earring",
        body="Geomancy Tunic +4",hands="Azimuth Gloves +3",ring1="Archon Ring",ring2="Stikini Ring +1",
        back=gear.nuke_jse_back,waist="Fucho-no-obi",legs="Azimuth Tights +3","Azimuth Gaiters +3"}
    
    sets.midcast.Aspir = sets.midcast.Drain
		
	sets.midcast.Stun = {ammo="Hasty Pinion +1",
		head="Amalric Coif +1",neck="Voltsurge Torque",ear1="Enchntr. Earring +1",ear2="Malignance Earring",
		body="Zendik Robe",hands="Volte Gloves",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back="Lifestream Cape",waist="Embla Sash",legs="Psycloth Lappas",feet="Regal Pumps +1"}
		
	sets.midcast.Stun.Resistant = {
		head="Amalric Coif +1",neck="Erra Pendant",ear1="Regal Earring",ear2="Malignance Earring",
		body="Zendik Robe",hands="Amalric Gages +1",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Merlinic Shalwar",feet=gear.merlinic_aspir_feet}
		
	sets.midcast.Impact = {
        head=empty,neck="Erra Pendant",ear1="Malignance Earring",ear2="Alabaster Earring",
        body="Twilight Cloak",hands="Azimuth Gloves +3",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
        back=gear.nuke_jse_back,waist="Null Belt",legs="Azimuth Tights +3",feet="Azimuth Gaiters +3"}
		
	sets.midcast.Dispel = {
		head="Amalric Coif +1",neck="Erra Pendant",ear1="Regal Earring",ear2="Malignance Earring",
		body="Zendik Robe",hands="Amalric Gages +1",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Acuity Belt +1",legs="Merlinic Shalwar",feet=gear.merlinic_aspir_feet}

	sets.midcast.Dispelga = set_combine(sets.midcast.Dispel, {main="Daybreak",sub="Ammurapi Shield"})
		
	sets.midcast['Enfeebling Magic'] = {ammo="Pemphredo Tathlum",
        head="Azimuth Hood +3",neck="Erra Pendant",ear1="Malignance Earring",ear2="Alabaster Earring",
        body="Azimuth Coat +3",hands="Azimuth Gloves +3",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
        back=gear.nuke_jse_back,waist="Null Belt",legs="Azimuth Tights +3",feet="Azimuth Gaiters +3"}
		
	sets.midcast['Enfeebling Magic'].Resistant = {main="Bunzi's rod",sub="Ammurapi Shield",ammo="Pemphredo Tathlum",
		head="Befouled Crown",neck="Erra Pendant",ear1="Regal Earring",ear2="Digni. Earring",
		body=gear.merlinic_nuke_body,hands="Regal Cuffs",ring1="Metamor. Ring +1",ring2="Stikini Ring +1",
		back=gear.nuke_jse_back,waist="Luminary Sash",legs="Psycloth Lappas",feet="Skaoi Boots"}
		
    sets.midcast.ElementalEnfeeble = set_combine(sets.midcast['Enfeebling Magic'], {head="Amalric Coif +1",ear2="Malignance Earring",waist="Acuity Belt +1"})
    sets.midcast.ElementalEnfeeble.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {head="Amalric Coif +1",ear2="Malignance Earring",waist="Acuity Belt +1"})
	
	sets.midcast.IntEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {})
	sets.midcast.IntEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})
	
	sets.midcast.MndEnfeebles = set_combine(sets.midcast['Enfeebling Magic'], {})
	sets.midcast.MndEnfeebles.Resistant = set_combine(sets.midcast['Enfeebling Magic'].Resistant, {})
	
	sets.midcast.Dia = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast['Dia II'] = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	
	sets.midcast.Bio = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	sets.midcast['Bio II'] = set_combine(sets.midcast['Enfeebling Magic'], sets.TreasureHunter)
	
	sets.midcast['Divine Magic'] = set_combine(sets.midcast['Enfeebling Magic'], {ring1="Stikini Ring +1"})
		
	sets.midcast['Enhancing Magic'] = {sub="Ammurapi Shield",ammo="Hasty Pinion +1",
		head="Telchine Cap",neck="Incanter's Torque",ear1="Andoaa Earring",ear2="Gifted Earring",
		body="Telchine Chas.",hands="Telchine Gloves",ring1="Stikini Ring +1",ring2="Stikini Ring +1",
		back="Perimede Cape",waist="Embla Sash",legs="Telchine Braconi",feet="Telchine Pigaches"}
		
	sets.midcast.Stoneskin = set_combine(sets.midcast['Enhancing Magic'], {neck="Nodens Gorget",ear2="Earthcry Earring",waist="Siegel Sash",legs="Shedir Seraweels"})
	
	sets.midcast.Refresh = set_combine(sets.midcast['Enhancing Magic'], {head="Amalric Coif +1"})
	
	sets.midcast.Aquaveil = set_combine(sets.midcast['Enhancing Magic'], {main="Vadose Rod",sub="Genmei Shield",head="Amalric Coif +1",hands="Regal Cuffs",waist="Emphatikos Rope",legs="Shedir Seraweels"})
	
	sets.midcast.BarElement = set_combine(sets.precast.FC['Enhancing Magic'], {legs="Shedir Seraweels"})
	
	sets.midcast.Protect = set_combine(sets.midcast['Enhancing Magic'], {ring2="Sheltered Ring",ear1="Gifted Earring",ear2="Malignance Earring",waist="Sekhmet Corset"})
	sets.midcast.Protectra = set_combine(sets.midcast['Enhancing Magic'], {ring2="Sheltered Ring",ear1="Gifted Earring",ear2="Malignance Earring",waist="Sekhmet Corset"})
	sets.midcast.Shell = set_combine(sets.midcast['Enhancing Magic'], {ring2="Sheltered Ring",ear1="Gifted Earring",ear2="Malignance Earring",waist="Sekhmet Corset"})
	sets.midcast.Shellra = set_combine(sets.midcast['Enhancing Magic'], {ring2="Sheltered Ring",ear1="Gifted Earring",ear2="Malignance Earring",waist="Sekhmet Corset"})

	--------------------------------------
	-- Idle/resting/defense/etc sets
	--------------------------------------

	-- Resting sets
	sets.resting = {main="Chatoyant Staff",sub="Oneiros Grip",
		head="Befouled Crown",neck="Chrys. Torque",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Azimuth Coat +3",hands=gear.merlinic_refresh_hands,ring1="Murky Ring",ring2="Dark Ring",
		back="Umbra Cape",legs="Assid. Pants +1",feet=gear.merlinic_refresh_feet}
	sets.idle.Craft = set_combine(sets.crafting, {})

	-- Idle sets

	sets.idle = {main='Maxentius',sub='Ammurapi Shield',
		head="Azimuth Hood +3",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Azimuth Coat +3",hands="Volte Gloves",ring1="Murky Ring",ring2="Shneddick Ring",
		back="Umbra Cape",waist="Platinum Moogle Belt",legs="Nyame Flanchard",feet="Volte Gaiters"}
		
	sets.idle.PDT = {main="Malignance Pole",sub="Umbra Strap",
		head="Nyame Helm",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Jhakri Robe +2",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Shadow Ring",
		back="Shadow Mantle",waist="Carrier's Sash",legs="Nyame Flanchard",feet="Mallquis Clogs +2"}

	-- .Pet sets are for when Luopan is present.
	sets.idle.Pet = {main='Maxentius',sub='Ammurapi Shield',range="Dunna",ammo=empty,
		head="Azimuth Hood +3",neck="Bagua Charm +2",ear1="Alabaster Earring",ear2="Handler's Earring +1",
		body="Azimuth Coat +3",hands="Geo. Mitaines +4",ring1="Murky Ring",ring2="Dark Ring",
		back=gear.idle_jse_back,waist="Isa Belt",legs="Nyame flanchard",feet="Bagua Sandals +4"}

	sets.idle.PDT.Pet = {main='Maxentius',sub='Ammurapi Shield',range="Dunna",ammo=empty,
		head="Azimuth Hood +3",neck="Loricate Torque +1",ear1="Handler's Earring",ear2="Handler's Earring +1",
		body="Nyame Mail",hands="Geo. Mitaines +4",ring1="Murky Ring",ring2="Dark Ring",
		back=gear.idle_jse_back,waist="Isa Belt",legs="Nyame Flanchard",feet="Bagua Sandals +4"}

	-- .Indi sets are for when an Indi-spell is active.
	sets.idle.Indi = set_combine(sets.idle, {})
	sets.idle.Pet.Indi = set_combine(sets.idle.Pet, {})
	sets.idle.PDT.Indi = set_combine(sets.idle.PDT, {}) 
	sets.idle.PDT.Pet.Indi = set_combine(sets.idle.PDT.Pet, {})

	sets.idle.Weak = {main="Bolelabunga",sub="Genmei Shield",
		head="Befouled Crown",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Ethereal Earring",
		body="Jhakri Robe +2",hands=gear.merlinic_refresh_hands,ring1="Murky Ring",ring2="Dark Ring",
		back="Umbra Cape",waist="Carrier's Sash",legs="Assid. Pants +1",feet="Azimuth gaiters +3"}

	-- Defense sets
	
	sets.defense.PDT = {ammo="Staunch Tathlum +1",
		head="Nyame Helm",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Handler's Earring +1",
		body="Mallquis Saio +2",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Dark Ring",
		back="Umbra Cape",waist="Carrier's Sash",legs="Nyame Flanchard",feet="Azimuth gaiters +3"}

	sets.defense.MDT = {ammo="Staunch Tathlum +1",
		head="Azimuth Hood +3",neck="Loricate Torque +1",ear1="Alabaster Earring",ear2="Handler's Earring +1",
		body="Mallquis Saio +2",hands="Nyame Gauntlets",ring1="Murky Ring",ring2="Dark Ring",
		back="Umbra Cape",waist="Carrier's Sash",legs="Nyame Flanchard",feet="Azimuth gaiters +3"}
		
    sets.defense.MEVA = {ammo="Staunch Tathlum +1",
        head="Azimuth Hood +3",neck="Warder's Charm +1",ear1="Alabaster Earring",ear2="Sanare Earring",
		body=gear.merlinic_nuke_body,hands="Telchine Gloves",ring1="Vengeful Ring",Ring2="Purity Ring",
        back=gear.idle_jse_back,waist="Luminary Sash",legs="Telchine Braconi",feet="Azimuth gaiters +3"}
		
	sets.defense.PetPDT = sets.idle.PDT.Pet
		
	sets.defense.NukeLock = sets.midcast['Elemental Magic']
	
	sets.defense.GeoLock = sets.midcast.Geomancy.Indi

	sets.Kiting = {feet="Herald's Gaiters"}
	sets.latent_refresh = {waist="Fucho-no-obi"}
	sets.latent_refresh_grip = {sub="Oneiros Grip"}
	sets.TPEat = {neck="Chrys. Torque"}
	sets.DayIdle = {}
	sets.NightIdle = {}
	sets.TreasureHunter = set_combine(sets.TreasureHunter, {feet=gear.merlinic_treasure_feet})
	
	sets.HPDown = {head="Pixie Hairpin +1",ear1="Mendicant's Earring",ear2="Evans Earring",
		body="Jhakri Robe +2",hands="Jhakri Cuffs +2",ring1="Mephitas's Ring +1",ring2="Mephitas's Ring",
		back="Swith Cape +1",legs="Shedir Seraweels",feet="Jhakri Pigaches +2"}
	
	sets.buff.Doom = set_combine(sets.buff.Doom, {})

	--------------------------------------
	-- Engaged sets
	--------------------------------------

	-- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
	-- sets if more refined versions aren't defined.
	-- If you create a set with both offense and defense modes, the offense mode should be first.
	-- EG: sets.engaged.Dagger.Accuracy.Evasion

	-- Normal melee group
	sets.engaged = {ammo="Hasty Pinion +1",
		head="Azimuth Hood +3",neck="Null loop",ear1="Telos Earring",ear2="Brutal Earring",
		body="Azimuth Coat +3",hands="Azimuth gloves +3",ring1="Chirich Ring +1",ring2="Chirich Ring +1",
		back="Null shawl",waist="Grunfeld Rope",legs="Azimuth tights +3",feet="Azimuth gaiters +3"}
		
	sets.engaged.DW = {ammo="Hasty Pinion +1",
		head="Befouled Crown",neck="Null loop",ear1="Dudgeon Earring",ear2="Heartseeker Earring",
		body="Jhakri Robe +2",hands="Regal Cuffs",ring1="Ramuh Ring +1",ring2="Ramuh Ring +1",
		back="Null shawl",waist="Embla Sash",legs="Assid. Pants +1",feet="Battlecast Gaiters"}

	--------------------------------------
	-- Custom buff sets
	--------------------------------------
	
	-- Gear that converts elemental damage done to recover MP.	
	sets.RecoverMP = {body="Seidr Cotehardie"}
	
	-- Gear for Magic Burst mode.
    sets.MagicBurst = {main="Bunzi's rod",sub="Ammurapi Shield",ammo="Ghastly Tathlum +1",
		head="Ea Hat +1",neck="Sibyl Scarf",ear1="Malignance earring",ear2="Friomisi Earring",
		body="Ea houppelande +1",hands="Amalric Gages +1",ring1="Freke Ring",ring2="Mujin Band",
		back=gear.nuke_jse_back,waist="Hachirin-no-Obi",legs="Azimuth tights +3",feet="Azimuth gaiters +3"}
	sets.ResistantMagicBurst = {main=gear.grioavolr_nuke_staff,sub="Enki Strap",head="Ea Hat +1",neck="Mizu. Kubikazari",body="Ea houppelande +1",ring1="Mujin Band",legs="Ea Slops +1",feet="Jhakri Pigaches +2"}
	
	sets.buff.Sublimation = {waist="Embla Sash"}
    sets.buff.DTSublimation = {waist="Embla Sash"}
	
	-- Weapons sets
	sets.weapons.Maxentius = {main='Maxentius',sub='Ammurapi Shield'}
	sets.weapons.Prime = {main='Prime Maul',sub='Ammurapi Shield'}
	sets.weapons.Idris = {main='Idris',sub='Ammurapi Shield'}
	sets.weapons.DualWeapons = {main='Maxentius',sub='Nehushtan'}
	sets.weapons.Mpaca = {main="Mpaca's Staff",sub=''}
end

function user_job_lockstyle()
	windower.chat.input('/lockstyleset 015')
end

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
	set_macro_page(4, 10)
end
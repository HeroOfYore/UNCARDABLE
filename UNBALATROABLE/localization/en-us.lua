return {
    ["misc"] ={
        quips = {
            dq_1={
                "Yikes! I hope you",
                "have a few tricks",
                "up your sleeve for",
                "this final challenge!",
            },
            lq_1={
                "Wow, that was",
                "{E:1}way{} off tune",
            },
            lq_10={
                "F. Retry?",
            },
            lq_2={
                "Are you even",
                "a real DJ?",
            },
            lq_3={
                "Wouldn't be",
                "the first time...",
            },
            lq_4={
                "10 years of",
                "Prisonball for you!",
            },
            lq_5={
                "No sausage,",
                "only make!",
            },
            lq_6={
                "Get me. Out.",
                "Of this moment.",
            },
            lq_7={
                "I'm so fucking",
                "TIIIIIRED!",
            },
            lq_8={
                "You're doing the",
                "same shit.",
            },
            lq_9={
                "I've been WAITING and WAITING and WAITING",
                "and WAITING and WAITING and WAITING",
                "for you.",
            },
            wq_1={
                "Oh my God, it's you!",
                "BEAT UNBEATABLE!",
            },
            wq_2={
                "YEAH YEAH YEAH YEAH",
                "YEAH YEAH YEAH YEAH",
            },
            wq_3={
                "That's all there is to it!",
            },
            wq_4={
                "Only sausage,",
                "no make!",
            },    
            wq_5={
                "You do crimes!",
            },
            wq_6={
                "Lose your voice.",
                "Find your way.",
            },
            wq_7={
                "Batta-SWING!",
            },
            uncardable_custom_lq1 = {
                "I really hate to say it... ",
                "but you didn't need",
                "that third chorus.",
            },
            uncardable_custom_lq2 = {
                "Y'know, you're supposed to",
                "{E:1}find{} your way.",
            },
            uncardable_custom_lq3 = {
                "Heyyyyyyyyyyy.",
                "Welcome back to ",
                "the results screen.",
            },
            uncardable_custom_lq4 = {
                "You might need this clown",
                "makeup more than me, girlie",
            },
            uncardable_custom_lq5 = {
                "{E:2}NOT{} my",
                "goddamn name",
            },
            uncardable_custom_lq6 = {
                "{E:1}zzzzzzz",
            },

        --space here for more custom loss quips
            uncaradble_custom_wq1 = {
                "I'm Beat and",
                "I'm posting.",
            },
            uncardable_custom_wq2 = {
                "Custard..."
            },
            uncardable_custom_wq3 = {
                "Oh my god I can finally",
                "take this makeup off now."
            },
            uncardable_custom_wq4 = {
                "Wow. Can we not tell",
                "jumprope girl about",
                "that number?",
            },
            uncardable_custom_wq5 = {
                "Hey! You did it!",
                "You UNBEATABLE'd!",
            },
        },
        ["dictionary"] = {
            ["UNCARDABLE_artist"] = 'Artist',
            uncardable_art_credit = "Art by ",
            uncardable_and = " and ",
            msg_eaten = "all gone",
            msg_fed = "QUAVERLINGS SATIATED",
            extras_crash_warning = {
                name = "The Eye",
                text = {
                    "No repeat hand",
                        "types this round",
                        "1% chance of crashing on hand played"
                },
            },
            --intro stuff
            k_uncardable_extras_dialog_intro_next = "Next",
            k_uncardable_intro_dialog_none_text = "None",
            k_uncardable_intro_dialog_none_desc = "No extras; just the reskins",
            k_uncardable_intro_dialog_some_text = "Some",
            k_uncardable_intro_dialog_some_desc = "Chipispis mode, some renamed hands, and renamed jokers",
            k_uncardable_intro_dialog_all_text = "All",
            k_uncardable_intro_dialog_all_desc = "Everything. Definitely make sure to switch decks in the Customize Deck menu",
            k_uncardable_extra_dialog_finish = "Select",
            --ui stuff
            uncard_chips = "chipispis",
            uncard_skins = "Reskin Selection",
            uncard_planets = "Planet Selection",
            uncard_palettes={
                'Default',
                'UNBEATABLE Default',
                'Inverted',
                'Creamsicle',
                'Monochrome',
                'Lcd',
                'Aero',
                'Beat',
                'Quaver',
                'Anti-Beat',
                'Apoco',
                'Chi',
                'Clef',
                'D-CELL',
                'Hakuno',
                'Hyperchrome',
                'OMF',
                'Grace',
                'Eve',
                'Rest(OMF)',
                'Poco',
                'Rhythm Doctor',
                'Rest',
                'Trans Rights',
                'V/S',
                'Ilot',
                'Mona',
                'Bolt',
                'Cadence',
                'Bunkbed Junction',
                'SRXD',
                'Banana Ketchup',
                'Postergirlxoxo',
                'Ikeiwa',
                'Starburst',
                'Nocturne',
                'Mascot Dragon',
                '(spell)BANG',                
                'Sleepy Hour',
                'Mighty Magical',
                'Gungworks',
                'Niko',
                'Darkmode',
                'Green With It',
                'Deluxe',
                'Crest',
                'DC',
                'Penny',
                'Sforzando',
                'Birdbrain',
                'Birdbrain Inverted',
                'Girls Love Girls!',
                'Greg\'s Truck',
                'Gumball',
                'Jamie Paige',
                'Malwort',
                'Paisley Pudge',
                'Shrimp',
                'Twindrill(Dark)',
                'Twindrill(Light)',
                "Treble",
                'RJ',
                'Octave',
                'Octave (Darkmode)',
                'DORU_TEST',
            },
            credits_tabs= 'Credits Tab',
        },
        v_dictionary = {
            a_mult_minus="-#1# Mult",
        },
        poker_hand_descriptions={
            ["Five of a Kind"]={
                "5 cards with the same rank",
            },
            Flush={
                "5 cards that share the same suit",
            },
            ["Flush Five"]={
                "5 cards with the same rank and suit",
            },
            ["Flush House"]={
                "A Three of a Kind and a Pair with",
                "all cards sharing the same suit",
            },
            ["Four of a Kind"]={
                "4 cards with the same rank. They may",
                "be played with 1 other unscored card",
            },
            ["Full House"]={
                "A Three of a Kind and a Pair",
            },
            ["High Card"]={
                "If the played hand is not any of the above",
                "hands, only the highest ranked card scores",
            },
            Pair={
                "2 cards that share the same rank. They may",
                "be played with up to 3 other unscored cards",
            },
            ["Royal Flush"]={
                "5 cards in a row (consecutive ranks) with",
                "all cards sharing the same suit",
            },
            Straight={
                "5 cards in a row (consecutive ranks, any suit)",
            },
            ["Straight Flush"]={
                "5 cards in a row (consecutive ranks) with",
                "all cards sharing the same suit",
            },
            ["Three of a Kind"]={
                "3 cards with the same rank. They may be",
                "played with up to 2 other unscored cards",
            },
            ["Two Pair"]={
                "2 pairs of cards with different ranks, may",
                "be played with 1 other unscored card",
            },
        },
        poker_hands={            
            ["Five of a Kind"]="Five of a Kind",
            Flush="Flush",
            ["Flush Five"]="Flush Five",
            ["Flush House"]="Flush House",
            ["Four of a Kind"]="Four of a Kind",
            ["Four of a Kind Yuri"]="Polycule",
            ["Full House"]="Full House",
            ["High Card"]="High Card",
            ["High Card Octave"] = "Octave",
            Pair="Pair",
            ["Pair Yuri"] = "Yuri",
            ["Royal Flush"]="Royal Flush",
            Straight="Lesbian",
            ["Straight Flush"]="Sapphic Flush",
            ["Three of a Kind"]="Three of a Kind",
            ["Three of a Kind Yuri"]="Polycule",
            ["Two Pair"]="Two Pair",
            ["Two Pair Yuri"] = "Open Relationship",
        },
    },
    ["descriptions"]={
        ["UNCARDABLE Artist"] = {
            ['heroofyore'] = {
                ['text'] =
                {
                    "HeroOfYore",
                }
            },
            ['ermywurm'] = {
                ['text'] =
                {
                    "ermywurm",
                }
            },
            ['ploutre'] = {
                ['text'] =
                {
                    "PLOUTRE",
                }
            },
            ['guac'] = {
                ['text'] =
                {
                    "Guacamole Sean",
                }
            },
            ['ribbown'] = {
                ['text'] =
                {
                    "RIBBOWN!",
                }
            },
            ['sonata'] = {
                ['text'] =
                {
                    "Sonata",
                }
            },
            ['mcres'] = {
                ['text'] =
                {
                    "Maid Crescendo"
                }
            },
            ['stanza'] = {
                ['text'] = 
                {
                    "Stanza Rorae"
                }
            },
            ['objitude'] = {
                ['text'] =
                {
                    "Objitude"
                }
            },
            ['murdock'] = {
                ['text'] =
                {
                    "Murdock"
                }
            },
            ['8z'] = {
                ['text'] =
                {
                    "8Z"
                }
            },
            ['$7bramble1'] = {
                ['text'] = 
                {
                    "b"
                }
            },
            ['$7bramble2'] = {
                ['text'] = 
                {
                    "r"
                }
            },
            ['$7bramble3'] = {
                ['text'] =
                {
                    "a"
                }
            },
            ['$7bramble4'] = {
                ['text'] =
                {
                    "m"
                }
            },
            ['$7bramble5'] = {
                ['text'] =
                {
                    "b"
                }
            },
            ['$7bramble6'] = {
                ['text'] =
                {
                    "l"
                }
            },
            ['$7bramble7'] = {
                ['text'] =
                {
                    "e"
                }
            },          
            ['birb'] = {
                ['text'] =
                {
                    "Fleur"
                }
            },
            ['epicelle'] = {
                ['text'] = 
            {
                "Epicelle"
            }
            },
            ['fieldofgrass'] = {
                ['text'] =
                {
                    "FieldOfGrass"
                }
            },
            ['$3suvi1'] = {
                ['text'] =
                {
                    "suvi"
                }
            },
            ['$3suvi2'] = {
                ['text'] =
                {
                    "++"
                }
            },
            ['$3suvi3'] = {
                ['text'] = 
                {
                    ";"
                }
            },
            ['yuki'] = {
                ['text'] = 
                {
                    "Yuki (Angle)"
                }
            },
            ['grimp'] = {
                ['text'] =
                {
                    "Grimp the Melted Chimp"
                }
            },
            ['feesh'] = {
                ['text'] =
                {
                    "Feeeshies"
                }
            },
            ['$2nonexistante1'] = {
                ['text'] =
                {
                    "nonexist"
                }
            },
            ['$2nonexistante2'] = {
                ['text'] =
                {
                    "ante"
                }
            },
            ['saltyava'] = {
                ['text'] =
                {
                    "saltyava"
                }
            },
            ['$3yeetpro1'] = {
                ['text'] = 
                {
                    "Yeet"
                }
            },
            ['$3yeetpro2'] = {
                ['text'] =
                {
                    "Pro"
                }
            },
            ['$3yeetpro3'] = {
                ['text'] =
                {
                    "420"
                }
            },
            ['neatneet'] = {
                ['text'] =
                {
                    "NeatNeet"
                }
            },
        },
        Joker = {
            j_four_fingers={
                name="But That's Just A Theory",
                text={
                    "All {C:attention}Flushes{} and",
                    "{C:attention}Lesbians{} can be",
                    "made with {C:attention}4{} cards",
                },
            },
            j_runner={
                name="Speedrunner",
                text={
                    "Gains {C:chips}+#2#{} Chips",
                    "if played hand",
                    "contains a {C:attention}Lesbian{}",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
                },
            },
            j_superposition={
                name="ROPE BURN",
                text={
                    "Create a {C:tarot}Tarot{} card if",
                    "poker hand contains an",
                    "{C:attention}Ace{} and a {C:attention}Lesbian{}",
                    "{C:inactive}(Must have room)",
                },
            },
            j_shortcut={
                name="Penny's Hole",
                text={
                    "Allows {C:attention}Lesbians{} to be",
                    "made with gaps of {C:attention}1 rank",
                    "{C:inactive}(ex: {C:attention}10 8 6 5 3{C:inactive})",
                },
            },
        },
        UNCARDABLE_Dialog = {
            --intro
            uncardable_extras_dialog_intro = {
                name = "",
                text = {
                    "Welcome to UNCARDABLE",
                    "We've done a {C:attention}lot{},",
                    "so there's some settings you should choose",
                    "whether you want enabled",
                }
            },
            uncardable_extras_dialog_details = {
                name = "",
                text = {
                    "There's a lot of optional extras!",
                    "These include: {C:red}chipispis mode{},",
                    "{C:blue}Custom suits{}, some renamed hands,", 
                    "as well as the ability to change the UI palettes",
                    "based on UNBEATABLE's arcade mode colours!",
                    "(This is also all changeable in the ingame mod",
                    "config later)",
                }
            }
        },
        Other = {
            headsup = {
                text = {
                    "This suit is recommended",
                    "for use with config option Change Suits",
                },
            },
        },
    }
}
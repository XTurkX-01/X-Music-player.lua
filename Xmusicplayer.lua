--[[ X Music Player | by XTurkX+Rip Sekmeler: Songs / Lists / Troll / Queue(+History+Top) / IDs / Broken / Chat / Settings / Help | 15 dil ŞARKI EKLEME: SONGS tablosuna {"Ad", ID} ekle ya da Settings > Add songs kutusuna "Ad|ID" (her satıra bir tane) yapıştır. DİLE GÖRE ŞARKI: LANG_SONGS.<dil> tablosuna ekle; menü o dilde ise bu şarkılar listenin başında çıkar. GÖRSELLER: BG_IMAGE / LOGO_IMAGE / INTRO_IMAGE -> Roblox görsel ID'si ya da https linki SOHBET: xmp-chat-worker.js dosyasını Cloudflare'e kur, adresini RELAY_URL'ye, anahtarı RELAY_KEY'e yaz. ]]

local CONFIG = {
	RELAY_URL = "",      -- ortak sohbet sunucun (boşsa sohbet yalnızca yerel)
	RELAY_KEY = "",      -- sunucudaki CLIENT_KEY ile aynı
	CHAT_MAX = 200,
	FILTER_WORDS = {},   -- istemci tarafı ek filtre, örn. {"kelime1"}
	SONG_LIST_URL = "",  -- "Ad|ID" satırlarından oluşan raw metin linki
	BG_IMAGE = "",
	LOGO_IMAGE = "",
	INTRO_IMAGE = "",
}

local SONGS = {
	-- Upbeat
	{"Que Pro", 7829991983}, {"Paradise Falls", 1837879082}, {"When U Coming Back", 1837871067},
	{"Robotic Dance C", 1847853099}, {"Night Vision", 1837849285}, {"Solar Flares", 1836842889},
	{"Fight Together", 1843324336}, {"Stepping Up", 1837324424}, {"Elevator Music", 9119119619},
	{"Hijacked", 1842559618}, {"Happy Song", 1843404009}, {"Town Talk", 1845756489},
	{"Estadio Carnaval", 1838601237}, {"Lazy Sunday", 1842241530}, {"All Dropping 8-Bit Bits", 9048375035},
	{"Full Force", 1842801942}, {"Arcade Weekend", 1842976958}, {"Music", 1838673350},
	{"Crystal Clear", 1837848642}, {"See You in Hell", 1837853076}, {"Ready", 9041932892},
	{"Roselita", 1838857104}, {"Life in an Elevator", 1841647093}, {"I'm Gonna Get Up Remix", 1847606521},
	{"Swing It", 1843313385}, {"Met Her On The Internet", 6708444383}, {"Get Busy Yeat", 9042248317},
	{"Spider-Man Mix", 301091740}, {"Broadway", 6897686359}, {"Rare Gem", 6788646778},
	{"Bodypartz", 6673004638}, {"Sorry About That", 7405233417}, {"Love it", 1836833641},
	{"Magnolia", 8421015384}, {"New World", 5410082346}, {"Shooting Star", 1840044242},
	{"Miss the Rage", 9124780123}, {"Heartbreaker", 735148371}, {"Collider", 1841905171},
	{"Skitzo", 2934774168}, {"Relax", 6872126938},
	-- Yavaş / sakin
	{"Moonlight Sonata", 445023353}, {"Sad Violin", 135308045}, {"Claire De Lune", 1838457617},
	{"Lo-Fi Chill A", 9043887091}, {"Sunset Chill", 9046862941}, {"Chillin at Home", 9042666762},
	{"Smooth Jazz", 1845341094}, {"Horrible Keys", 1837861894}, {"Vibing", 9048045656},
	{"Solitare", 1846457890}, {"Sad End (Solo Piano)", 1838635121},
	-- Popüler
	{"Metallica - Fade To Black", 4547337906}, {"S & M", 130767818}, {"SOS", 6901063458},
	{"PLAY - Tokyo Machine", 5410085763}, {"Stadium Rave", 1846368080}, {"Crab Rave", 5410086218},
	{"Better Call Saul Theme", 9106904975}, {"Paint it, Black", 6828176320}, {"D4DJ Remix", 8260658079},
	{"Gangsta's Paradise", 6070263388}, {"GONE, GONE / THANK YOU", 8120866611}, {"Gucci Gang", 2547598538},
	{"Stay", 9062549544}, {"God's Plan", 1665926924}, {"Feels", 8879155640}, {"You Feel", 7028570258},
	{"Say so", 1840036018}, {"Lemme You", 6831109213}, {"Flying to Space", 1835662728}, {"Project Junt", 6819593773},
	-- Phonk / karışık
	{"Short Phonk", 8887499160}, {"Juice World", 6845637094}, {"Flashing Lights", 1837397373},
	{"23 Sped Up", 9013453392}, {"On That Time", 8002015002}, {"No Sleep", 7029011778},
	{"Vex", 7023635858}, {"Home Town Easy", 9047104571}, {"Dangerous", 9043918359},
	{"Beach Party", 1846628211}, {"Blood Ness", 6783714255}, {"My Love", 6959548175},
	{"Funk 60", 1841683877}, {"Fever Dreams", 16662837213}, {"Princess Diana", 7535734012},
	-- Atmosfer / eğlence
	{"Dreamstate", 5410083912}, {"Light Dreamer", 9047107124}, {"Rain on Leaves", 9112854440},
	{"Raining Tacos", 142376088}, {"Skibidi Fanum Tax", 16190757458}, {"Cucaracha", 1837258874},
	{"Bass Boosted", 1087356234}, {"Squid Game Red Light Green Light", 7535587224},
	{"Phantom of the Opera", 1843463175}, {"Horror", 9039981149}, {"Horror Pantomime", 1836272467},
	{"Horror 2", 1843660600}, {"Backrooms Monster Chase", 9059284808},
	-- +150 yeni
	{"HR - EEYUH!", 16190782181}, {"Celestial Calm", 84386740040301}, {"Dion Timmer - Shiawase", 5409360995},
	{"The Last Superhero", 1841718511}, {"Sneeky 30", 1846531998}, {"Racing Through Time", 140250810677459},
	{"Poolside", 9046863253}, {"Sunrise Workout", 1837324500}, {"Until Sunrise", 1836798379},
	{"Chopin - Nocturne in E-Flat Major", 9045765634}, {"No Smoking", 9047105533}, {"Diamonds", 1846575559},
	{"Invincible Champion", 1839612139}, {"Like The Moonlight (Funky House Mix)", 111560286322896}, {"Mesmerizer (Clown Remix)", 71934965392436},
	{"Bach - Toccata & Fugue in D Minor", 564238335}, {"24kGoldn - Mood", 5519565135}, {"AC/DC - Highway to Hell", 4728058875},
	{"A-ha - Take On Me", 4606705490}, {"Ariana Grande - 34+35", 588219957}, {"Ariana Grande - God Is a Woman", 2071829884},
	{"Anime Girl - Studying Alone Lo-Fi", 74137426221090}, {"Amaarae - SAD GIRLZ LUV MONEY", 8026236684}, {"Spooky, Scary Skeletons (Andrew Gold)", 138081566},
	{"APM - Seek & Destroy", 1845149698}, {"Ashnikko - Daisy", 5321298199}, {"Ava Max - My Head & My Heart", 6032653117},
	{"Beastie Boys - Intergalactic", 131603357}, {"Belly Dancer x Temperature", 8055519816}, {"Beethoven - Fur Elise", 450051032},
	{"Billie Eilish - NDA", 7079888477}, {"Billie Eilish - Everything I Wanted", 4380429016}, {"Black Eyed Peas - Let's Get It Started", 138134680},
	{"Boney M - Rasputin", 5512350519}, {"Britney Spears - Till the World Ends", 6973084731}, {"BTS - Butter", 6844912719},
	{"BTS - Dynamite", 6257627378}, {"Clean Bandit - Solo", 2106186490}, {"Charli XCX - Boom Clap", 189739789},
	{"Childish Gambino - This Is America", 2062482384}, {"Darude - Sandstorm", 166562385}, {"DJ Khaled - I'm the One", 97188886257764},
	{"Doja Cat - Like That (Instrumental)", 4656290260}, {"Doom Eternal - Slayer Gates", 4812865231}, {"Droideka - Get Hyper", 138855854},
	{"Dua Lipa - Levitating", 6606223785}, {"Drake - Hotline Bling", 306352667}, {"Ed Sheeran - Bad Habits", 7202579511},
	{"Eminem - Without Me (Instrumental)", 6689996382}, {"Fetty Wap - Trap Queen", 210783060}, {"Frozen - Let It Go", 189105508},
	{"Foster the People - Pumped Up Kicks", 2694148776}, {"Glass Animals - Heat Waves", 6432181830}, {"Green Day - Basket Case", 3449839683},
	{"Gorillaz - Clint Eastwood", 497213766}, {"GTA San Andreas Theme", 4571975095}, {"Hallelujah", 1846627271},
	{"Imagine Dragons - Believer", 2389193148}, {"Jason Derulo - Savage Love", 5458852845}, {"Jason Derulo - Trumpets", 146237847},
	{"Jason Derulo - Whatcha Say", 168208965}, {"JoJo - Awaken", 1342075752}, {"Juice WRLD - Lucid Dreams", 8036100972},
	{"Justin Bieber - Yummy", 4591688095}, {"Kanye West - Stronger", 136209425}, {"Kelis - Milkshake", 321199908},
	{"Kesha - Die Young", 75700757370379}, {"Kodak Black - For The Fame", 6781652588}, {"LISA - Money", 7551431783},
	{"Lo-Fi Dreams - Hip Hop", 9047050075}, {"Lukas Graham - 7 Years (Piano Cover)", 433363239}, {"Luis Fonsi - Despacito", 673605737},
	{"Lady Gaga - Applause", 130964099}, {"Linkin Park - In The End", 5466923389}, {"Lil Nas X - Industry Baby", 7253841629},
	{"Lil Nas X - Panini", 3345557951}, {"Masked Wolf - Astronaut In The Ocean", 6422642623}, {"Michael Jackson - Beat It", 82789416532034},
	{"Michael Jackson - Bad", 4577835343}, {"Michael Jackson - Smooth Criminal", 4883181281}, {"Megan Thee Stallion - Body", 5984932122},
	{"Maroon 5 - Moves Like Jagger", 291895335}, {"Maroon 5 - Payphone", 131396974}, {"Nine Inch Nails - Hurt", 1835383046},
	{"Nintendo - Mii Channel Music", 143666548}, {"Olivia Rodrigo - Brutal", 6937354391}, {"Pinkfong - Baby Shark", 1272130833},
	{"Playboi Carti - They Tryna Be Cray", 6917155909}, {"Queen - Bohemian Rhapsody", 4587240503}, {"Sigur Ros - Sigur 1", 1845015205},
	{"Spooky Scary Skeletons", 515669032}, {"Slipknot - Duality", 4849198097}, {"Soft Jazz", 926493242},
	{"System of a Down - Chop Suey", 4556134799}, {"The Anxiety - Meet Me At Our Spot", 7308941449}, {"Notorious B.I.G. - Big Poppa", 6209631384},
	{"The Wailers - I Shot the Sheriff", 150269919}, {"Wii Sports - Boxing (Results)", 5899797296}, {"Wiz Khalifa - Black And Yellow", 139235100},
	{"YNW Melly - No Heart", 2803924708}, {"Zara Larsson - Never Forget You", 421205210}, {"A Beautiful Dream", 88930281832001},
	{"Classic Easter", 1836009208}, {"Morning Mood (Peer Gynt Suite)", 1846088038}, {"Running - Tom Hillock", 1843436418},
	{"Studio Killers - Jenny", 170103636}, {"Deja Vu - Dylan R Berry", 1837021402}, {"May We All", 628874064},
	{"Wooden Bear", 1844397736}, {"Tokyo Drift - Fumitake Igarashi", 1837015626}, {"I'm Tickled Pink", 1837485466},
	{"Meek Mill - Ooh Kill Em", 139222895}, {"Flash Bang - Fukkit", 433473612}, {"A Christmas Fantasy", 1841343148},
	{"Bob Seger - Mainstreet", 477304028}, {"Everything - Christopher Michael Walters", 1837014514}, {"Traumerei (Kinderszenen)", 1842155223},
	{"Mongolian Throat Singing No. 12", 1845938478}, {"Jon Secada - Angel", 1841636346}, {"Super Junior - Sorry Sorry", 148848475},
	{"You Must Be an Angel", 1840414827}, {"Bingo Players - The Generation", 147370160}, {"Big Not Blues", 1840821490},
	{"Insane Patients", 1835337424}, {"Ghostly Night", 1841592252}, {"Darkside - Francois Rousselot", 1843379539},
	{"You Ain't Hot Enough", 1837006787}, {"All I Want (Shortened)", 1835719190}, {"Young Forever", 1836795190},
	{"DJ Antoine - Megamix", 1842658587}, {"Te Quiero", 1837251940}, {"Hold Me Forever", 1845491707},
	{"Ramin Djawadi - Goodbye Brother", 1844280917}, {"David Guetta - She Wolf", 1838880936}, {"Funky Fanfare", 1840511219},
	{"Sun Fashion 59", 1844567755}, {"Deck the Halls", 9041736237}, {"Funky Beats", 1842627030},
	{"Jingle Bells", 1846560057}, {"Vacation Nightcore", 7533239868}, {"AC/DC - Thunderstruck", 146961487},
	{"BTS - Fake Love", 1894066752}, {"Chumbawamba - Tubthumping", 6210414499}, {"Cantina Band", 131077111},
	{"Living Colour - Cult of Personality", 4831009971}, {"Nirvana - Smells Like Teen Spirit", 3495593580}, {"Panic! At The Disco - Hallelujah", 241864564},
	{"The Golden Hour", 1837994704}, {"What's Up Danger (Spider-Verse)", 3106151105}, {"Taylor Swift - You Belong With Me", 6159978466},
	-- +yeni (3. grup)
	{"Wolf Alice - Fluffy", 1306647669}, {"FNaF 2 - Survive The Night", 189825748}, {"Pokemon Battle Theme", 1841743899},
	{"Rick Astley - Never Gonna Give You Up", 507443984}, {"Major Lazer - Lean On", 606299326}, {"Lorde - Royals", 412314152},
	{"Post Malone - Sunflower", 2698664996}, {"Coldplay - Viva La Vida", 170173180}, {"PSY - Gangnam Style", 1293544985},
	{"Imagine Dragons - Natural", 2173344520}, {"DJ Titon - Windows XP", 1626996526}, {"We Wish You a Merry Christmas", 1846820957},
	{"Golden Swagger", 1836797744}, {"Money, Money, Money", 1000123073}, {"Take My Hand", 85251951218824},
	{"Merry Christmas Morning", 122821834292728}, {"Sweet Rain Falling on the Cracked Soil", 118552131187547}, {"King Virtue - Cookies and Milk", 121795272994686},
	{"Dozvanky - Feel the Energy", 74161560537127}, {"Mateus Vago - Friends", 138723959731943}, {"Frank J Vieira - Green Blooded", 103119245215152},
	{"We Ain't Backin' Down (Yeah Eh Mix)", 130652059710888}, {"Haunted Neon Nights", 110288319128401}, {"Chains of Gold", 123508101940006},
	{"A Fistful of Notes", 106407754720181}, {"Lost in Your Love", 72268430058440}, {"Juego de Ser", 119039912405928},
	{"Low Throat Singing No. 1", 1845939536}, {"Balatro - Soul", 130531730741109}, {"Balatro - Judgement", 117060794571328},
	{"Balatro - Mime", 102130395295258}, {"Balatro - Cryptid", 116621607202759}, {"Udi Harpaz - Beautiful Freedom", 1836763977},
	{"You Stand Alone", 1837065029}, {"Katsumi Sato - Do Not Cry", 1842498980}, {"Serohi - Urusai", 118171255805450},
	{"Wind~~", 140590334416933}, {"Ghost Child (C)", 1840493222}, {"Kosinus - Funny Days", 1839029408},
	{"The Football Freestyler (Latin Soccer Tricks)", 136774397148813}, {"Rainy Rhythms", 113414265135012}, {"River Flow", 128231392736200},
	{"Serenity", 87662501467071}, {"Sound of Love", 74905509401816}, {"Under Score", 9039445224},
	{"VLC", 7859551815}, {"Way Ol", 1839894963}, {"XX", 2889984197},
	{"BoomCore - Phonk Roblox Meme", 135209837340816},
}

local TROLL = {
	{"67 Meme Song", 127798544476125}, {"Brainrot Skibidi Sigma 67", 133664122932845}, {"Memento Mori", 138649427280723},
	{"OIIA OIIA Cat Meme Song (Metal)", 115565653791292}, {"Bouncy Trap House", 140158652733698}, {"Silly Cat Vibes", 137296865428573},
	{"Funny Dance", 138915681911522}, {"Goofy Song", 128598190743578}, {"Silly Dance Meme XXI", 139413640343848},
	{"Horror Chase", 80586845389169}, {"Roblox MEME Song", 92535058455508}, {"Silly Cat Cartoon Chase I", 85911230012042},
	{"Six Seven (67) - a tribute", 131231990268449}, {"Casual Egypt Meme", 136608886031731}, {"Classic Cartoon Cat Chaos III", 113919865362058},
	{"Rabbit Clock Meme Breakcore", 140574140684022}, {"Silly Cat Cartoon Chase III", 89213608260887}, {"Cat Dance", 133761848795389},
	{"Low Cortisol Meme Song", 109023037669916}, {"Goofy Weird Meme Sound", 117159592662271}, {"Mini Cute Song", 91892376329907},
	{"Animal Dance", 138595535774575}, {"SpongeBob Meme Drum and Bass", 102845297939801}, {"MEME FUNK", 97584364727344},
	{"Silly Cat Cartoon Chase II", 99069453032400}, {"Creepy Wind", 120464890850591}, {"The 6 7 Meme Song", 87815397028818},
	{"Funny Chase", 118070543189702}, {"Memendam Rasa", 115933072822345}, {"Goofy Brainrot", 79716516393165},
	{"Meme Song (Nexora)", 127284630320800}, {"Epic Fail Sound", 126948609358465}, {"DOG WIF HAT (Meme Song)", 138076685941279},
	{"6 7 Song (Meme Song)", 113979692157748}, {"My Dog Is a Better Human Than You", 94713225472780}, {"AI Took My Job", 107614929752407},
	{"Spin Spin", 77426022273046}, {"Dum dum dum throatsong", 115270771424318}, {"6 7 Song (Meme)", 77338759535311},
	{"Banana Ball At The ESPYS", 74113982741963}, {"6 7 Song (Meme Song) 2", 71276272231328}, {"Kangaroo-Dragon and Sniffing Snout Muzzle", 77489096157523},
	{"I Am Leaving America", 84465316694427}, {"I'll Fix My Life Tomorrow", 114269147648548}, {"Bro Let's Go To Gym", 127913680396419},
	{"Run The Line", 112573716084226}, {"Look At My Cat", 79449768819689}, {"Capybara and Adinko's Brainrot", 102971585919648},
	{"Doomscrolling", 73049594510312}, {"I Look So Nice", 133531686506962}, {"Eat Sleep Do Nothing Repeat", 80195895176623},
	{"Raccoon I Need You In My Life", 73373509773698}, {"I Buy Things I Don't Need", 130926198453142}, {"Oh no no no Beatboxing", 90280610107195},
	{"Wallah Wallah (Meme Song)", 129551730150391}, {"Every time I drop a Hit!", 95547220712430}, {"Innocent Soft Funny", 140517328454242},
	{"Cheerful Jolly Funny", 136954056039597}, {"Super Funny Goofy", 139091984477785}, {"Happy Funny Goofy Silly Cat", 128349135892088},
	{"Funny Puppy", 139410493395489}, {"Funny Goofy Clumsy Pet Fails", 137551458756083}, {"Surprise Funny Wow", 135857884360794},
	{"Puppy at the Park (Ragtime Piano)", 133242793708937}, {"Mischievous Funny Sneaky Prank", 137163917079966}, {"Cute Song", 119504467986585},
	{"Flight of the Bumblebee (Fast Xylophone)", 116304492884496}, {"Dumb Funny", 78197708149580}, {"Sneaky Little Mouse (Funny Bassoon)", 124070251933909},
	{"Happy Kids", 129430937148103}, {"Throwing poop with Grandpa!", 120791046351802}, {"SILLY CAT DANCE", 123233686161218},
	{"Funny Bouncy Upbeat Sunny", 105930077937035}, {"Alexa", 97182842832160}, {"Cream Means Half and Half, XO", 125077287752472},
	{"If You're Hitting Costco This Week", 78962708016071}, {"Rose Gold Regrets", 79906566197558}, {"Moye Moye (meme)", 18315746510},
	{"Old Town Road OOFED", 18315940082}, {"You've Been Rick Rolled", 7363412529}, {"Banana Song (I'm A Banana)", 169360242},
	{"Michael Jackson Hee Hee", 3048623108}, {"OOF", 3060494212}, {"Fart", 3068648094},
	{"THIS IS SPARTA", 130781067}, {"Godzilla Roar", 130783046}, {"LEEDLE LEEDLE LEEDLE LEE", 130842019},
	{"Bonk!", 130944130}, {"I'm Batman", 130769318}, {"Rush B", 474303247},
	{"Mine Turtle", 138112414}, {"FBI Open Up", 2276169441}, {"Minions - Bee Doo Bee Doo", 130844390},
	{"Everybody Do The Flop", 130778839}, {"I'm in My Mom's Car", 170041353}, {"The Kitty Cat Dance", 224845627},
	{"Ain't Nobody Got Time For Dat", 130776739}, {"We Are Number One", 606853854}, {"Undertale - Stronger Than You", 693163614},
	{"Wii Music (Loud)", 3155039059}, {"Windows XP Boot Meme", 5371528720}, {"Baka Meme", 1136862424},
	{"Cringey Recorder Song", 454451340}, {"Kid Rages In Minecraft", 2618158728}, {"JoeyDaPlayer - You Have No Life", 1282209285},
	{"I've Fallen, and I Can't Get Up", 130768088}, {"We Got to Have Money", 130763583}, {"Loud Ooooh", 4551648646},
	{"Run. Now. What. How.", 5978550333}, {"Can You Hear Me", 4769589095}, {"Pew", 2578125671},
	{"Gunshot", 130770091}, {"Scary Ambience", 2893921424}, {"LOUD AUDIO", 366983090},
	{"Roger That (Counter-Strike)", 135308704}, {"Pokerap", 152381839}, {"That's My Purse", 130760834},
	{"Nightmare Music", 6991661856},
}

local LANG_SONGS = {
	es = {
		{"JEFE DE LA PISTA", 137163000412890}, {"PERREO DEL 808", 136403924230666}, {"PERREO", 94223952669791},
		{"Reggaeton Gym Flow", 140383003026220}, {"DURA DURA", 82128742452472}, {"Metele Sazon Reggaeton Party Break", 102401025257246},
		{"RITMO CRIMINAL", 118459083995905}, {"MIDNIGHT CALLE HEAT", 116831032220218}, {"Sin Señal", 135187246777277},
		{"SCOOT SCOOT PA' ABAJO", 85661753568601}, {"Mujer Dance Latin music", 136495094857495}, {"BAILA EN EL SOL", 113111119641714},
		{"Libre Otra Vez", 124918643698170}, {"DURA EN LA PISTA", 91808568312604}, {"Reggaeton y Gasolina", 120970561283847},
		{"DANDOLE (Beat de Reggaeton 2026)", 133109240245022}, {"Salsa en la Calle", 1837304783}, {"Sigue Aquí", 94918131338755},
		{"Baila Conmigo 2", 101811503645955}, {"Reggaeton Mil Espejos", 118308000489225}, {"Ven Pa' Ca Latin Dance", 139324832716208},
		{"NO BAJES TODAVÍA", 131980094758961}, {"Miami Beach (Boat Party) Reggaeton Playero", 98588492510812}, {"Gangsters (Beat Reggaeton Perreo)", 117323587238460},
		{"Amapiano Fiesta", 95931535412681}, {"Calle y Disciplina", 97920733662157}, {"Balkan vibe (Reggaeton)", 89470613825692},
		{"La Mas Linda B", 1846933134}, {"Type beat reggaeton", 87468018692070}, {"Puerto Rico Gang", 79388211812829},
		{"Lo Que Quedó", 94137465307426}, {"Feliz Cumpleaños Reggaeton Mix", 102909860016912}, {"Natti Nat - Yailin La Perversa", 132891021043921},
		{"NOCHE EN LA ORILLA", 90575901981723}, {"Tu Bad Daddy", 83329193367527}, {"La Isla Pura", 87336280245864},
		{"Fiesta Reggaeton", 83405384130251}, {"NO TENGO LAMBO", 87276983640772}, {"Midnight Motion", 77779024880030},
		{"Diabla (Beat Reggaeton)", 122367274225650}, {"LA ADELITA (rancheras)", 138682452331103}, {"El Corrido De Los Perez", 106825867703341},
		{"Peso Pluma (Corridos)", 72538646855770}, {"El Chapo Guzman (El Corrido)", 123440776087799}, {"El Peso del Pasado", 109441698743249},
		{"50 Por Los Radios", 114876298302622}, {"El Hijo del Camino", 122987893408063}, {"TU SANCHO - Corrido del Barrio", 80590448744734},
		{"Guerra invicible", 139869185509818}, {"Las mañanitas", 100443029420389}, {"Corrido del Hijo Pródigo", 131143272724216},
		{"Cuando Dios Dice Espera", 110649835841696}, {"Desde Abajo y Sin Miedo", 138684633911210}, {"Corrido Del 18", 87709332877745},
		{"LA LLORONA (rancheras)", 77769180441137}, {"SALMO 5 (Corrido Tumbado)", 139420302652345}, {"Canto de Tu Grandeza", 105375156108565},
		{"Nadie Creía En Mí", 108797659765707}, {"MANADA DE UNO", 127053107000790}, {"Doble vida", 107557865132607},
		{"Trailero de Adeveras", 135926163391684}, {"EL F150 Y EL PLOMO", 71677306230556}, {"Clave 7 En La Radio", 98814380849044},
		{"A Mí No Me Da Miedo", 73497890080763}, {"Mamá Sigue Rezando", 131600598889430}, {"Poder de la Letra", 113656297812125},
		{"El Precio del Éxito", 90533701494048}, {"LA PARRANDA ETERNA", 140074979717505}, {"Quince primaveras (Corrido tumbado)", 118233040883936},
		{"EL PANTERA", 71817922118160}, {"Baraja del Cielo", 103976458072644}, {"El Pastor del Valle", 98095923315393},
		{"Hablan Mucho Pero No Hacen Nada", 82314312527814}, {"El Hombre Del Espejo", 79083424763607}, {"Corrido de Ruben Enrique", 126827418040510},
		{"Ayer Dios Me Hablo", 133317184434179}, {"La Última Vez Que Te Esperé", 91916505353366}, {"De la Muerte a la Vida", 133083285976594},
		{"El Corrido del Último Consejo", 79217926306750}, {"Mujer de Acero", 71213062709515}, {"MEXICO DE MIS AMORES", 138793757595556},
		{"CUMBIA DE LOS CORAZONES ROTOS", 140621779714208}, {"Tu Falta de Querer (Cumbia)", 138025604880384}, {"Cumbia DJ Mix", 70489315110582},
		{"CUMBIA CON ARPA", 140436375113544}, {"Aura Funk Industrial", 100081126710179}, {"La Cumbia De Mexico", 94498805031789},
		{"Argentina: La Banda De Aliento (Cumbia)", 97338903523755}, {"Esta Fiesta Es Pura Emoción", 139622015215773}, {"Cumbia Tribal A", 9048582508},
		{"La Cumbia Del Gabacho", 74637926978666}, {"La Cumbia Del Tralalero Tralala", 140711123679343}, {"LAS FLORES", 133914514568153},
		{"Funk Track", 116025833758123}, {"La Cumbia Del Angel", 135172848750764}, {"Table by the Rhythm", 105891851427649},
		{"Farmeando Cumbia Aura RKT", 134554973374134}, {"NEEDOH WEIRDO CUMBIA", 92560181099780}, {"Cumbia Marbella", 136026186620236},
		{"Engañador", 127472506126059}, {"Madre", 1838605475}, {"Amor", 1837255832},
	},
	tr = {
		{"İstiklal Marşı", 160683797}, {"İzmir Marşı", 144229227}, {"Mozart - Türk Marşı", 343183788},
		{"Tarkan - Öp", 168573650}, {"Tarkan - Şıkıdım", 144373593}, {"Sezen Aksu - Gülümse", 142590488},
		{"Sertab Erener - Sakin Ol", 145782993}, {"Kenan Doğulu - Aşkım Aşkım", 142584683}, {"Barış Manço - Gülpembe", 142586454},
		{"Ajda Pekkan - Yaz Yaz Yaz", 142583536}, {"Teoman - Paramparça", 145826957}, {"Duman - Halimiz Duman", 183529252},
		{"Yüksek Sadakat - Belki Üstümüzden Bir Kuş Geçer", 183602605}, {"Hadise - Düm Tek Tek", 145812327}, {"Hadise - Mesajımı Almıştır O", 3040687531},
		{"Aleyna Tilki - O Sen Olsan Bari", 957448124}, {"Aleyna Tilki - Cevapsız Çınlama", 631430785}, {"İrem Derici - Dantel", 427068781},
		{"Ersay Üner - İki Aşık", 1246461918}, {"Sefo - Bilmem Mi", 1844945721}, {"Ezhel - Felaket", 2496593989},
		{"Ceza - Suspus", 2000042135}, {"Ben Fero - Son Hal", 4405639368}, {"Reynmen - Derdim Olsun", 2811762247},
		{"Reynmen - Leila", 4679972805}, {"Reynmen - Ela", 3849030854}, {"Reynmen - Hevesim Yok", 4779404065},
		{"Enes Batur - Son Diss", 1080860874}, {"Ankara'nın Bağları", 874899465}, {"Vay Delikanlı Gönlüm Vay", 1219364570},
		{"Ölürüm Türkiyem", 2444725570}, {"Tarkan - Yolla", 1007285969}, {"Deep Turkish Web", 2737239100},
		{"Fight Kulüp (Killa Hakan, Ceza, Ezhel, Ben Fero)", 3968083118}, {"Ezhel - Felaket (alternatif)", 2629288137}, {"Ezhel - Kazıdık Tırnaklarla", 2003844349},
		{"Contra - Kibir", 1787119527},
	},
	pt = {
		{"Tudo (Brazilian Funk)", 124928367733395}, {"Sprunki Funk", 128348731605934}, {"Brazilian Funk", 128275554636610},
		{"Funk Azulejo (Brazilian Phonk)", 81457346687617}, {"Noite do Capim (Brazilian Phonk)", 96688874266744}, {"Brazilian Phonk Fiesta", 129276852097746},
		{"Montagem Panama (Bass Boosted)", 110817176848617}, {"Toma Funk Phonk", 129098116998483}, {"MONTAGEM BÊNÇÃO slowed", 140245756477343},
		{"BATE FORTE", 140521045204459}, {"AURA = ∞ (Brazilian Phonk/Funk)", 95131770144654}, {"2 PHUT HON (Brazilian Phonk/Funk)", 74793860481732},
		{"EMOTIONAL PHONK BRAZIL", 79029575185337}, {"Brainrot carnival song (brazilian phonk)", 71551309767068}, {"Aura Saiyan Drop (Brazilian Phonk)", 124170748342120},
		{"Aggressive Brazilian Phonk", 102892380593258}, {"Brazilian Phonk", 108621585736031}, {"Spain vs Argentina (Brazilian Phonk)", 139769280318833},
		{"Happy Birthday (Brazilian Phonk)", 94935794334796}, {"BOMBOMBINI GUSINI FUNK", 137909689525185}, {"BRAINROT DISCO FUNK", 114525275626826},
		{"BRAINROT FUNK", 76662809515638},
	},
	ja = {
		{"Attack on Titan - Opening 1", 4973416812}, {"Attack on Titan - Ending 1", 6851361713}, {"Dragon Soul", 1836077988},
		{"Alumina (Death Note)", 5907431696},
	},
	fr = {
		{"C'est nous dans le top (Brainrot)", 70803854103780}, {"MATADORA FRENCH", 130005379275040},
	},
}
local LANG_FIRST = {
	ko = {["6844912719"] = true, ["6257627378"] = true, ["1894066752"] = true, ["1293544985"] = true, ["7551431783"] = true, ["148848475"] = true},
	ja = {["1342075752"] = true, ["118171255805450"] = true},
}

local I18N = {
	["en"] = {
		t_lists = "Lists", t_broken = "Broken", t_help = "Help",
		l_top = "Top played", b_test_all = "Test all", b_stop = "Stop",
		b_clean = "Clean broken", l_testing = "Testing %d/%d...", n_test_done = "Test finished: %d broken of %d",
		n_cleaned = "%d broken songs removed", l_no_broken = "No broken songs.", n_dupes = "%d skipped (already in the list)",
		o_vizmode = "Visualizer style", o_crossfade = "Crossfade (seconds)", s_newlist = "New list name...",
		b_create = "Create", l_nolists = "No lists yet. Create one above.", b_playall = "Play all",
		b_delete = "Delete", l_addtolist = "Add to list", n_listadded = "Added to %s",
		o_mini = "Mini player", o_keys = "Keyboard shortcuts", b_select = "Select",
		b_queuesel = "Queue selected", l_selected = "%d selected", n_queuedn = "%d songs queued",
		l_status = "Status", s_ok = "Working", s_broken = "Broken",
		s_untested = "Not tested", l_plays = "Plays", l_skips = "Skips",
		b_share = "Share", n_shared = "Copied: Name|ID", b_play = "Play",
		b_testone = "Test ID", l_top_empty = "Play some songs to build your top list.", b_resetstats = "Reset stats",
		c_all = "All", l_theme = "Theme editor", l_accent = "Accent color",
		l_bgcolor = "Background color", l_font = "Font", o_light = "Light mode",
		l_layout = "Layout", h_1 = "Tap a song to play it. ⓘ shows details, ➕ queues it, ★ favorites it.", h_2 = "Select (☑) lets you queue several songs or add them to a list at once.",
		h_3 = "Test all checks every ID. Broken songs get ⚠ and can be cleaned in one tap.", h_4 = "Songs in your menu language are listed first. Change the language in Settings.", h_5 = "Keyboard: Space play/pause, ←/→ previous/next, ↑/↓ volume, M mute. Works while the menu is open.",
		h_6 = "Close the menu with ✕ to get the spinning X and the mini player. Drag them anywhere.",
		t_songs = "Songs", t_troll = "Troll",
		t_queue = "Queue", t_id = "IDs",
		t_chat = "Chat", t_settings = "Settings",
		s_song = "Search songs (name or ID)...", s_troll = "Search troll sounds (name or ID)...",
		s_id = "Search name or ID...", s_chat = "Type a message...",
		b_more = "Show more (%d+)", b_copy = "Copy",
		b_add = "Add", b_url = "Load from URL",
		b_kill = "Close script", b_send = "Send",
		b_clear = "Clear", b_reset = "Reset",
		l_pick = "Pick a song", l_nothing = "Nothing is playing",
		l_queue_empty = "Queue is empty. Tap ➕ on a song.", l_hist_empty = "No listening history yet.",
		l_list_empty = "The list is empty. Add songs in Settings.", l_queue = "Up next",
		l_history = "History (last 50)", l_lang = "Language",
		l_volume = "Music volume", l_size = "Menu size",
		l_opacity = "Menu opacity", l_color = "Menu color",
		l_hue = "Custom color", l_device = "Device",
		l_addsongs = "Add songs (one per line: Name|ID)", l_eq = "Equalizer",
		l_bass = "Bass", l_mid = "Mid",
		l_treble = "Treble", l_flat = "Flat",
		l_bassboost = "Bass boost", l_vocal = "Vocal",
		l_trebleboost = "Treble boost", l_options = "Options",
		o_anim = "Animations", o_thumbs = "Thumbnails",
		o_toasts = "Notifications", o_click = "Click sounds",
		o_hidebad = "Hide broken songs", o_visual = "Visualizer",
		n_copied = "ID copied: %s", n_nocopy = "Copy not supported: ID selected, press Ctrl+C",
		n_added = "%d songs added (total %d)", n_nourl = "No list URL is set",
		n_urlfail = "Could not open the URL", n_urlok = "%d songs loaded",
		n_queued = "Queued: %s", e_fail = "Can't play: %s",
		e_reason = "The audio may be deleted, private or removed for copyright. Skipping.", e_allfail = "Too many songs failed in a row. Playback stopped.",
		n_histclr = "History cleared", n_queueclr = "Queue cleared",
		c_nochat = "Chat server not connected (set RELAY_URL).", c_connected = "Connected to chat.",
		c_slow = "Slow down, wait a moment.", c_blocked = "Message blocked by the filter.",
		c_toolong = "Message too long (max %d).", c_lost = "Chat connection lost. Retrying...",
		n_nosave = "Your executor can't save settings.", d_pc = "PC",
		d_mobile = "Mobile", n_usermuted = "User muted",
		n_reported = "Report sent",
	},
	["pt"] = {
		t_lists = "Listas", t_broken = "Com erro", t_help = "Ajuda",
		l_top = "Mais tocadas", b_test_all = "Testar tudo", b_stop = "Parar",
		b_clean = "Limpar com erro", l_testing = "Testando %d/%d...", n_test_done = "Teste concluído: %d com erro de %d",
		n_cleaned = "%d músicas com erro removidas", l_no_broken = "Nenhuma música com erro.", n_dupes = "%d ignoradas (já estão na lista)",
		o_vizmode = "Estilo do visualizador", o_crossfade = "Transição suave (segundos)", s_newlist = "Nome da nova lista...",
		b_create = "Criar", l_nolists = "Nenhuma lista ainda. Crie uma acima.", b_playall = "Tocar tudo",
		b_delete = "Excluir", l_addtolist = "Adicionar à lista", n_listadded = "Adicionada a %s",
		o_mini = "Mini player", o_keys = "Atalhos de teclado", b_select = "Selecionar",
		b_queuesel = "Enfileirar selecionadas", l_selected = "%d selecionadas", n_queuedn = "%d músicas na fila",
		l_status = "Estado", s_ok = "Funcionando", s_broken = "Com erro",
		s_untested = "Não testada", l_plays = "Reproduções", l_skips = "Puladas",
		b_share = "Compartilhar", n_shared = "Copiado: Nome|ID", b_play = "Tocar",
		b_testone = "Testar ID", l_top_empty = "Toque algumas músicas para montar seu top.", b_resetstats = "Zerar estatísticas",
		c_all = "Todas", l_theme = "Editor de tema", l_accent = "Cor de destaque",
		l_bgcolor = "Cor de fundo", l_font = "Fonte", o_light = "Modo claro",
		l_layout = "Layout", h_1 = "Toque numa música para tocar. ⓘ mostra detalhes, ➕ enfileira, ★ favorita.", h_2 = "Selecionar (☑) permite enfileirar várias músicas ou adicioná-las a uma lista de uma vez.",
		h_3 = "Testar tudo verifica cada ID. Músicas com erro recebem ⚠ e podem ser limpas com um toque.", h_4 = "Músicas no idioma do menu aparecem primeiro. Mude o idioma nos Ajustes.", h_5 = "Teclado: Espaço toca/pausa, ←/→ anterior/próxima, ↑/↓ volume, M silencia. Funciona com o menu aberto.",
		h_6 = "Feche o menu com ✕ para ver o X giratório e o mini player. Arraste-os para qualquer lugar.",
		t_songs = "Músicas", t_troll = "Troll",
		t_queue = "Fila", t_id = "IDs",
		t_chat = "Chat", t_settings = "Ajustes",
		s_song = "Buscar músicas (nome ou ID)...", s_troll = "Buscar sons troll (nome ou ID)...",
		s_id = "Buscar nome ou ID...", s_chat = "Digite uma mensagem...",
		b_more = "Mostrar mais (%d+)", b_copy = "Copiar",
		b_add = "Adicionar", b_url = "Carregar de URL",
		b_kill = "Fechar script", b_send = "Enviar",
		b_clear = "Limpar", b_reset = "Redefinir",
		l_pick = "Escolha uma música", l_nothing = "Nada está tocando",
		l_queue_empty = "A fila está vazia. Toque em ➕ numa música.", l_hist_empty = "Ainda não há histórico.",
		l_list_empty = "A lista está vazia. Adicione músicas nos Ajustes.", l_queue = "A seguir",
		l_history = "Histórico (últimas 50)", l_lang = "Idioma",
		l_volume = "Volume da música", l_size = "Tamanho do menu",
		l_opacity = "Opacidade do menu", l_color = "Cor do menu",
		l_hue = "Cor personalizada", l_device = "Dispositivo",
		l_addsongs = "Adicionar músicas (uma por linha: Nome|ID)", l_eq = "Equalizador",
		l_bass = "Graves", l_mid = "Médios",
		l_treble = "Agudos", l_flat = "Neutro",
		l_bassboost = "Reforço de graves", l_vocal = "Vocal",
		l_trebleboost = "Reforço de agudos", l_options = "Opções",
		o_anim = "Animações", o_thumbs = "Miniaturas",
		o_toasts = "Notificações", o_click = "Sons de clique",
		o_hidebad = "Ocultar músicas com erro", o_visual = "Visualizador",
		n_copied = "ID copiado: %s", n_nocopy = "Cópia não suportada: ID selecionado, pressione Ctrl+C",
		n_added = "%d músicas adicionadas (total %d)", n_nourl = "Nenhuma URL de lista definida",
		n_urlfail = "Não foi possível abrir a URL", n_urlok = "%d músicas carregadas",
		n_queued = "Na fila: %s", e_fail = "Não foi possível tocar: %s",
		e_reason = "O áudio pode ter sido apagado, estar privado ou removido por direitos autorais. Pulando.", e_allfail = "Muitas músicas falharam seguidas. Reprodução parada.",
		n_histclr = "Histórico limpo", n_queueclr = "Fila limpa",
		c_nochat = "Servidor de chat não conectado (defina RELAY_URL).", c_connected = "Conectado ao chat.",
		c_slow = "Devagar, espere um momento.", c_blocked = "Mensagem bloqueada pelo filtro.",
		c_toolong = "Mensagem muito longa (máx. %d).", c_lost = "Conexão do chat perdida. Tentando de novo...",
		n_nosave = "Seu executor não consegue salvar ajustes.", d_pc = "PC",
		d_mobile = "Celular", n_usermuted = "Usuário silenciado",
		n_reported = "Denúncia enviada",
	},
	["es"] = {
		t_lists = "Listas", t_broken = "Con error", t_help = "Ayuda",
		l_top = "Más escuchadas", b_test_all = "Probar todo", b_stop = "Detener",
		b_clean = "Limpiar con error", l_testing = "Probando %d/%d...", n_test_done = "Prueba terminada: %d con error de %d",
		n_cleaned = "%d canciones con error eliminadas", l_no_broken = "No hay canciones con error.", n_dupes = "%d omitidas (ya están en la lista)",
		o_vizmode = "Estilo del visualizador", o_crossfade = "Transición suave (segundos)", s_newlist = "Nombre de la nueva lista...",
		b_create = "Crear", l_nolists = "Aún no hay listas. Crea una arriba.", b_playall = "Reproducir todo",
		b_delete = "Eliminar", l_addtolist = "Añadir a lista", n_listadded = "Añadida a %s",
		o_mini = "Mini reproductor", o_keys = "Atajos de teclado", b_select = "Seleccionar",
		b_queuesel = "Poner en cola lo seleccionado", l_selected = "%d seleccionadas", n_queuedn = "%d canciones en cola",
		l_status = "Estado", s_ok = "Funciona", s_broken = "Con error",
		s_untested = "Sin probar", l_plays = "Reproducciones", l_skips = "Saltadas",
		b_share = "Compartir", n_shared = "Copiado: Nombre|ID", b_play = "Reproducir",
		b_testone = "Probar ID", l_top_empty = "Reproduce canciones para crear tu top.", b_resetstats = "Reiniciar estadísticas",
		c_all = "Todas", l_theme = "Editor de tema", l_accent = "Color de acento",
		l_bgcolor = "Color de fondo", l_font = "Fuente", o_light = "Modo claro",
		l_layout = "Diseño", h_1 = "Toca una canción para reproducirla. ⓘ muestra detalles, ➕ la pone en cola, ★ la marca favorita.", h_2 = "Seleccionar (☑) permite poner varias canciones en cola o añadirlas a una lista a la vez.",
		h_3 = "Probar todo revisa cada ID. Las canciones con error muestran ⚠ y se limpian con un toque.", h_4 = "Las canciones en el idioma del menú salen primero. Cambia el idioma en Ajustes.", h_5 = "Teclado: Espacio reproducir/pausa, ←/→ anterior/siguiente, ↑/↓ volumen, M silenciar. Funciona con el menú abierto.",
		h_6 = "Cierra el menú con ✕ para ver la X giratoria y el mini reproductor. Arrástralos donde quieras.",
		t_songs = "Canciones", t_troll = "Troll",
		t_queue = "Cola", t_id = "IDs",
		t_chat = "Chat", t_settings = "Ajustes",
		s_song = "Buscar canciones (nombre o ID)...", s_troll = "Buscar sonidos troll (nombre o ID)...",
		s_id = "Buscar nombre o ID...", s_chat = "Escribe un mensaje...",
		b_more = "Mostrar más (%d+)", b_copy = "Copiar",
		b_add = "Añadir", b_url = "Cargar desde URL",
		b_kill = "Cerrar script", b_send = "Enviar",
		b_clear = "Borrar", b_reset = "Restablecer",
		l_pick = "Elige una canción", l_nothing = "No suena nada",
		l_queue_empty = "La cola está vacía. Toca ➕ en una canción.", l_hist_empty = "Aún no hay historial.",
		l_list_empty = "La lista está vacía. Añade canciones en Ajustes.", l_queue = "A continuación",
		l_history = "Historial (últimas 50)", l_lang = "Idioma",
		l_volume = "Volumen de la música", l_size = "Tamaño del menú",
		l_opacity = "Opacidad del menú", l_color = "Color del menú",
		l_hue = "Color personalizado", l_device = "Dispositivo",
		l_addsongs = "Añadir canciones (una por línea: Nombre|ID)", l_eq = "Ecualizador",
		l_bass = "Graves", l_mid = "Medios",
		l_treble = "Agudos", l_flat = "Plano",
		l_bassboost = "Más graves", l_vocal = "Voz",
		l_trebleboost = "Más agudos", l_options = "Opciones",
		o_anim = "Animaciones", o_thumbs = "Miniaturas",
		o_toasts = "Notificaciones", o_click = "Sonidos de clic",
		o_hidebad = "Ocultar canciones con error", o_visual = "Visualizador",
		n_copied = "ID copiado: %s", n_nocopy = "Copia no compatible: ID seleccionado, pulsa Ctrl+C",
		n_added = "%d canciones añadidas (total %d)", n_nourl = "No hay URL de lista",
		n_urlfail = "No se pudo abrir la URL", n_urlok = "%d canciones cargadas",
		n_queued = "En cola: %s", e_fail = "No se puede reproducir: %s",
		e_reason = "El audio puede estar eliminado, privado o retirado por derechos de autor. Saltando.", e_allfail = "Demasiadas canciones fallaron seguidas. Reproducción detenida.",
		n_histclr = "Historial borrado", n_queueclr = "Cola borrada",
		c_nochat = "Servidor de chat no conectado (define RELAY_URL).", c_connected = "Conectado al chat.",
		c_slow = "Más despacio, espera un momento.", c_blocked = "Mensaje bloqueado por el filtro.",
		c_toolong = "Mensaje demasiado largo (máx. %d).", c_lost = "Conexión del chat perdida. Reintentando...",
		n_nosave = "Tu executor no puede guardar ajustes.", d_pc = "PC",
		d_mobile = "Móvil", n_usermuted = "Usuario silenciado",
		n_reported = "Reporte enviado",
	},
	["tr"] = {
		t_lists = "Listeler", t_broken = "Bozuk", t_help = "Yardım",
		l_top = "En çok çalınan", b_test_all = "Hepsini test et", b_stop = "Durdur",
		b_clean = "Bozukları temizle", l_testing = "Test ediliyor %d/%d...", n_test_done = "Test bitti: %d bozuk / %d şarkı",
		n_cleaned = "%d bozuk şarkı kaldırıldı", l_no_broken = "Bozuk şarkı yok.", n_dupes = "%d atlandı (zaten listede)",
		o_vizmode = "Görselleştirici stili", o_crossfade = "Yumuşak geçiş (saniye)", s_newlist = "Yeni liste adı...",
		b_create = "Oluştur", l_nolists = "Henüz liste yok. Yukarıdan oluştur.", b_playall = "Hepsini çal",
		b_delete = "Sil", l_addtolist = "Listeye ekle", n_listadded = "%s listesine eklendi",
		o_mini = "Mini oynatıcı", o_keys = "Klavye kısayolları", b_select = "Seç",
		b_queuesel = "Seçilenleri sıraya ekle", l_selected = "%d seçildi", n_queuedn = "%d şarkı sıraya eklendi",
		l_status = "Durum", s_ok = "Çalışıyor", s_broken = "Bozuk",
		s_untested = "Test edilmedi", l_plays = "Dinlenme", l_skips = "Atlama",
		b_share = "Paylaş", n_shared = "Kopyalandı: Ad|ID", b_play = "Çal",
		b_testone = "ID'yi test et", l_top_empty = "En çok dinlenenler listesi için biraz şarkı çal.", b_resetstats = "İstatistikleri sıfırla",
		c_all = "Hepsi", l_theme = "Tema editörü", l_accent = "Vurgu rengi",
		l_bgcolor = "Arka plan rengi", l_font = "Yazı tipi", o_light = "Açık mod",
		l_layout = "Yerleşim", h_1 = "Çalmak için bir şarkıya dokun. ⓘ detay gösterir, ➕ sıraya ekler, ★ favoriye ekler.", h_2 = "Seç (☑) ile birçok şarkıyı tek seferde sıraya ya da bir listeye ekleyebilirsin.",
		h_3 = "Hepsini test et her ID'yi kontrol eder. Bozuk şarkılar ⚠ alır ve tek tıkla temizlenir.", h_4 = "Menü dilindeki şarkılar en başta listelenir. Dili Ayarlar'dan değiştir.", h_5 = "Klavye: Boşluk çal/duraklat, ←/→ önceki/sonraki, ↑/↓ ses, M sessiz. Menü açıkken çalışır.",
		h_6 = "Menüyü ✕ ile kapat; dönen X ve mini oynatıcı çıkar. İkisini de istediğin yere sürükle.",
		t_songs = "Şarkılar", t_troll = "Troll",
		t_queue = "Sıra", t_id = "ID'ler",
		t_chat = "Sohbet", t_settings = "Ayarlar",
		s_song = "Şarkı ara (ad veya ID)...", s_troll = "Troll ses ara (ad veya ID)...",
		s_id = "Ad veya ID ara...", s_chat = "Bir mesaj yaz...",
		b_more = "Daha fazla göster (%d+)", b_copy = "Kopyala",
		b_add = "Ekle", b_url = "URL'den yükle",
		b_kill = "Scripti kapat", b_send = "Gönder",
		b_clear = "Temizle", b_reset = "Sıfırla",
		l_pick = "Bir şarkı seç", l_nothing = "Hiçbir şey çalmıyor",
		l_queue_empty = "Sıra boş. Bir şarkıda ➕'ya dokun.", l_hist_empty = "Henüz dinleme geçmişi yok.",
		l_list_empty = "Liste boş. Ayarlar'dan şarkı ekle.", l_queue = "Sıradaki",
		l_history = "Geçmiş (son 50)", l_lang = "Dil",
		l_volume = "Müzik sesi", l_size = "Menü boyutu",
		l_opacity = "Menü saydamlığı", l_color = "Menü rengi",
		l_hue = "Özel renk", l_device = "Cihaz",
		l_addsongs = "Şarkı ekle (her satır: Ad|ID)", l_eq = "Ekolayzer",
		l_bass = "Bas", l_mid = "Orta",
		l_treble = "Tiz", l_flat = "Düz",
		l_bassboost = "Bas artır", l_vocal = "Vokal",
		l_trebleboost = "Tiz artır", l_options = "Seçenekler",
		o_anim = "Animasyonlar", o_thumbs = "Küçük resimler",
		o_toasts = "Bildirimler", o_click = "Tıklama sesleri",
		o_hidebad = "Bozuk şarkıları gizle", o_visual = "Görselleştirici",
		n_copied = "ID kopyalandı: %s", n_nocopy = "Kopyalama desteklenmiyor: ID seçildi, Ctrl+C'ye bas",
		n_added = "%d şarkı eklendi (toplam %d)", n_nourl = "Liste URL'si ayarlanmamış",
		n_urlfail = "URL açılamadı", n_urlok = "%d şarkı yüklendi",
		n_queued = "Sıraya eklendi: %s", e_fail = "Çalınamadı: %s",
		e_reason = "Ses silinmiş, özel yapılmış veya telif nedeniyle kaldırılmış olabilir. Atlanıyor.", e_allfail = "Art arda çok şarkı çalışmadı. Oynatma durduruldu.",
		n_histclr = "Geçmiş temizlendi", n_queueclr = "Sıra temizlendi",
		c_nochat = "Sohbet sunucusu bağlı değil (RELAY_URL ayarla).", c_connected = "Sohbete bağlanıldı.",
		c_slow = "Yavaş ol, biraz bekle.", c_blocked = "Mesaj filtre tarafından engellendi.",
		c_toolong = "Mesaj çok uzun (en fazla %d).", c_lost = "Sohbet bağlantısı koptu. Yeniden deneniyor...",
		n_nosave = "Executor'ın ayarları kaydedemiyor.", d_pc = "PC",
		d_mobile = "Mobil", n_usermuted = "Kullanıcı susturuldu",
		n_reported = "Şikayet gönderildi",
	},
	["ru"] = {
		t_lists = "Списки", t_broken = "Нерабочие", t_help = "Справка",
		l_top = "Популярное", b_test_all = "Проверить все", b_stop = "Стоп",
		b_clean = "Убрать нерабочие", l_testing = "Проверка %d/%d...", n_test_done = "Проверка завершена: нерабочих %d из %d",
		n_cleaned = "Удалено нерабочих песен: %d", l_no_broken = "Нерабочих песен нет.", n_dupes = "Пропущено: %d (уже в списке)",
		o_vizmode = "Стиль визуализатора", o_crossfade = "Плавный переход (секунды)", s_newlist = "Название нового списка...",
		b_create = "Создать", l_nolists = "Списков пока нет. Создайте выше.", b_playall = "Играть все",
		b_delete = "Удалить", l_addtolist = "В список", n_listadded = "Добавлено в %s",
		o_mini = "Мини-плеер", o_keys = "Горячие клавиши", b_select = "Выбрать",
		b_queuesel = "В очередь выбранное", l_selected = "Выбрано: %d", n_queuedn = "В очередь добавлено песен: %d",
		l_status = "Статус", s_ok = "Работает", s_broken = "Нерабочая",
		s_untested = "Не проверена", l_plays = "Прослушиваний", l_skips = "Пропусков",
		b_share = "Поделиться", n_shared = "Скопировано: Название|ID", b_play = "Играть",
		b_testone = "Проверить ID", l_top_empty = "Послушайте песни, чтобы собрать свой топ.", b_resetstats = "Сбросить статистику",
		c_all = "Все", l_theme = "Редактор темы", l_accent = "Цвет акцента",
		l_bgcolor = "Цвет фона", l_font = "Шрифт", o_light = "Светлая тема",
		l_layout = "Макет", h_1 = "Нажмите на песню, чтобы включить. ⓘ — детали, ➕ — в очередь, ★ — в избранное.", h_2 = "Выбор (☑) позволяет добавить сразу несколько песен в очередь или в список.",
		h_3 = "«Проверить все» тестирует каждый ID. Нерабочие помечаются ⚠ и удаляются одним нажатием.", h_4 = "Песни на языке меню показываются первыми. Язык меняется в Настройках.", h_5 = "Клавиши: Пробел — пауза, ←/→ — назад/вперёд, ↑/↓ — громкость, M — выкл. звук. Работает при открытом меню.",
		h_6 = "Закройте меню кнопкой ✕, чтобы появились вращающийся X и мини-плеер. Перетаскивайте их куда угодно.",
		t_songs = "Песни", t_troll = "Тролль",
		t_queue = "Очередь", t_id = "ID",
		t_chat = "Чат", t_settings = "Настройки",
		s_song = "Поиск песен (название или ID)...", s_troll = "Поиск тролль-звуков (название или ID)...",
		s_id = "Поиск по названию или ID...", s_chat = "Введите сообщение...",
		b_more = "Показать ещё (%d+)", b_copy = "Копировать",
		b_add = "Добавить", b_url = "Загрузить по URL",
		b_kill = "Закрыть скрипт", b_send = "Отправить",
		b_clear = "Очистить", b_reset = "Сбросить",
		l_pick = "Выберите песню", l_nothing = "Ничего не играет",
		l_queue_empty = "Очередь пуста. Нажмите ➕ у песни.", l_hist_empty = "История прослушивания пока пуста.",
		l_list_empty = "Список пуст. Добавьте песни в Настройках.", l_queue = "Далее",
		l_history = "История (последние 50)", l_lang = "Язык",
		l_volume = "Громкость музыки", l_size = "Размер меню",
		l_opacity = "Прозрачность меню", l_color = "Цвет меню",
		l_hue = "Свой цвет", l_device = "Устройство",
		l_addsongs = "Добавить песни (по одной в строке: Название|ID)", l_eq = "Эквалайзер",
		l_bass = "Бас", l_mid = "Середина",
		l_treble = "Верха", l_flat = "Ровный",
		l_bassboost = "Усиление баса", l_vocal = "Вокал",
		l_trebleboost = "Усиление верхов", l_options = "Параметры",
		o_anim = "Анимации", o_thumbs = "Миниатюры",
		o_toasts = "Уведомления", o_click = "Звуки кликов",
		o_hidebad = "Скрывать нерабочие песни", o_visual = "Визуализатор",
		n_copied = "ID скопирован: %s", n_nocopy = "Копирование не поддерживается: ID выделен, нажмите Ctrl+C",
		n_added = "Добавлено песен: %d (всего %d)", n_nourl = "URL списка не задан",
		n_urlfail = "Не удалось открыть URL", n_urlok = "Загружено песен: %d",
		n_queued = "В очереди: %s", e_fail = "Не удалось воспроизвести: %s",
		e_reason = "Аудио могло быть удалено, закрыто или удалено из-за авторских прав. Пропускаю.", e_allfail = "Слишком много ошибок подряд. Воспроизведение остановлено.",
		n_histclr = "История очищена", n_queueclr = "Очередь очищена",
		c_nochat = "Сервер чата не подключён (укажите RELAY_URL).", c_connected = "Подключено к чату.",
		c_slow = "Не так быстро, подождите.", c_blocked = "Сообщение заблокировано фильтром.",
		c_toolong = "Сообщение слишком длинное (макс. %d).", c_lost = "Соединение с чатом потеряно. Повтор...",
		n_nosave = "Ваш executor не может сохранять настройки.", d_pc = "ПК",
		d_mobile = "Мобильный", n_usermuted = "Пользователь заглушён",
		n_reported = "Жалоба отправлена",
	},
	["fr"] = {
		t_lists = "Listes", t_broken = "Défectueux", t_help = "Aide",
		l_top = "Les plus écoutés", b_test_all = "Tout tester", b_stop = "Arrêter",
		b_clean = "Nettoyer les défectueux", l_testing = "Test %d/%d...", n_test_done = "Test terminé : %d défectueux sur %d",
		n_cleaned = "%d titres défectueux supprimés", l_no_broken = "Aucun titre défectueux.", n_dupes = "%d ignorés (déjà dans la liste)",
		o_vizmode = "Style du visualiseur", o_crossfade = "Fondu enchaîné (secondes)", s_newlist = "Nom de la nouvelle liste...",
		b_create = "Créer", l_nolists = "Aucune liste. Créez-en une ci-dessus.", b_playall = "Tout lire",
		b_delete = "Supprimer", l_addtolist = "Ajouter à une liste", n_listadded = "Ajouté à %s",
		o_mini = "Mini-lecteur", o_keys = "Raccourcis clavier", b_select = "Sélectionner",
		b_queuesel = "Mettre la sélection en file", l_selected = "%d sélectionnés", n_queuedn = "%d titres mis en file",
		l_status = "État", s_ok = "Fonctionne", s_broken = "Défectueux",
		s_untested = "Non testé", l_plays = "Lectures", l_skips = "Passés",
		b_share = "Partager", n_shared = "Copié : Nom|ID", b_play = "Lire",
		b_testone = "Tester l'ID", l_top_empty = "Écoutez quelques titres pour créer votre top.", b_resetstats = "Réinitialiser les stats",
		c_all = "Tous", l_theme = "Éditeur de thème", l_accent = "Couleur d'accent",
		l_bgcolor = "Couleur de fond", l_font = "Police", o_light = "Mode clair",
		l_layout = "Disposition", h_1 = "Touchez un titre pour le lire. ⓘ affiche les détails, ➕ le met en file, ★ le met en favori.", h_2 = "Sélectionner (☑) permet de mettre plusieurs titres en file ou dans une liste d'un coup.",
		h_3 = "Tout tester vérifie chaque ID. Les titres défectueux reçoivent ⚠ et se nettoient en un geste.", h_4 = "Les titres dans la langue du menu apparaissent d'abord. Changez la langue dans Réglages.", h_5 = "Clavier : Espace lecture/pause, ←/→ précédent/suivant, ↑/↓ volume, M muet. Actif menu ouvert.",
		h_6 = "Fermez le menu avec ✕ pour obtenir le X tournant et le mini-lecteur. Déplacez-les où vous voulez.",
		t_songs = "Titres", t_troll = "Troll",
		t_queue = "File", t_id = "IDs",
		t_chat = "Chat", t_settings = "Réglages",
		s_song = "Rechercher un titre (nom ou ID)...", s_troll = "Rechercher un son troll (nom ou ID)...",
		s_id = "Rechercher un nom ou ID...", s_chat = "Écrivez un message...",
		b_more = "Afficher plus (%d+)", b_copy = "Copier",
		b_add = "Ajouter", b_url = "Charger depuis une URL",
		b_kill = "Fermer le script", b_send = "Envoyer",
		b_clear = "Effacer", b_reset = "Réinitialiser",
		l_pick = "Choisissez un titre", l_nothing = "Rien en lecture",
		l_queue_empty = "La file est vide. Appuyez sur ➕ sur un titre.", l_hist_empty = "Pas encore d'historique d'écoute.",
		l_list_empty = "La liste est vide. Ajoutez des titres dans Réglages.", l_queue = "À suivre",
		l_history = "Historique (50 derniers)", l_lang = "Langue",
		l_volume = "Volume de la musique", l_size = "Taille du menu",
		l_opacity = "Opacité du menu", l_color = "Couleur du menu",
		l_hue = "Couleur personnalisée", l_device = "Appareil",
		l_addsongs = "Ajouter des titres (un par ligne : Nom|ID)", l_eq = "Égaliseur",
		l_bass = "Graves", l_mid = "Médiums",
		l_treble = "Aigus", l_flat = "Neutre",
		l_bassboost = "Graves renforcés", l_vocal = "Voix",
		l_trebleboost = "Aigus renforcés", l_options = "Options",
		o_anim = "Animations", o_thumbs = "Miniatures",
		o_toasts = "Notifications", o_click = "Sons de clic",
		o_hidebad = "Masquer les titres défectueux", o_visual = "Visualiseur",
		n_copied = "ID copié : %s", n_nocopy = "Copie non prise en charge : ID sélectionné, appuyez sur Ctrl+C",
		n_added = "%d titres ajoutés (total %d)", n_nourl = "Aucune URL de liste définie",
		n_urlfail = "Impossible d'ouvrir l'URL", n_urlok = "%d titres chargés",
		n_queued = "Mis en file : %s", e_fail = "Lecture impossible : %s",
		e_reason = "L'audio a peut-être été supprimé, rendu privé ou retiré pour droits d'auteur. Passage au suivant.", e_allfail = "Trop d'échecs d'affilée. Lecture arrêtée.",
		n_histclr = "Historique effacé", n_queueclr = "File effacée",
		c_nochat = "Serveur de chat non connecté (définissez RELAY_URL).", c_connected = "Connecté au chat.",
		c_slow = "Doucement, patientez un instant.", c_blocked = "Message bloqué par le filtre.",
		c_toolong = "Message trop long (max. %d).", c_lost = "Connexion au chat perdue. Nouvelle tentative...",
		n_nosave = "Votre executor ne peut pas enregistrer les réglages.", d_pc = "PC",
		d_mobile = "Mobile", n_usermuted = "Utilisateur mis en sourdine",
		n_reported = "Signalement envoyé",
	},
	["de"] = {
		t_lists = "Listen", t_broken = "Defekt", t_help = "Hilfe",
		l_top = "Meistgespielt", b_test_all = "Alle testen", b_stop = "Stopp",
		b_clean = "Defekte entfernen", l_testing = "Teste %d/%d...", n_test_done = "Test beendet: %d defekt von %d",
		n_cleaned = "%d defekte Songs entfernt", l_no_broken = "Keine defekten Songs.", n_dupes = "%d übersprungen (bereits in der Liste)",
		o_vizmode = "Visualizer-Stil", o_crossfade = "Überblendung (Sekunden)", s_newlist = "Name der neuen Liste...",
		b_create = "Erstellen", l_nolists = "Noch keine Listen. Erstelle oben eine.", b_playall = "Alle abspielen",
		b_delete = "Löschen", l_addtolist = "Zur Liste hinzufügen", n_listadded = "Zu %s hinzugefügt",
		o_mini = "Mini-Player", o_keys = "Tastenkürzel", b_select = "Auswählen",
		b_queuesel = "Auswahl einreihen", l_selected = "%d ausgewählt", n_queuedn = "%d Songs eingereiht",
		l_status = "Status", s_ok = "Funktioniert", s_broken = "Defekt",
		s_untested = "Nicht getestet", l_plays = "Wiedergaben", l_skips = "Übersprungen",
		b_share = "Teilen", n_shared = "Kopiert: Name|ID", b_play = "Abspielen",
		b_testone = "ID testen", l_top_empty = "Spiele Songs ab, um deine Top-Liste aufzubauen.", b_resetstats = "Statistik zurücksetzen",
		c_all = "Alle", l_theme = "Theme-Editor", l_accent = "Akzentfarbe",
		l_bgcolor = "Hintergrundfarbe", l_font = "Schrift", o_light = "Heller Modus",
		l_layout = "Layout", h_1 = "Tippe auf einen Song zum Abspielen. ⓘ zeigt Details, ➕ reiht ein, ★ favorisiert.", h_2 = "Mit Auswählen (☑) reihst du mehrere Songs auf einmal ein oder fügst sie einer Liste hinzu.",
		h_3 = "Alle testen prüft jede ID. Defekte Songs erhalten ⚠ und lassen sich mit einem Tipp entfernen.", h_4 = "Songs in der Menüsprache stehen zuerst. Die Sprache änderst du in den Einstellungen.", h_5 = "Tastatur: Leertaste Play/Pause, ←/→ zurück/weiter, ↑/↓ Lautstärke, M stumm. Funktioniert bei offenem Menü.",
		h_6 = "Schließe das Menü mit ✕, um das rotierende X und den Mini-Player zu erhalten. Zieh sie überallhin.",
		t_songs = "Songs", t_troll = "Troll",
		t_queue = "Warteschlange", t_id = "IDs",
		t_chat = "Chat", t_settings = "Einstellungen",
		s_song = "Songs suchen (Name oder ID)...", s_troll = "Troll-Sounds suchen (Name oder ID)...",
		s_id = "Name oder ID suchen...", s_chat = "Nachricht eingeben...",
		b_more = "Mehr anzeigen (%d+)", b_copy = "Kopieren",
		b_add = "Hinzufügen", b_url = "Von URL laden",
		b_kill = "Skript schließen", b_send = "Senden",
		b_clear = "Leeren", b_reset = "Zurücksetzen",
		l_pick = "Song auswählen", l_nothing = "Es läuft nichts",
		l_queue_empty = "Warteschlange leer. Tippe bei einem Song auf ➕.", l_hist_empty = "Noch kein Hörverlauf.",
		l_list_empty = "Die Liste ist leer. Füge Songs in den Einstellungen hinzu.", l_queue = "Als Nächstes",
		l_history = "Verlauf (letzte 50)", l_lang = "Sprache",
		l_volume = "Musiklautstärke", l_size = "Menügröße",
		l_opacity = "Menü-Transparenz", l_color = "Menüfarbe",
		l_hue = "Eigene Farbe", l_device = "Gerät",
		l_addsongs = "Songs hinzufügen (eine pro Zeile: Name|ID)", l_eq = "Equalizer",
		l_bass = "Bass", l_mid = "Mitten",
		l_treble = "Höhen", l_flat = "Neutral",
		l_bassboost = "Bass-Boost", l_vocal = "Gesang",
		l_trebleboost = "Höhen-Boost", l_options = "Optionen",
		o_anim = "Animationen", o_thumbs = "Vorschaubilder",
		o_toasts = "Benachrichtigungen", o_click = "Klicksounds",
		o_hidebad = "Defekte Songs ausblenden", o_visual = "Visualizer",
		n_copied = "ID kopiert: %s", n_nocopy = "Kopieren nicht unterstützt: ID markiert, Strg+C drücken",
		n_added = "%d Songs hinzugefügt (gesamt %d)", n_nourl = "Keine Listen-URL gesetzt",
		n_urlfail = "URL konnte nicht geöffnet werden", n_urlok = "%d Songs geladen",
		n_queued = "In Warteschlange: %s", e_fail = "Wiedergabe nicht möglich: %s",
		e_reason = "Das Audio wurde evtl. gelöscht, ist privat oder wegen Urheberrecht entfernt. Überspringe.", e_allfail = "Zu viele Fehler hintereinander. Wiedergabe gestoppt.",
		n_histclr = "Verlauf geleert", n_queueclr = "Warteschlange geleert",
		c_nochat = "Chat-Server nicht verbunden (RELAY_URL setzen).", c_connected = "Mit Chat verbunden.",
		c_slow = "Langsamer, bitte kurz warten.", c_blocked = "Nachricht vom Filter blockiert.",
		c_toolong = "Nachricht zu lang (max. %d).", c_lost = "Chat-Verbindung verloren. Neuer Versuch...",
		n_nosave = "Dein Executor kann keine Einstellungen speichern.", d_pc = "PC",
		d_mobile = "Mobil", n_usermuted = "Nutzer stummgeschaltet",
		n_reported = "Meldung gesendet",
	},
	["ja"] = {
		t_lists = "リスト", t_broken = "再生不可", t_help = "ヘルプ",
		l_top = "よく聴く曲", b_test_all = "すべてテスト", b_stop = "停止",
		b_clean = "再生不可を削除", l_testing = "テスト中 %d/%d...", n_test_done = "テスト完了：%d件が再生不可（全%d件）",
		n_cleaned = "再生不可の曲を%d件削除しました", l_no_broken = "再生不可の曲はありません。", n_dupes = "%d件をスキップ（すでにリストにあります）",
		o_vizmode = "ビジュアライザーのスタイル", o_crossfade = "クロスフェード（秒）", s_newlist = "新しいリスト名...",
		b_create = "作成", l_nolists = "リストはまだありません。上で作成してください。", b_playall = "すべて再生",
		b_delete = "削除", l_addtolist = "リストに追加", n_listadded = "%sに追加しました",
		o_mini = "ミニプレイヤー", o_keys = "キーボードショートカット", b_select = "選択",
		b_queuesel = "選択をキューに追加", l_selected = "%d件選択中", n_queuedn = "%d曲をキューに追加しました",
		l_status = "状態", s_ok = "再生可能", s_broken = "再生不可",
		s_untested = "未テスト", l_plays = "再生回数", l_skips = "スキップ回数",
		b_share = "共有", n_shared = "コピーしました：名前|ID", b_play = "再生",
		b_testone = "IDをテスト", l_top_empty = "曲を再生すると、よく聴く曲リストが作られます。", b_resetstats = "統計をリセット",
		c_all = "すべて", l_theme = "テーマエディター", l_accent = "アクセントカラー",
		l_bgcolor = "背景色", l_font = "フォント", o_light = "ライトモード",
		l_layout = "レイアウト", h_1 = "曲をタップして再生。ⓘで詳細、➕でキュー追加、★でお気に入り。", h_2 = "選択（☑）で複数の曲をまとめてキューやリストに追加できます。",
		h_3 = "「すべてテスト」で全IDを確認。再生不可の曲には⚠が付き、ワンタップで削除できます。", h_4 = "メニューの言語の曲が先頭に表示されます。言語は設定で変更できます。", h_5 = "キー：Spaceで再生/一時停止、←/→で前/次、↑/↓で音量、Mでミュート。メニューを開いている間有効です。",
		h_6 = "✕でメニューを閉じると、回転するXとミニプレイヤーが表示されます。どこへでもドラッグできます。",
		t_songs = "曲", t_troll = "トロール",
		t_queue = "キュー", t_id = "ID",
		t_chat = "チャット", t_settings = "設定",
		s_song = "曲を検索（名前またはID）...", s_troll = "トロール音を検索（名前またはID）...",
		s_id = "名前またはIDで検索...", s_chat = "メッセージを入力...",
		b_more = "もっと見る (%d+)", b_copy = "コピー",
		b_add = "追加", b_url = "URLから読み込む",
		b_kill = "スクリプトを閉じる", b_send = "送信",
		b_clear = "クリア", b_reset = "リセット",
		l_pick = "曲を選んでください", l_nothing = "再生中の曲はありません",
		l_queue_empty = "キューは空です。曲の➕をタップしてください。", l_hist_empty = "再生履歴はまだありません。",
		l_list_empty = "リストが空です。設定から曲を追加してください。", l_queue = "次に再生",
		l_history = "履歴（最新50件）", l_lang = "言語",
		l_volume = "音楽の音量", l_size = "メニューのサイズ",
		l_opacity = "メニューの不透明度", l_color = "メニューの色",
		l_hue = "カスタムカラー", l_device = "デバイス",
		l_addsongs = "曲を追加（1行に1曲：名前|ID）", l_eq = "イコライザー",
		l_bass = "低音", l_mid = "中音",
		l_treble = "高音", l_flat = "フラット",
		l_bassboost = "低音強調", l_vocal = "ボーカル",
		l_trebleboost = "高音強調", l_options = "オプション",
		o_anim = "アニメーション", o_thumbs = "サムネイル",
		o_toasts = "通知", o_click = "クリック音",
		o_hidebad = "再生できない曲を隠す", o_visual = "ビジュアライザー",
		n_copied = "IDをコピーしました：%s", n_nocopy = "コピー非対応：IDを選択しました。Ctrl+Cを押してください",
		n_added = "%d曲を追加しました（合計%d）", n_nourl = "リストのURLが設定されていません",
		n_urlfail = "URLを開けませんでした", n_urlok = "%d曲を読み込みました",
		n_queued = "キューに追加：%s", e_fail = "再生できません：%s",
		e_reason = "音声が削除・非公開、または著作権で削除された可能性があります。スキップします。", e_allfail = "連続で多くの曲が失敗しました。再生を停止しました。",
		n_histclr = "履歴を消去しました", n_queueclr = "キューを消去しました",
		c_nochat = "チャットサーバーに未接続です（RELAY_URLを設定）。", c_connected = "チャットに接続しました。",
		c_slow = "少しゆっくり、しばらくお待ちください。", c_blocked = "フィルターによりメッセージがブロックされました。",
		c_toolong = "メッセージが長すぎます（最大%d）。", c_lost = "チャット接続が切れました。再試行中...",
		n_nosave = "お使いのexecutorは設定を保存できません。", d_pc = "PC",
		d_mobile = "モバイル", n_usermuted = "ユーザーをミュートしました",
		n_reported = "報告を送信しました",
	},
	["ko"] = {
		t_lists = "목록", t_broken = "재생 불가", t_help = "도움말",
		l_top = "많이 들은 곡", b_test_all = "모두 테스트", b_stop = "중지",
		b_clean = "재생 불가 정리", l_testing = "테스트 중 %d/%d...", n_test_done = "테스트 완료: 전체 %d곡 중 %d곡 재생 불가",
		n_cleaned = "재생 불가 곡 %d개를 삭제했습니다", l_no_broken = "재생 불가 곡이 없습니다.", n_dupes = "%d개 건너뜀 (이미 목록에 있음)",
		o_vizmode = "비주얼라이저 스타일", o_crossfade = "크로스페이드 (초)", s_newlist = "새 목록 이름...",
		b_create = "만들기", l_nolists = "아직 목록이 없습니다. 위에서 만드세요.", b_playall = "모두 재생",
		b_delete = "삭제", l_addtolist = "목록에 추가", n_listadded = "%s에 추가됨",
		o_mini = "미니 플레이어", o_keys = "키보드 단축키", b_select = "선택",
		b_queuesel = "선택한 곡 대기열에 추가", l_selected = "%d개 선택됨", n_queuedn = "곡 %d개를 대기열에 추가했습니다",
		l_status = "상태", s_ok = "재생 가능", s_broken = "재생 불가",
		s_untested = "테스트 안 함", l_plays = "재생 횟수", l_skips = "건너뛴 횟수",
		b_share = "공유", n_shared = "복사됨: 이름|ID", b_play = "재생",
		b_testone = "ID 테스트", l_top_empty = "곡을 재생하면 많이 들은 곡 목록이 만들어집니다.", b_resetstats = "통계 초기화",
		c_all = "전체", l_theme = "테마 편집기", l_accent = "강조 색상",
		l_bgcolor = "배경 색상", l_font = "글꼴", o_light = "라이트 모드",
		l_layout = "레이아웃", h_1 = "곡을 눌러 재생하세요. ⓘ는 상세 정보, ➕는 대기열 추가, ★는 즐겨찾기입니다.", h_2 = "선택(☑)으로 여러 곡을 한 번에 대기열이나 목록에 추가할 수 있습니다.",
		h_3 = "모두 테스트는 모든 ID를 확인합니다. 재생 불가 곡에는 ⚠가 표시되며 한 번에 정리할 수 있습니다.", h_4 = "메뉴 언어의 곡이 먼저 표시됩니다. 언어는 설정에서 바꿀 수 있습니다.", h_5 = "키보드: Space 재생/일시정지, ←/→ 이전/다음, ↑/↓ 볼륨, M 음소거. 메뉴가 열려 있을 때 작동합니다.",
		h_6 = "✕로 메뉴를 닫으면 회전하는 X와 미니 플레이어가 나타납니다. 원하는 곳으로 드래그하세요.",
		t_songs = "노래", t_troll = "트롤",
		t_queue = "대기열", t_id = "ID",
		t_chat = "채팅", t_settings = "설정",
		s_song = "노래 검색 (이름 또는 ID)...", s_troll = "트롤 사운드 검색 (이름 또는 ID)...",
		s_id = "이름 또는 ID 검색...", s_chat = "메시지를 입력하세요...",
		b_more = "더 보기 (%d+)", b_copy = "복사",
		b_add = "추가", b_url = "URL에서 불러오기",
		b_kill = "스크립트 닫기", b_send = "보내기",
		b_clear = "지우기", b_reset = "초기화",
		l_pick = "노래를 선택하세요", l_nothing = "재생 중인 노래가 없습니다",
		l_queue_empty = "대기열이 비었습니다. 노래의 ➕를 누르세요.", l_hist_empty = "아직 재생 기록이 없습니다.",
		l_list_empty = "목록이 비었습니다. 설정에서 노래를 추가하세요.", l_queue = "다음 곡",
		l_history = "기록 (최근 50곡)", l_lang = "언어",
		l_volume = "음악 볼륨", l_size = "메뉴 크기",
		l_opacity = "메뉴 투명도", l_color = "메뉴 색상",
		l_hue = "사용자 지정 색상", l_device = "기기",
		l_addsongs = "노래 추가 (한 줄에 하나: 이름|ID)", l_eq = "이퀄라이저",
		l_bass = "베이스", l_mid = "미드",
		l_treble = "트레블", l_flat = "플랫",
		l_bassboost = "베이스 부스트", l_vocal = "보컬",
		l_trebleboost = "트레블 부스트", l_options = "옵션",
		o_anim = "애니메이션", o_thumbs = "썸네일",
		o_toasts = "알림", o_click = "클릭 소리",
		o_hidebad = "재생 불가 노래 숨기기", o_visual = "비주얼라이저",
		n_copied = "ID 복사됨: %s", n_nocopy = "복사 미지원: ID를 선택했습니다. Ctrl+C를 누르세요",
		n_added = "노래 %d곡 추가됨 (총 %d곡)", n_nourl = "목록 URL이 설정되지 않았습니다",
		n_urlfail = "URL을 열 수 없습니다", n_urlok = "노래 %d곡 불러옴",
		n_queued = "대기열에 추가됨: %s", e_fail = "재생할 수 없음: %s",
		e_reason = "오디오가 삭제되었거나 비공개이거나 저작권으로 제거되었을 수 있습니다. 건너뜁니다.", e_allfail = "연속으로 너무 많은 곡이 실패했습니다. 재생을 중지했습니다.",
		n_histclr = "기록이 삭제되었습니다", n_queueclr = "대기열이 삭제되었습니다",
		c_nochat = "채팅 서버에 연결되지 않았습니다 (RELAY_URL 설정).", c_connected = "채팅에 연결되었습니다.",
		c_slow = "천천히, 잠시만 기다려 주세요.", c_blocked = "필터에 의해 메시지가 차단되었습니다.",
		c_toolong = "메시지가 너무 깁니다 (최대 %d).", c_lost = "채팅 연결이 끊어졌습니다. 다시 시도 중...",
		n_nosave = "executor가 설정을 저장할 수 없습니다.", d_pc = "PC",
		d_mobile = "모바일", n_usermuted = "사용자를 차단했습니다",
		n_reported = "신고를 보냈습니다",
	},
	["zh"] = {
		t_lists = "列表", t_broken = "无法播放", t_help = "帮助",
		l_top = "最常播放", b_test_all = "全部测试", b_stop = "停止",
		b_clean = "清理无法播放", l_testing = "正在测试 %d/%d...", n_test_done = "测试完成：共%d首中有%d首无法播放",
		n_cleaned = "已移除%d首无法播放的歌曲", l_no_broken = "没有无法播放的歌曲。", n_dupes = "已跳过%d首（列表中已有）",
		o_vizmode = "可视化样式", o_crossfade = "淡入淡出（秒）", s_newlist = "新列表名称...",
		b_create = "创建", l_nolists = "还没有列表，请在上方创建。", b_playall = "全部播放",
		b_delete = "删除", l_addtolist = "添加到列表", n_listadded = "已添加到%s",
		o_mini = "迷你播放器", o_keys = "键盘快捷键", b_select = "选择",
		b_queuesel = "将所选加入队列", l_selected = "已选择%d首", n_queuedn = "已将%d首歌曲加入队列",
		l_status = "状态", s_ok = "可播放", s_broken = "无法播放",
		s_untested = "未测试", l_plays = "播放次数", l_skips = "跳过次数",
		b_share = "分享", n_shared = "已复制：名称|ID", b_play = "播放",
		b_testone = "测试ID", l_top_empty = "先播放一些歌曲，就能生成你的常听榜。", b_resetstats = "重置统计",
		c_all = "全部", l_theme = "主题编辑器", l_accent = "强调色",
		l_bgcolor = "背景色", l_font = "字体", o_light = "浅色模式",
		l_layout = "布局", h_1 = "点击歌曲即可播放。ⓘ查看详情，➕加入队列，★收藏。", h_2 = "选择（☑）可一次将多首歌曲加入队列或列表。",
		h_3 = "全部测试会检查每个ID。无法播放的歌曲会标记⚠，一键即可清理。", h_4 = "与菜单语言相同的歌曲会排在最前面。可在设置中更改语言。", h_5 = "键盘：空格 播放/暂停，←/→ 上一首/下一首，↑/↓ 音量，M 静音。菜单打开时有效。",
		h_6 = "点击✕关闭菜单后会出现旋转的X和迷你播放器，可拖到任意位置。",
		t_songs = "歌曲", t_troll = "整蛊",
		t_queue = "队列", t_id = "ID",
		t_chat = "聊天", t_settings = "设置",
		s_song = "搜索歌曲（名称或ID）...", s_troll = "搜索整蛊音效（名称或ID）...",
		s_id = "搜索名称或ID...", s_chat = "输入消息...",
		b_more = "显示更多 (%d+)", b_copy = "复制",
		b_add = "添加", b_url = "从URL加载",
		b_kill = "关闭脚本", b_send = "发送",
		b_clear = "清空", b_reset = "重置",
		l_pick = "请选择歌曲", l_nothing = "当前没有播放",
		l_queue_empty = "队列为空。点击歌曲上的➕。", l_hist_empty = "暂无收听历史。",
		l_list_empty = "列表为空。请在设置中添加歌曲。", l_queue = "即将播放",
		l_history = "历史记录（最近50首）", l_lang = "语言",
		l_volume = "音乐音量", l_size = "菜单大小",
		l_opacity = "菜单不透明度", l_color = "菜单颜色",
		l_hue = "自定义颜色", l_device = "设备",
		l_addsongs = "添加歌曲（每行一首：名称|ID）", l_eq = "均衡器",
		l_bass = "低音", l_mid = "中音",
		l_treble = "高音", l_flat = "平衡",
		l_bassboost = "低音增强", l_vocal = "人声",
		l_trebleboost = "高音增强", l_options = "选项",
		o_anim = "动画", o_thumbs = "缩略图",
		o_toasts = "通知", o_click = "点击音效",
		o_hidebad = "隐藏无法播放的歌曲", o_visual = "可视化",
		n_copied = "已复制ID：%s", n_nocopy = "不支持复制：已选中ID，请按Ctrl+C",
		n_added = "已添加%d首歌曲（共%d首）", n_nourl = "未设置列表URL",
		n_urlfail = "无法打开URL", n_urlok = "已加载%d首歌曲",
		n_queued = "已加入队列：%s", e_fail = "无法播放：%s",
		e_reason = "音频可能已被删除、设为私有或因版权被移除。正在跳过。", e_allfail = "连续多首歌曲失败，播放已停止。",
		n_histclr = "历史记录已清空", n_queueclr = "队列已清空",
		c_nochat = "聊天服务器未连接（请设置RELAY_URL）。", c_connected = "已连接到聊天。",
		c_slow = "请慢一点，稍等片刻。", c_blocked = "消息被过滤器拦截。",
		c_toolong = "消息过长（最多%d个字符）。", c_lost = "聊天连接已断开，正在重试...",
		n_nosave = "你的executor无法保存设置。", d_pc = "电脑",
		d_mobile = "手机", n_usermuted = "已屏蔽该用户",
		n_reported = "举报已发送",
	},
	["id"] = {
		t_lists = "Daftar", t_broken = "Rusak", t_help = "Bantuan",
		l_top = "Paling sering", b_test_all = "Tes semua", b_stop = "Berhenti",
		b_clean = "Bersihkan yang rusak", l_testing = "Menguji %d/%d...", n_test_done = "Tes selesai: %d rusak dari %d",
		n_cleaned = "%d lagu rusak dihapus", l_no_broken = "Tidak ada lagu rusak.", n_dupes = "%d dilewati (sudah ada di daftar)",
		o_vizmode = "Gaya visualizer", o_crossfade = "Crossfade (detik)", s_newlist = "Nama daftar baru...",
		b_create = "Buat", l_nolists = "Belum ada daftar. Buat di atas.", b_playall = "Putar semua",
		b_delete = "Hapus", l_addtolist = "Tambah ke daftar", n_listadded = "Ditambahkan ke %s",
		o_mini = "Mini player", o_keys = "Pintasan keyboard", b_select = "Pilih",
		b_queuesel = "Antrekan yang dipilih", l_selected = "%d dipilih", n_queuedn = "%d lagu diantrekan",
		l_status = "Status", s_ok = "Berfungsi", s_broken = "Rusak",
		s_untested = "Belum diuji", l_plays = "Diputar", l_skips = "Dilewati",
		b_share = "Bagikan", n_shared = "Disalin: Nama|ID", b_play = "Putar",
		b_testone = "Uji ID", l_top_empty = "Putar beberapa lagu untuk membuat daftar teratas.", b_resetstats = "Reset statistik",
		c_all = "Semua", l_theme = "Editor tema", l_accent = "Warna aksen",
		l_bgcolor = "Warna latar", l_font = "Font", o_light = "Mode terang",
		l_layout = "Tata letak", h_1 = "Ketuk lagu untuk memutar. ⓘ menampilkan detail, ➕ mengantrekan, ★ memfavoritkan.", h_2 = "Pilih (☑) memungkinkan mengantrekan banyak lagu atau menambahkannya ke daftar sekaligus.",
		h_3 = "Tes semua memeriksa setiap ID. Lagu rusak diberi ⚠ dan bisa dibersihkan sekali ketuk.", h_4 = "Lagu berbahasa menu tampil lebih dulu. Ganti bahasa di Pengaturan.", h_5 = "Keyboard: Spasi putar/jeda, ←/→ sebelumnya/berikutnya, ↑/↓ volume, M bisukan. Berfungsi saat menu terbuka.",
		h_6 = "Tutup menu dengan ✕ untuk memunculkan X berputar dan mini player. Seret ke mana saja.",
		t_songs = "Lagu", t_troll = "Troll",
		t_queue = "Antrean", t_id = "ID",
		t_chat = "Obrolan", t_settings = "Pengaturan",
		s_song = "Cari lagu (nama atau ID)...", s_troll = "Cari suara troll (nama atau ID)...",
		s_id = "Cari nama atau ID...", s_chat = "Ketik pesan...",
		b_more = "Tampilkan lagi (%d+)", b_copy = "Salin",
		b_add = "Tambah", b_url = "Muat dari URL",
		b_kill = "Tutup skrip", b_send = "Kirim",
		b_clear = "Hapus", b_reset = "Atur ulang",
		l_pick = "Pilih lagu", l_nothing = "Tidak ada yang diputar",
		l_queue_empty = "Antrean kosong. Ketuk ➕ pada lagu.", l_hist_empty = "Belum ada riwayat putar.",
		l_list_empty = "Daftar kosong. Tambahkan lagu di Pengaturan.", l_queue = "Berikutnya",
		l_history = "Riwayat (50 terakhir)", l_lang = "Bahasa",
		l_volume = "Volume musik", l_size = "Ukuran menu",
		l_opacity = "Transparansi menu", l_color = "Warna menu",
		l_hue = "Warna kustom", l_device = "Perangkat",
		l_addsongs = "Tambah lagu (satu per baris: Nama|ID)", l_eq = "Equalizer",
		l_bass = "Bass", l_mid = "Mid",
		l_treble = "Treble", l_flat = "Datar",
		l_bassboost = "Bass boost", l_vocal = "Vokal",
		l_trebleboost = "Treble boost", l_options = "Opsi",
		o_anim = "Animasi", o_thumbs = "Gambar mini",
		o_toasts = "Notifikasi", o_click = "Suara klik",
		o_hidebad = "Sembunyikan lagu rusak", o_visual = "Visualizer",
		n_copied = "ID disalin: %s", n_nocopy = "Salin tidak didukung: ID dipilih, tekan Ctrl+C",
		n_added = "%d lagu ditambahkan (total %d)", n_nourl = "URL daftar belum diatur",
		n_urlfail = "Tidak bisa membuka URL", n_urlok = "%d lagu dimuat",
		n_queued = "Masuk antrean: %s", e_fail = "Tidak bisa memutar: %s",
		e_reason = "Audio mungkin dihapus, privat, atau dihapus karena hak cipta. Dilewati.", e_allfail = "Terlalu banyak lagu gagal berturut-turut. Pemutaran dihentikan.",
		n_histclr = "Riwayat dihapus", n_queueclr = "Antrean dihapus",
		c_nochat = "Server obrolan tidak terhubung (atur RELAY_URL).", c_connected = "Terhubung ke obrolan.",
		c_slow = "Pelan-pelan, tunggu sebentar.", c_blocked = "Pesan diblokir oleh filter.",
		c_toolong = "Pesan terlalu panjang (maks. %d).", c_lost = "Koneksi obrolan terputus. Mencoba lagi...",
		n_nosave = "Executor Anda tidak bisa menyimpan pengaturan.", d_pc = "PC",
		d_mobile = "Ponsel", n_usermuted = "Pengguna dibisukan",
		n_reported = "Laporan terkirim",
	},
	["fil"] = {
		t_lists = "Mga Listahan", t_broken = "Sira", t_help = "Tulong",
		l_top = "Pinakapinakinggan", b_test_all = "I-test lahat", b_stop = "Itigil",
		b_clean = "Linisin ang sira", l_testing = "Sinusubukan %d/%d...", n_test_done = "Tapos na ang test: %d sira sa %d",
		n_cleaned = "%d sirang kanta ang naalis", l_no_broken = "Walang sirang kanta.", n_dupes = "%d ang nilaktawan (nasa listahan na)",
		o_vizmode = "Istilo ng visualizer", o_crossfade = "Crossfade (segundo)", s_newlist = "Pangalan ng bagong listahan...",
		b_create = "Gumawa", l_nolists = "Wala pang listahan. Gumawa sa itaas.", b_playall = "I-play lahat",
		b_delete = "Burahin", l_addtolist = "Idagdag sa listahan", n_listadded = "Naidagdag sa %s",
		o_mini = "Mini player", o_keys = "Mga keyboard shortcut", b_select = "Pumili",
		b_queuesel = "I-queue ang napili", l_selected = "%d ang napili", n_queuedn = "%d kanta ang na-queue",
		l_status = "Katayuan", s_ok = "Gumagana", s_broken = "Sira",
		s_untested = "Hindi pa na-test", l_plays = "Beses pinatugtog", l_skips = "Beses nilaktawan",
		b_share = "Ibahagi", n_shared = "Nakopya: Pangalan|ID", b_play = "I-play",
		b_testone = "I-test ang ID", l_top_empty = "Magpatugtog ng ilang kanta para mabuo ang top list mo.", b_resetstats = "I-reset ang stats",
		c_all = "Lahat", l_theme = "Theme editor", l_accent = "Kulay ng accent",
		l_bgcolor = "Kulay ng background", l_font = "Font", o_light = "Light mode",
		l_layout = "Layout", h_1 = "I-tap ang kanta para patugtugin. Ipinapakita ng ⓘ ang detalye, ➕ para i-queue, ★ para i-favorite.", h_2 = "Sa Pumili (☑), maaari kang mag-queue ng maraming kanta o magdagdag sa listahan nang sabay.",
		h_3 = "Sinusuri ng I-test lahat ang bawat ID. Ang sirang kanta ay may ⚠ at malilinis sa isang tap.", h_4 = "Nauuna sa listahan ang mga kanta sa wika ng menu. Palitan ang wika sa Settings.", h_5 = "Keyboard: Space play/pause, ←/→ nakaraan/susunod, ↑/↓ lakas, M i-mute. Gumagana habang bukas ang menu.",
		h_6 = "Isara ang menu gamit ang ✕ para lumabas ang umiikot na X at mini player. I-drag kahit saan.",
		t_songs = "Mga Kanta", t_troll = "Troll",
		t_queue = "Pila", t_id = "Mga ID",
		t_chat = "Chat", t_settings = "Mga Setting",
		s_song = "Maghanap ng kanta (pangalan o ID)...", s_troll = "Maghanap ng troll sound (pangalan o ID)...",
		s_id = "Maghanap ng pangalan o ID...", s_chat = "Mag-type ng mensahe...",
		b_more = "Magpakita pa (%d+)", b_copy = "Kopyahin",
		b_add = "Idagdag", b_url = "I-load mula sa URL",
		b_kill = "Isara ang script", b_send = "Ipadala",
		b_clear = "Burahin", b_reset = "I-reset",
		l_pick = "Pumili ng kanta", l_nothing = "Walang tumutugtog",
		l_queue_empty = "Walang laman ang pila. I-tap ang ➕ sa kanta.", l_hist_empty = "Wala pang history ng pakikinig.",
		l_list_empty = "Walang laman ang listahan. Magdagdag ng kanta sa Settings.", l_queue = "Susunod",
		l_history = "History (huling 50)", l_lang = "Wika",
		l_volume = "Lakas ng musika", l_size = "Laki ng menu",
		l_opacity = "Opacity ng menu", l_color = "Kulay ng menu",
		l_hue = "Custom na kulay", l_device = "Device",
		l_addsongs = "Magdagdag ng kanta (isa bawat linya: Pangalan|ID)", l_eq = "Equalizer",
		l_bass = "Bass", l_mid = "Mid",
		l_treble = "Treble", l_flat = "Flat",
		l_bassboost = "Bass boost", l_vocal = "Vocal",
		l_trebleboost = "Treble boost", l_options = "Mga Opsyon",
		o_anim = "Mga animation", o_thumbs = "Mga thumbnail",
		o_toasts = "Mga notification", o_click = "Tunog ng click",
		o_hidebad = "Itago ang sirang kanta", o_visual = "Visualizer",
		n_copied = "Nakopya ang ID: %s", n_nocopy = "Hindi suportado ang pagkopya: napili ang ID, pindutin ang Ctrl+C",
		n_added = "%d kanta ang naidagdag (kabuuan %d)", n_nourl = "Walang naka-set na URL ng listahan",
		n_urlfail = "Hindi mabuksan ang URL", n_urlok = "%d kanta ang na-load",
		n_queued = "Nasa pila: %s", e_fail = "Hindi ma-play: %s",
		e_reason = "Maaaring nabura, naka-private, o inalis ang audio dahil sa copyright. Nilalaktawan.", e_allfail = "Sunod-sunod na pumalya ang maraming kanta. Huminto ang playback.",
		n_histclr = "Nabura ang history", n_queueclr = "Nabura ang pila",
		c_nochat = "Hindi nakakonekta ang chat server (i-set ang RELAY_URL).", c_connected = "Nakakonekta sa chat.",
		c_slow = "Dahan-dahan, maghintay sandali.", c_blocked = "Na-block ng filter ang mensahe.",
		c_toolong = "Masyadong mahaba ang mensahe (max %d).", c_lost = "Nawala ang koneksyon ng chat. Sinusubukan ulit...",
		n_nosave = "Hindi makapag-save ng settings ang executor mo.", d_pc = "PC",
		d_mobile = "Mobile", n_usermuted = "Na-mute ang user",
		n_reported = "Naipadala ang report",
	},
	["pl"] = {
		t_lists = "Listy", t_broken = "Uszkodzone", t_help = "Pomoc",
		l_top = "Najczęściej grane", b_test_all = "Testuj wszystko", b_stop = "Stop",
		b_clean = "Usuń uszkodzone", l_testing = "Testowanie %d/%d...", n_test_done = "Test zakończony: %d uszkodzonych z %d",
		n_cleaned = "Usunięto uszkodzonych utworów: %d", l_no_broken = "Brak uszkodzonych utworów.", n_dupes = "Pominięto: %d (już na liście)",
		o_vizmode = "Styl wizualizera", o_crossfade = "Płynne przejście (sekundy)", s_newlist = "Nazwa nowej listy...",
		b_create = "Utwórz", l_nolists = "Brak list. Utwórz jedną powyżej.", b_playall = "Odtwórz wszystko",
		b_delete = "Usuń", l_addtolist = "Dodaj do listy", n_listadded = "Dodano do %s",
		o_mini = "Mini odtwarzacz", o_keys = "Skróty klawiszowe", b_select = "Zaznacz",
		b_queuesel = "Dodaj zaznaczone do kolejki", l_selected = "Zaznaczono: %d", n_queuedn = "Dodano do kolejki utworów: %d",
		l_status = "Status", s_ok = "Działa", s_broken = "Uszkodzony",
		s_untested = "Nie testowano", l_plays = "Odtworzenia", l_skips = "Pominięcia",
		b_share = "Udostępnij", n_shared = "Skopiowano: Nazwa|ID", b_play = "Odtwórz",
		b_testone = "Testuj ID", l_top_empty = "Odtwórz kilka utworów, aby zbudować swój ranking.", b_resetstats = "Resetuj statystyki",
		c_all = "Wszystkie", l_theme = "Edytor motywu", l_accent = "Kolor akcentu",
		l_bgcolor = "Kolor tła", l_font = "Czcionka", o_light = "Tryb jasny",
		l_layout = "Układ", h_1 = "Dotknij utworu, aby go odtworzyć. ⓘ pokazuje szczegóły, ➕ dodaje do kolejki, ★ do ulubionych.", h_2 = "Zaznaczanie (☑) pozwala dodać wiele utworów do kolejki lub listy naraz.",
		h_3 = "Testuj wszystko sprawdza każde ID. Uszkodzone utwory dostają ⚠ i można je usunąć jednym dotknięciem.", h_4 = "Utwory w języku menu są wyświetlane na początku. Język zmienisz w Ustawieniach.", h_5 = "Klawisze: Spacja odtwarzaj/pauza, ←/→ poprzedni/następny, ↑/↓ głośność, M wycisz. Działa przy otwartym menu.",
		h_6 = "Zamknij menu przyciskiem ✕, aby pojawił się obracający się X i mini odtwarzacz. Przeciągnij je gdziekolwiek.",
		t_songs = "Utwory", t_troll = "Troll",
		t_queue = "Kolejka", t_id = "ID",
		t_chat = "Czat", t_settings = "Ustawienia",
		s_song = "Szukaj utworów (nazwa lub ID)...", s_troll = "Szukaj dźwięków troll (nazwa lub ID)...",
		s_id = "Szukaj nazwy lub ID...", s_chat = "Wpisz wiadomość...",
		b_more = "Pokaż więcej (%d+)", b_copy = "Kopiuj",
		b_add = "Dodaj", b_url = "Wczytaj z URL",
		b_kill = "Zamknij skrypt", b_send = "Wyślij",
		b_clear = "Wyczyść", b_reset = "Resetuj",
		l_pick = "Wybierz utwór", l_nothing = "Nic nie gra",
		l_queue_empty = "Kolejka jest pusta. Dotknij ➕ przy utworze.", l_hist_empty = "Brak historii odtwarzania.",
		l_list_empty = "Lista jest pusta. Dodaj utwory w Ustawieniach.", l_queue = "Następne",
		l_history = "Historia (ostatnie 50)", l_lang = "Język",
		l_volume = "Głośność muzyki", l_size = "Rozmiar menu",
		l_opacity = "Przezroczystość menu", l_color = "Kolor menu",
		l_hue = "Własny kolor", l_device = "Urządzenie",
		l_addsongs = "Dodaj utwory (po jednym w linii: Nazwa|ID)", l_eq = "Korektor",
		l_bass = "Bas", l_mid = "Środek",
		l_treble = "Tony wysokie", l_flat = "Płaski",
		l_bassboost = "Wzmocnienie basu", l_vocal = "Wokal",
		l_trebleboost = "Wzmocnienie wysokich", l_options = "Opcje",
		o_anim = "Animacje", o_thumbs = "Miniatury",
		o_toasts = "Powiadomienia", o_click = "Dźwięki kliknięć",
		o_hidebad = "Ukryj niedziałające utwory", o_visual = "Wizualizer",
		n_copied = "Skopiowano ID: %s", n_nocopy = "Kopiowanie nieobsługiwane: ID zaznaczone, naciśnij Ctrl+C",
		n_added = "Dodano utworów: %d (razem %d)", n_nourl = "Nie ustawiono URL listy",
		n_urlfail = "Nie można otworzyć URL", n_urlok = "Wczytano utworów: %d",
		n_queued = "W kolejce: %s", e_fail = "Nie można odtworzyć: %s",
		e_reason = "Audio mogło zostać usunięte, ustawione jako prywatne lub usunięte z powodu praw autorskich. Pomijam.", e_allfail = "Zbyt wiele błędów z rzędu. Odtwarzanie zatrzymane.",
		n_histclr = "Historia wyczyszczona", n_queueclr = "Kolejka wyczyszczona",
		c_nochat = "Serwer czatu niepodłączony (ustaw RELAY_URL).", c_connected = "Połączono z czatem.",
		c_slow = "Wolniej, poczekaj chwilę.", c_blocked = "Wiadomość zablokowana przez filtr.",
		c_toolong = "Wiadomość za długa (maks. %d).", c_lost = "Utracono połączenie z czatem. Ponawiam...",
		n_nosave = "Twój executor nie może zapisać ustawień.", d_pc = "PC",
		d_mobile = "Telefon", n_usermuted = "Wyciszono użytkownika",
		n_reported = "Zgłoszenie wysłane",
	},
	["ar"] = {
		t_lists = "القوائم", t_broken = "المعطّلة", t_help = "المساعدة",
		l_top = "الأكثر تشغيلًا", b_test_all = "اختبار الكل", b_stop = "إيقاف",
		b_clean = "حذف المعطّلة", l_testing = "جارٍ الاختبار %d/%d...", n_test_done = "انتهى الاختبار: %d معطّلة من %d",
		n_cleaned = "تمت إزالة %d أغنية معطّلة", l_no_broken = "لا توجد أغانٍ معطّلة.", n_dupes = "تم تخطي %d (موجودة في القائمة)",
		o_vizmode = "نمط المؤثر البصري", o_crossfade = "التلاشي المتداخل (ثوانٍ)", s_newlist = "اسم القائمة الجديدة...",
		b_create = "إنشاء", l_nolists = "لا توجد قوائم بعد. أنشئ واحدة بالأعلى.", b_playall = "تشغيل الكل",
		b_delete = "حذف", l_addtolist = "إضافة إلى قائمة", n_listadded = "تمت الإضافة إلى %s",
		o_mini = "المشغّل المصغّر", o_keys = "اختصارات لوحة المفاتيح", b_select = "تحديد",
		b_queuesel = "إضافة المحدد إلى الانتظار", l_selected = "تم تحديد %d", n_queuedn = "تمت إضافة %d أغنية إلى الانتظار",
		l_status = "الحالة", s_ok = "يعمل", s_broken = "معطّل",
		s_untested = "لم يُختبر", l_plays = "مرات التشغيل", l_skips = "مرات التخطي",
		b_share = "مشاركة", n_shared = "تم النسخ: الاسم|المعرّف", b_play = "تشغيل",
		b_testone = "اختبار المعرّف", l_top_empty = "شغّل بعض الأغاني لبناء قائمة الأكثر تشغيلًا.", b_resetstats = "إعادة ضبط الإحصاءات",
		c_all = "الكل", l_theme = "محرر السمة", l_accent = "لون التمييز",
		l_bgcolor = "لون الخلفية", l_font = "الخط", o_light = "الوضع الفاتح",
		l_layout = "التخطيط", h_1 = "المس أغنية لتشغيلها. ⓘ يعرض التفاصيل، ➕ يضيفها للانتظار، ★ للمفضلة.", h_2 = "التحديد (☑) يتيح إضافة عدة أغانٍ إلى الانتظار أو إلى قائمة دفعة واحدة.",
		h_3 = "اختبار الكل يفحص كل معرّف. تُعلَّم الأغاني المعطّلة بـ⚠ ويمكن حذفها بلمسة واحدة.", h_4 = "الأغاني بلغة القائمة تظهر أولًا. غيّر اللغة من الإعدادات.", h_5 = "لوحة المفاتيح: المسافة تشغيل/إيقاف، ←/→ السابق/التالي، ↑/↓ الصوت، M كتم. تعمل أثناء فتح القائمة.",
		h_6 = "أغلق القائمة بـ✕ لتظهر X الدوّارة والمشغّل المصغّر. اسحبهما إلى أي مكان.",
		t_songs = "الأغاني", t_troll = "ترول",
		t_queue = "قائمة الانتظار", t_id = "المعرّفات",
		t_chat = "الدردشة", t_settings = "الإعدادات",
		s_song = "ابحث عن أغنية (الاسم أو المعرّف)...", s_troll = "ابحث عن أصوات الترول (الاسم أو المعرّف)...",
		s_id = "ابحث بالاسم أو المعرّف...", s_chat = "اكتب رسالة...",
		b_more = "عرض المزيد (%d+)", b_copy = "نسخ",
		b_add = "إضافة", b_url = "تحميل من رابط",
		b_kill = "إغلاق السكربت", b_send = "إرسال",
		b_clear = "مسح", b_reset = "إعادة ضبط",
		l_pick = "اختر أغنية", l_nothing = "لا شيء يعمل الآن",
		l_queue_empty = "قائمة الانتظار فارغة. اضغط ➕ على أغنية.", l_hist_empty = "لا يوجد سجل استماع بعد.",
		l_list_empty = "القائمة فارغة. أضف أغاني من الإعدادات.", l_queue = "التالي",
		l_history = "السجل (آخر 50)", l_lang = "اللغة",
		l_volume = "مستوى صوت الموسيقى", l_size = "حجم القائمة",
		l_opacity = "شفافية القائمة", l_color = "لون القائمة",
		l_hue = "لون مخصص", l_device = "الجهاز",
		l_addsongs = "أضف أغاني (واحدة في كل سطر: الاسم|المعرّف)", l_eq = "المعادل",
		l_bass = "الجهير", l_mid = "المتوسط",
		l_treble = "الحاد", l_flat = "مسطح",
		l_bassboost = "تعزيز الجهير", l_vocal = "الصوت البشري",
		l_trebleboost = "تعزيز الحاد", l_options = "الخيارات",
		o_anim = "الحركات", o_thumbs = "الصور المصغرة",
		o_toasts = "الإشعارات", o_click = "أصوات النقر",
		o_hidebad = "إخفاء الأغاني المعطلة", o_visual = "المؤثر البصري",
		n_copied = "تم نسخ المعرّف: %s", n_nocopy = "النسخ غير مدعوم: تم تحديد المعرّف، اضغط Ctrl+C",
		n_added = "تمت إضافة %d أغنية (المجموع %d)", n_nourl = "لم يتم تعيين رابط القائمة",
		n_urlfail = "تعذّر فتح الرابط", n_urlok = "تم تحميل %d أغنية",
		n_queued = "أُضيف إلى القائمة: %s", e_fail = "تعذّر التشغيل: %s",
		e_reason = "قد يكون الصوت محذوفًا أو خاصًا أو أُزيل بسبب حقوق النشر. يتم التخطي.", e_allfail = "فشلت أغانٍ كثيرة متتالية. تم إيقاف التشغيل.",
		n_histclr = "تم مسح السجل", n_queueclr = "تم مسح قائمة الانتظار",
		c_nochat = "خادم الدردشة غير متصل (اضبط RELAY_URL).", c_connected = "تم الاتصال بالدردشة.",
		c_slow = "على مهلك، انتظر قليلًا.", c_blocked = "تم حظر الرسالة بواسطة المرشح.",
		c_toolong = "الرسالة طويلة جدًا (الحد %d).", c_lost = "انقطع اتصال الدردشة. جارٍ إعادة المحاولة...",
		n_nosave = "لا يستطيع الـexecutor حفظ الإعدادات.", d_pc = "حاسوب",
		d_mobile = "جوال", n_usermuted = "تم كتم المستخدم",
		n_reported = "تم إرسال البلاغ",
	},
	["th"] = {
		t_lists = "รายการ", t_broken = "เสีย", t_help = "ช่วยเหลือ",
		l_top = "เล่นบ่อยที่สุด", b_test_all = "ทดสอบทั้งหมด", b_stop = "หยุด",
		b_clean = "ล้างเพลงที่เสีย", l_testing = "กำลังทดสอบ %d/%d...", n_test_done = "ทดสอบเสร็จ: เสีย %d จาก %d",
		n_cleaned = "ลบเพลงที่เสีย %d เพลงแล้ว", l_no_broken = "ไม่มีเพลงที่เสีย", n_dupes = "ข้าม %d เพลง (มีในรายการแล้ว)",
		o_vizmode = "สไตล์วิชวลไลเซอร์", o_crossfade = "ครอสเฟด (วินาที)", s_newlist = "ชื่อรายการใหม่...",
		b_create = "สร้าง", l_nolists = "ยังไม่มีรายการ สร้างได้ด้านบน", b_playall = "เล่นทั้งหมด",
		b_delete = "ลบ", l_addtolist = "เพิ่มในรายการ", n_listadded = "เพิ่มใน %s แล้ว",
		o_mini = "มินิเพลเยอร์", o_keys = "ปุ่มลัด", b_select = "เลือก",
		b_queuesel = "ใส่คิวที่เลือก", l_selected = "เลือกแล้ว %d", n_queuedn = "ใส่คิว %d เพลงแล้ว",
		l_status = "สถานะ", s_ok = "ใช้ได้", s_broken = "เสีย",
		s_untested = "ยังไม่ทดสอบ", l_plays = "จำนวนครั้งที่เล่น", l_skips = "จำนวนครั้งที่ข้าม",
		b_share = "แชร์", n_shared = "คัดลอกแล้ว: ชื่อ|ID", b_play = "เล่น",
		b_testone = "ทดสอบ ID", l_top_empty = "เล่นเพลงสักหน่อยเพื่อสร้างรายการยอดนิยมของคุณ", b_resetstats = "รีเซ็ตสถิติ",
		c_all = "ทั้งหมด", l_theme = "ตัวแก้ไขธีม", l_accent = "สีเน้น",
		l_bgcolor = "สีพื้นหลัง", l_font = "ฟอนต์", o_light = "โหมดสว่าง",
		l_layout = "เลย์เอาต์", h_1 = "แตะเพลงเพื่อเล่น ⓘ ดูรายละเอียด ➕ ใส่คิว ★ ถูกใจ", h_2 = "การเลือก (☑) ช่วยใส่คิวหลายเพลงหรือเพิ่มในรายการพร้อมกัน",
		h_3 = "ทดสอบทั้งหมดจะตรวจทุก ID เพลงที่เสียจะมี ⚠ และล้างได้ในการแตะครั้งเดียว", h_4 = "เพลงในภาษาของเมนูจะอยู่ก่อน เปลี่ยนภาษาได้ในตั้งค่า", h_5 = "คีย์บอร์ด: Space เล่น/หยุดชั่วคราว, ←/→ ก่อนหน้า/ถัดไป, ↑/↓ ระดับเสียง, M ปิดเสียง ใช้ได้ขณะเมนูเปิด",
		h_6 = "ปิดเมนูด้วย ✕ เพื่อให้ X หมุนและมินิเพลเยอร์ปรากฏ ลากไปไว้ที่ใดก็ได้",
		t_songs = "เพลง", t_troll = "ทรอลล์",
		t_queue = "คิว", t_id = "ID",
		t_chat = "แชท", t_settings = "ตั้งค่า",
		s_song = "ค้นหาเพลง (ชื่อหรือ ID)...", s_troll = "ค้นหาเสียงทรอลล์ (ชื่อหรือ ID)...",
		s_id = "ค้นหาชื่อหรือ ID...", s_chat = "พิมพ์ข้อความ...",
		b_more = "แสดงเพิ่ม (%d+)", b_copy = "คัดลอก",
		b_add = "เพิ่ม", b_url = "โหลดจาก URL",
		b_kill = "ปิดสคริปต์", b_send = "ส่ง",
		b_clear = "ล้าง", b_reset = "รีเซ็ต",
		l_pick = "เลือกเพลง", l_nothing = "ไม่มีเพลงที่กำลังเล่น",
		l_queue_empty = "คิวว่างเปล่า แตะ ➕ ที่เพลง", l_hist_empty = "ยังไม่มีประวัติการฟัง",
		l_list_empty = "รายการว่างเปล่า เพิ่มเพลงได้ในตั้งค่า", l_queue = "เพลงถัดไป",
		l_history = "ประวัติ (50 เพลงล่าสุด)", l_lang = "ภาษา",
		l_volume = "ระดับเสียงเพลง", l_size = "ขนาดเมนู",
		l_opacity = "ความโปร่งใสของเมนู", l_color = "สีเมนู",
		l_hue = "สีกำหนดเอง", l_device = "อุปกรณ์",
		l_addsongs = "เพิ่มเพลง (บรรทัดละเพลง: ชื่อ|ID)", l_eq = "อีควอไลเซอร์",
		l_bass = "เบส", l_mid = "กลาง",
		l_treble = "แหลม", l_flat = "เรียบ",
		l_bassboost = "เพิ่มเบส", l_vocal = "เสียงร้อง",
		l_trebleboost = "เพิ่มเสียงแหลม", l_options = "ตัวเลือก",
		o_anim = "แอนิเมชัน", o_thumbs = "ภาพย่อ",
		o_toasts = "การแจ้งเตือน", o_click = "เสียงคลิก",
		o_hidebad = "ซ่อนเพลงที่เล่นไม่ได้", o_visual = "วิชวลไลเซอร์",
		n_copied = "คัดลอก ID แล้ว: %s", n_nocopy = "ไม่รองรับการคัดลอก: เลือก ID แล้ว กด Ctrl+C",
		n_added = "เพิ่ม %d เพลงแล้ว (รวม %d)", n_nourl = "ยังไม่ได้ตั้งค่า URL ของรายการ",
		n_urlfail = "เปิด URL ไม่ได้", n_urlok = "โหลด %d เพลงแล้ว",
		n_queued = "เข้าคิวแล้ว: %s", e_fail = "เล่นไม่ได้: %s",
		e_reason = "เสียงอาจถูกลบ ตั้งเป็นส่วนตัว หรือถูกถอดเพราะลิขสิทธิ์ กำลังข้าม", e_allfail = "เพลงเล่นไม่ได้ติดกันหลายเพลง หยุดเล่นแล้ว",
		n_histclr = "ล้างประวัติแล้ว", n_queueclr = "ล้างคิวแล้ว",
		c_nochat = "ยังไม่ได้เชื่อมต่อเซิร์ฟเวอร์แชท (ตั้งค่า RELAY_URL)", c_connected = "เชื่อมต่อแชทแล้ว",
		c_slow = "ช้าลงหน่อย รอสักครู่", c_blocked = "ข้อความถูกบล็อกโดยตัวกรอง",
		c_toolong = "ข้อความยาวเกินไป (สูงสุด %d)", c_lost = "การเชื่อมต่อแชทหลุด กำลังลองใหม่...",
		n_nosave = "executor ของคุณบันทึกการตั้งค่าไม่ได้", d_pc = "พีซี",
		d_mobile = "มือถือ", n_usermuted = "ปิดเสียงผู้ใช้แล้ว",
		n_reported = "ส่งรายงานแล้ว",
	},
}

---------------------------------------------------------------- servisler
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RS = game:GetService("RunService")
local HS = game:GetService("HttpService")
local CAS = game:GetService("ContextActionService")
local SoundService = game:GetService("SoundService")
local ContentProvider = game:GetService("ContentProvider")
if not game:IsLoaded() then game.Loaded:Wait() end
local LP = Players.LocalPlayer

pcall(function() if getgenv and getgenv().XMP_Kill then getgenv().XMP_Kill() end end)

---------------------------------------------------------------- kayıt
local FILE = "XMusicPlayer.json"
local S = {
	fav = {}, custom = {}, bad = {}, ok = {}, removed = {}, hist = {}, queue = {}, muted = {}, playlists = {}, stats = {},
	theme = 3, cacc = {255, 70, 90}, cbg = {28, 13, 17}, font = "GothamMedium", light = false, layout = 2,
	vol = 0.7, opacity = 1, loop = true, shuffle = false, muteOthers = false, tab = 1, vizMode = 1, fade = 3,
	eq = {low = 0, mid = 0, high = 0},
	opt = {anim = true, thumbs = true, toasts = true, click = true, hidebad = false, viz = true, mini = true, keys = true},
	scale = (UIS.TouchEnabled and not UIS.KeyboardEnabled) and 0.8 or 1,
}
local function detectLang()
	local l = ""
	pcall(function() l = (game:GetService("LocalizationService").RobloxLocaleId or ""):lower() end)
	if l == "" then pcall(function() l = (LP.LocaleId or ""):lower() end) end
	local map = {en = "en", pt = "pt", es = "es", tr = "tr", ru = "ru", fr = "fr", de = "de", ja = "ja", ko = "ko", zh = "zh", id = "id", fil = "fil", tl = "fil", pl = "pl", ar = "ar", th = "th"}
	return map[l:match("^(%a+)") or ""] or "en"
end
S.lang = detectLang()
pcall(function()
	if isfile and isfile(FILE) then
		for k, v in pairs(HS:JSONDecode(readfile(FILE))) do
			if k == "opt" or k == "eq" then
				if type(v) == "table" then
					for kk, vv in pairs(v) do if type(vv) == type(S[k][kk]) then S[k][kk] = vv end end
				end
			elseif S[k] == nil or type(S[k]) == type(v) then
				S[k] = v
			end
		end
	end
end)
if not I18N[S.lang] then S.lang = "en" end
do -- bozuk / eski kayıt verisini temizle
	local function songs(list)
		local out = {}
		if type(list) == "table" then
			for _, s in ipairs(list) do
				if type(s) == "table" and type(s[1]) == "string" and tonumber(s[2]) then out[#out + 1] = s end
			end
		end
		return out
	end
	S.queue, S.hist, S.custom = songs(S.queue), songs(S.hist), songs(S.custom)
	local lists = {}
	for _, pl in ipairs(S.playlists) do
		if type(pl) == "table" and type(pl.name) == "string" then pl.items = songs(pl.items); lists[#lists + 1] = pl end
	end
	S.playlists = lists
	for k, t in pairs(S.stats) do
		if type(t) ~= "table" or type(t.p) ~= "number" or type(t.s) ~= "number" then S.stats[k] = nil end
	end
	local function int(v, lo, hi, def) return (type(v) == "number" and v % 1 == 0 and v >= lo and v <= hi) and v or def end
	S.tab, S.layout, S.vizMode = int(S.tab, 1, 9, 1), int(S.layout, 1, 3, 2), int(S.vizMode, 1, 4, 1)
	for _, k in ipairs({"cacc", "cbg"}) do
		local c = S[k]
		if not (type(c[1]) == "number" and type(c[2]) == "number" and type(c[3]) == "number") then
			S[k] = k == "cacc" and {255, 70, 90} or {28, 13, 17}
		end
	end
end

local toast, noSaveWarned, saveErrWarned
local function save()
	if not writefile then
		if not noSaveWarned and toast then noSaveWarned = true; toast(I18N[S.lang].n_nosave or I18N.en.n_nosave, "err") end
		return
	end
	local ok, err = pcall(function() writefile(FILE, HS:JSONEncode(S)) end)
	if not ok and not saveErrWarned then saveErrWarned = true; warn("[XMP] ayarlar kaydedilemedi: " .. tostring(err)) end
end

---------------------------------------------------------------- dil sistemi
local function T(key, ...)
	local s = (I18N[S.lang] and I18N[S.lang][key]) or I18N.en[key] or key
	if select("#", ...) > 0 then
		local ok, r = pcall(string.format, s, ...)
		if ok then return r end
	end
	return s
end
local langHooks, themeHooks = {}, {}
local function safe(fn)
	local ok, err = pcall(fn)
	if not ok then warn("[XMP] " .. tostring(err)) end
end
local function onLang(fn) langHooks[#langHooks + 1] = fn; safe(fn) end
local function applyLang() for _, f in ipairs(langHooks) do safe(f) end end

---------------------------------------------------------------- tema / renk
local THEMES = {
	{acc = Color3.fromRGB(140, 90, 255), bg = Color3.fromRGB(18, 14, 30)},
	{acc = Color3.fromRGB(60, 140, 255), bg = Color3.fromRGB(12, 18, 30)},
	{acc = Color3.fromRGB(255, 70, 90),  bg = Color3.fromRGB(28, 13, 17)},
	{acc = Color3.fromRGB(40, 210, 130), bg = Color3.fromRGB(11, 26, 20)},
	{acc = Color3.fromRGB(255, 90, 190), bg = Color3.fromRGB(28, 12, 26)},
	{acc = Color3.fromRGB(255, 140, 40), bg = Color3.fromRGB(30, 18, 10)},
	{acc = Color3.fromRGB(40, 210, 230), bg = Color3.fromRGB(10, 24, 28)},
	{acc = Color3.fromRGB(255, 205, 60), bg = Color3.fromRGB(28, 24, 10)},
	{acc = Color3.fromRGB(170, 235, 50), bg = Color3.fromRGB(18, 26, 10)},
	{acc = Color3.fromRGB(30, 190, 170), bg = Color3.fromRGB(9, 25, 24)},
	{acc = Color3.fromRGB(200, 205, 220), bg = Color3.fromRGB(20, 21, 26)},
	{acc = Color3.fromRGB(190, 30, 60),  bg = Color3.fromRGB(24, 8, 12)},
}
local TH = THEMES[3]
local function rgb3(t) return Color3.fromRGB(t[1], t[2], t[3]) end
local function curTheme()
	if S.theme == 0 then return {acc = rgb3(S.cacc), bg = rgb3(S.cbg)} end
	return THEMES[S.theme] or THEMES[3]
end
local reg, regSet = {}, {}
local palette
local strokeGrad
local function R(o, p, k)
	reg[#reg + 1] = {o, p, k}; regSet[o] = true
	if palette then o[p] = palette[k] end
	return o
end
local function applyTheme()
	TH = curTheme()
	local bg = TH.bg
	if S.light then
		local h, s = TH.bg:ToHSV()
		bg = Color3.fromHSV(h, math.min(s, 0.25) * 0.5, 0.95)
	end
	local c = {acc = TH.acc, bg = bg, bg2 = S.light and bg:Lerp(Color3.new(0, 0, 0), 0.06) or bg:Lerp(Color3.new(1, 1, 1), 0.08)}
	palette = c
	for _, r in ipairs(reg) do if r[1].Parent then r[1][r[2]] = c[r[3]] end end
	if strokeGrad then
		strokeGrad.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, TH.acc), ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)), ColorSequenceKeypoint.new(1, TH.acc)})
	end
	for _, f in ipairs(themeHooks) do pcall(f) end
end

-- açık mod: nötr renkleri tersine çevir (orijinaller saklanır)
local origC = setmetatable({}, {__mode = "k"})
local bgSet = {}
local function inv(c)
	local h, s, v = c:ToHSV()
	if s > 0.5 then return c end
	return Color3.fromHSV(h, s * 0.5, math.clamp(1 - v * 0.9, 0, 1))
end
local function setC(o, c)  -- dinamik arka plan rengi yazıcısı
	local r = origC[o]; if not r then r = {}; origC[o] = r end
	r.bg = c
	o.BackgroundColor3 = S.light and inv(c) or c
end
local function lightPass(root)
	for _, o in ipairs(root:GetDescendants()) do
		if not regSet[o] and not bgSet[o] then
			if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then
				local r = origC[o]; if not r then r = {}; origC[o] = r end
				if not r.txt then r.txt = o.TextColor3 end
				o.TextColor3 = S.light and inv(r.txt) or r.txt
				if not r.font then r.font = o.Font end
				if S.font ~= "GothamMedium" and r.font ~= Enum.Font.Code then pcall(function() o.Font = Enum.Font[S.font] end) else o.Font = r.font end
			end
			if (o:IsA("Frame") or o:IsA("TextButton") or o:IsA("TextBox") or o:IsA("ScrollingFrame")) and o.BackgroundTransparency < 1 then
				local r = origC[o]; if not r then r = {}; origC[o] = r end
				if not r.bg then r.bg = o.BackgroundColor3 end
				o.BackgroundColor3 = S.light and inv(r.bg) or r.bg
			end
		end
	end
end

local function N(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props or {}) do o[k] = v end
	o.Parent = parent
	return o
end
local function round(o, r) N("UICorner", {CornerRadius = UDim.new(0, r or 8)}, o) return o end
local function label(par, text, size, pos, ts, color, font, align)
	return N("TextLabel", {
		Text = text, Size = size, Position = pos or UDim2.new(), BackgroundTransparency = 1,
		TextColor3 = color or Color3.new(1, 1, 1), Font = font or Enum.Font.GothamMedium, TextSize = ts or 13,
		TextXAlignment = align or Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
	}, par)
end
local function uiSound(id, vol, speed)
	pcall(function()
		local s = N("Sound", {SoundId = id, Volume = vol or 0.5, PlaybackSpeed = speed or 1})
		s:SetAttribute("XMP", true)
		s.Parent = SoundService
		s:Play()
		task.delay(3, function() s:Destroy() end)
	end)
end
local function click() if S.opt.click then uiSound("rbxasset://sounds/switch.wav", 0.4) end end

local scrolls, savedScroll = {}, {}
local function trackScroll(sf) scrolls[#scrolls + 1] = sf return sf end
local function setCanvas(sf, pos)
	task.spawn(function()
		for _ = 1, 4 do RS.Heartbeat:Wait(); if sf.Parent then sf.CanvasPosition = pos end end
	end)
end
local function saveScrolls() for _, sf in ipairs(scrolls) do savedScroll[sf] = sf.CanvasPosition end end
local function restoreScrolls() for _, sf in ipairs(scrolls) do if savedScroll[sf] then setCanvas(sf, savedScroll[sf]) end end end
local function debounce(fn, delay)
	local tok = 0
	return function()
		tok += 1
		local my = tok
		task.delay(delay, function() if my == tok then fn() end end)
	end
end

---------------------------------------------------------------- GUI kökü
local parent = (gethui and gethui()) or (pcall(function() return game:GetService("CoreGui").Name end) and game:GetService("CoreGui")) or LP:WaitForChild("PlayerGui")
local Gui = N("ScreenGui", {Name = "XMusicPlayer", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999})
if not pcall(function() Gui.Parent = parent end) then
	parent = LP:WaitForChild("PlayerGui")
	Gui.Parent = parent
end

local function makeDraggable(obj, target, onEnd, canStart)
	target = target or obj
	local info = {dist = 0}
	obj.InputBegan:Connect(function(i)
		if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
		if canStart and not canStart(i) then return end
		local start, orig = i.Position, target.Position
		info.dist = 0
		local conn, endConn
		conn = UIS.InputChanged:Connect(function(ii)
			if ii == i or (i.UserInputType == Enum.UserInputType.MouseButton1 and ii.UserInputType == Enum.UserInputType.MouseMovement) then
				local d = ii.Position - start
				info.dist = math.max(info.dist, d.Magnitude)
				target.Position = UDim2.new(orig.X.Scale, orig.X.Offset + d.X, orig.Y.Scale, orig.Y.Offset + d.Y)
			end
		end)
		endConn = i.Changed:Connect(function()
			if i.UserInputState == Enum.UserInputState.End or i.UserInputState == Enum.UserInputState.Cancel then
				conn:Disconnect(); endConn:Disconnect()
				if info.dist > 0 and onEnd then onEnd() end
			end
		end)
	end)
	return info
end
local function packPos(p) return {p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset} end
local function unpackPos(t) return UDim2.new(t[1], t[2], t[3], t[4]) end

local function resolveImage(v, fname)
	v = tostring(v or "")
	if v == "" then return nil end
	if v:match("^%d+$") then return "rbxassetid://" .. v end
	if v:match("^rbxassetid://") then return v end
	if v:match("^https?://") and getcustomasset and writefile then
		local ok, res = pcall(function() writefile(fname, game:HttpGet(v)); return getcustomasset(fname) end)
		if ok then return res end
	end
	return nil
end

local mainTweens, ballTweens = {}, {}
local syncAnim
local function loopTween(list, obj, secs, goal, style, reverse)
	local tw = TS:Create(obj, TweenInfo.new(secs, style or Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, reverse or false), goal)
	list[#list + 1] = tw
	return tw
end

---------------------------------------------------------------- ana pencere
local LAYOUT_W = {400, 480, 620}
local Main = N("Frame", {
	Size = UDim2.fromOffset(LAYOUT_W[S.layout] or 480, 360), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	BorderSizePixel = 0, Active = true,
}, Gui)
R(Main, "BackgroundColor3", "bg"); round(Main, 14)
local mainStroke = N("UIStroke", {Thickness = 2.5, Color = Color3.new(1, 1, 1)}, Main)
strokeGrad = N("UIGradient", {}, mainStroke)
loopTween(mainTweens, strokeGrad, 6, {Rotation = 360})
local Scale = N("UIScale", {Scale = S.scale}, Main)
if S.mainPos then pcall(function() Main.Position = unpackPos(S.mainPos) end) end

local syncShadow
do
-- menü gölgesi (derinlik): Main'in arkasında, konum/ölçek/görünürlüğü ona bağlı
local Shadow = N("Frame", {Size = UDim2.fromOffset(0, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, ZIndex = 0}, Gui)
local shadowScale = N("UIScale", {Scale = 1}, Shadow)
for k = 1, 4 do
	local f = N("Frame", {Size = UDim2.new(1, k * 7, 1, k * 7), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 5 + k * 2),
		BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.78 + k * 0.05, BorderSizePixel = 0, ZIndex = 0}, Shadow)
	round(f, 14 + k * 4)
end
function syncShadow()
	Shadow.Visible = Main.Visible
	Shadow.Position = Main.Position
	Shadow.Size = Main.Size
	shadowScale.Scale = Scale.Scale
end
Main:GetPropertyChangedSignal("Position"):Connect(syncShadow)
Main:GetPropertyChangedSignal("Visible"):Connect(syncShadow)
Main:GetPropertyChangedSignal("Size"):Connect(syncShadow)
Scale:GetPropertyChangedSignal("Scale"):Connect(syncShadow)
end

makeDraggable(Main, nil, function() S.mainPos = packPos(Main.Position); save() end, function(i)
	local p = i.Position
	for _, sf in ipairs(scrolls) do
		if sf.Parent and sf.Parent.Visible then
			local a, z = sf.AbsolutePosition, sf.AbsoluteSize
			if p.X >= a.X and p.X <= a.X + z.X and p.Y >= a.Y and p.Y <= a.Y + z.Y then return false end
		end
	end
	return true
end)

local applyOpacity
do
-- arka plan: kara delik
local BG = N("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(6, 4, 8), BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 0}, Main)
round(BG, 14)
local bgImg
local bgAsset = resolveImage(CONFIG.BG_IMAGE, "XMP_bg.png")
if bgAsset then
	bgImg = N("ImageLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = bgAsset, ScaleType = Enum.ScaleType.Crop}, BG)
else
	local rng = Random.new(7)
	for k = 1, 50 do
		local s = rng:NextInteger(1, 2)
		local st = N("Frame", {Size = UDim2.fromOffset(s, s), Position = UDim2.fromScale(rng:NextNumber(), rng:NextNumber()),
			BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = rng:NextNumber(0.2, 0.7), BorderSizePixel = 0}, BG)
		if k <= 10 then loopTween(mainTweens, st, rng:NextNumber(1.2, 2.8), {BackgroundTransparency = 0.92}, Enum.EasingStyle.Sine, true) end
	end
	local ring = N("Frame", {Size = UDim2.fromOffset(500, 70), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.56),
		Rotation = -8, BackgroundColor3 = Color3.fromRGB(255, 140, 70), BorderSizePixel = 0}, BG)
	round(ring, 35)
	N("UIGradient", {Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.25, 0.45), NumberSequenceKeypoint.new(0.5, 0.1),
		NumberSequenceKeypoint.new(0.75, 0.45), NumberSequenceKeypoint.new(1, 1)})}, ring)
	local disc = N("Frame", {Size = UDim2.fromOffset(200, 200), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0}, BG)
	round(disc, 200)
	N("UIStroke", {Thickness = 6, Color = Color3.fromRGB(255, 195, 125)}, disc)
	N("UIStroke", {Thickness = 14, Color = Color3.fromRGB(255, 120, 60), Transparency = 0.8}, disc)
end
local bgDim = N("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.45, BorderSizePixel = 0}, BG)
for _, d in ipairs(BG:GetDescendants()) do bgSet[d] = true end
bgSet[BG] = true
function applyOpacity()
	local o = math.clamp(S.opacity, 0.35, 1)
	Main.BackgroundTransparency = 1 - o
	BG.BackgroundTransparency = 1 - o
	BG.BackgroundColor3 = S.light and Color3.fromRGB(236, 237, 243) or Color3.fromRGB(6, 4, 8)
	bgDim.BackgroundColor3 = S.light and Color3.new(1, 1, 1) or Color3.new(0, 0, 0)
	if bgImg then bgImg.ImageTransparency = 1 - o end
	bgDim.BackgroundTransparency = (S.light and 0.2 or 0.45) + (1 - o) * 0.55
end
end

-- üst bar
local Header = N("Frame", {Size = UDim2.new(1, 0, 0, 44), BackgroundTransparency = 1}, Main)
local logoAsset = resolveImage(CONFIG.LOGO_IMAGE, "XMP_logo.png")
do
local logo
if logoAsset then
	logo = N("ImageLabel", {Image = logoAsset, Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(8, 3), BackgroundTransparency = 1}, Header)
	round(logo, 10)
else
	logo = N("TextLabel", {Text = "X", Size = UDim2.fromOffset(38, 38), Position = UDim2.fromOffset(8, 3), BackgroundTransparency = 1,
		Font = Enum.Font.GothamBlack, TextSize = 38, TextColor3 = Color3.new(1, 1, 1)}, Header)
	N("UIGradient", {Rotation = 90, Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 175, 185)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(235, 15, 35)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 8, 22))})}, logo)
	N("UIStroke", {Color = Color3.fromRGB(255, 40, 60), Thickness = 1.5, Transparency = 0.45}, logo)
end
regSet[logo] = true
local logoScale = N("UIScale", {Scale = 1}, logo)
loopTween(mainTweens, logoScale, 0.9, {Scale = 1.08}, Enum.EasingStyle.Sine, true)
label(Header, "X Music Player", UDim2.new(0, 170, 0, 24), UDim2.new(0, 52, 0, 4), 18, Color3.new(1, 1, 1), Enum.Font.GothamBlack)
local sub = label(Header, "by XTurkX+Rip", UDim2.new(0, 150, 0, 14), UDim2.new(0, 52, 0, 26), 11, Color3.fromRGB(170, 170, 200))
R(sub, "TextColor3", "acc")
end

local function Btn(par, text, size, pos, cb, key)
	local b = N("TextButton", {
		Text = text, Size = size, Position = pos or UDim2.new(), BackgroundColor3 = Color3.fromRGB(42, 42, 64),
		TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 14, BorderSizePixel = 0, AutoButtonColor = false,
	}, par)
	round(b, 8)
	if key then R(b, "BackgroundColor3", key) end
	local sc = N("UIScale", {Scale = 1}, b)
	local fast = TweenInfo.new(0.12, Enum.EasingStyle.Quad)
	b.MouseEnter:Connect(function() if S.opt.anim then TS:Create(sc, fast, {Scale = 1.06}):Play() end end)
	b.MouseLeave:Connect(function() if S.opt.anim then TS:Create(sc, fast, {Scale = 1}):Play() end end)
	b.MouseButton1Down:Connect(function() if S.opt.anim then TS:Create(sc, TweenInfo.new(0.08), {Scale = 0.92}):Play() end end)
	b.MouseButton1Up:Connect(function() if S.opt.anim then TS:Create(sc, fast, {Scale = 1.04}):Play() end end)
	b.MouseButton1Click:Connect(function() click() cb(b) end)
	return b
end
local function LBtn(par, key, size, pos, cb, ckey, prefix)
	local b = Btn(par, "", size, pos, cb, ckey)
	onLang(function() b.Text = (prefix or "") .. T(key) end)
	return b
end
local function PH(box, key) onLang(function() box.PlaceholderText = T(key) end) return box end
local function scaleText(b, maxSize) b.TextScaled = true; N("UITextSizeConstraint", {MaxTextSize = maxSize or 12, MinTextSize = 7}, b) end

local muteBtn = Btn(Header, "🔊", UDim2.fromOffset(34, 30), UDim2.new(1, -122, 0, 7), function() end)
local closeBtn = Btn(Header, "✕", UDim2.fromOffset(34, 30), UDim2.new(1, -44, 0, 7), function() end)
closeBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 70)
local mini = Btn(Header, "–", UDim2.fromOffset(34, 30), UDim2.new(1, -83, 0, 7), function() end)

do
-- bildirim (toast)
local toastFrame = N("Frame", {Size = UDim2.new(1, -24, 0, 36), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, 270),
	BackgroundColor3 = Color3.fromRGB(40, 50, 90), BorderSizePixel = 0, Visible = false, ZIndex = 60}, Main)
round(toastFrame, 8); regSet[toastFrame] = true
local toastLbl = N("TextLabel", {Size = UDim2.new(1, -12, 1, 0), Position = UDim2.fromOffset(6, 0), BackgroundTransparency = 1, TextWrapped = true,
	Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = Color3.new(1, 1, 1), ZIndex = 61}, toastFrame)
regSet[toastLbl] = true
local toastTok, toastTweens = 0, {}
function toast(msg, kind)
	if not S.opt.toasts and kind ~= "err" then return end
	for _, tw in ipairs(toastTweens) do tw:Cancel() end
	toastLbl.Text = msg
	toastFrame.BackgroundColor3 = (kind == "err" and Color3.fromRGB(150, 30, 45)) or (kind == "ok" and Color3.fromRGB(25, 110, 70)) or Color3.fromRGB(40, 50, 100)
	toastFrame.BackgroundTransparency, toastLbl.TextTransparency = 0.05, 0
	toastFrame.Visible = true
	toastTok += 1
	local my = toastTok
	task.delay(kind == "err" and 4.5 or 2.5, function()
		if toastTok ~= my then return end
		toastTweens = {
			TS:Create(toastFrame, TweenInfo.new(0.3), {BackgroundTransparency = 1}),
			TS:Create(toastLbl, TweenInfo.new(0.3), {TextTransparency = 1}),
		}
		for _, tw in ipairs(toastTweens) do tw:Play() end
		task.delay(0.3, function() if toastTok == my then toastFrame.Visible = false end end)
	end)
end
end

-- sekmeler (kaydırılabilir şerit)
local Bar
local TAB_ICONS = {"🎵", "📁", "😂", "📋", "🆔", "⚠", "💬", "⚙", "❓"}
local TAB_KEYS = {"t_songs", "t_lists", "t_troll", "t_queue", "t_id", "t_broken", "t_chat", "t_settings", "t_help"}
local NTABS = #TAB_KEYS
local pages, tabBtns = {}, {}
local updateLoop
local TabStrip = trackScroll(N("ScrollingFrame", {
	Size = UDim2.new(1, -12, 0, 30), Position = UDim2.fromOffset(6, 48), BackgroundTransparency = 1, BorderSizePixel = 0,
	ScrollBarThickness = 0, ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.new(),
	AutomaticCanvasSize = Enum.AutomaticSize.X,
}, Main))
N("UIListLayout", {FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, TabStrip)
local function paintTabs()
	for k, b in ipairs(tabBtns) do setC(b, (k == S.tab) and TH.acc or Color3.fromRGB(34, 34, 52)) end
end
local function showTab(i)
	saveScrolls()
	S.tab = i
	for k, p in ipairs(pages) do
		p.Visible = (k == i)
		if k == i then
			p.Position = UDim2.new(0, 28, 0, 82)
			TS:Create(p, TweenInfo.new(0.22, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0, 10, 0, 82)}):Play()
		end
	end
	paintTabs()
	if Bar then Bar.Visible = (i <= 4) end
	if updateLoop then updateLoop() end
	savedScroll[TabStrip] = nil
	restoreScrolls()
	if tabBtns[i] then
		local b = tabBtns[i]
		local x = b.AbsolutePosition.X - TabStrip.AbsolutePosition.X + TabStrip.CanvasPosition.X
		TabStrip.CanvasPosition = Vector2.new(math.max(0, x - 60), 0)
	end
end
for i = 1, NTABS do
	local b = Btn(TabStrip, "", UDim2.fromOffset(94, 28), nil, function() showTab(i); save() end)
	b.LayoutOrder = i
	scaleText(b, 12)
	onLang(function() b.Text = TAB_ICONS[i] .. " " .. T(TAB_KEYS[i]) end)
	tabBtns[i] = b
	pages[i] = N("Frame", {Size = UDim2.new(1, -20, 0, 250), Position = UDim2.new(0, 10, 0, 82), BackgroundTransparency = 1, Visible = false, ClipsDescendants = true}, Main)
end
themeHooks[#themeHooks + 1] = paintTabs
label(Main, "X Music Player • by XTurkX+Rip", UDim2.new(1, 0, 0, 20), UDim2.new(0, 0, 1, -22), 11, Color3.fromRGB(150, 150, 180), nil, Enum.TextXAlignment.Center)

---------------------------------------------------------------- şarkı verisi (dil önceliği, kategori, yinelenen kontrolü)
local songCache, trollCache
local function invalidate() songCache, trollCache = nil, nil end
local function catOf(name)
	local n = name:lower()
	for _, w in ipairs({"phonk", "funk", "boomcore", "reggaeton", "perreo", "dembow"}) do if n:find(w, 1, true) then return "Phonk" end end
	for _, w in ipairs({"lo-fi", "jazz", "piano", "rain", "serenity", "chill", "sunset", "nocturne", "claire", "moonlight", "sonata", "sad", "lullaby", "dream", "calm", "soft", "violin", "relax", "cumbia", "bolero"}) do
		if n:find(w, 1, true) then return "Chill" end
	end
	for _, w in ipairs({"cucaracha", "tacos", "skibidi", "baby shark", "rick", "squid", "mii ", "windows", "wii", "cantina", "meme", "brainrot", "troll"}) do
		if n:find(w, 1, true) then return "Meme" end
	end
	if name:find(" %- ") then return "Pop" end
	return "Upbeat"
end
local function allSongs()
	if songCache then return songCache end
	local L, seen = {}, {}
	local function add(s)
		local k = tostring(s[2])
		if not seen[k] and not S.removed[k] then seen[k] = true; L[#L + 1] = {s[1], s[2]} end
	end
	for _, s in ipairs(LANG_SONGS[S.lang] or {}) do add(s) end          -- menü dilindeki şarkılar önce
	local first = LANG_FIRST[S.lang]
	if first then for _, s in ipairs(SONGS) do if first[tostring(s[2])] then add(s) end end end
	for _, s in ipairs(SONGS) do add(s) end
	for _, s in ipairs(S.custom) do add(s) end
	songCache = L
	return L
end
local function trollList()
	if trollCache then return trollCache end
	local L = {}
	for _, s in ipairs(TROLL) do if not S.removed[tostring(s[2])] then L[#L + 1] = s end end
	trollCache = L
	return L
end
local function knownIds()
	local set = {}
	for _, s in ipairs(SONGS) do set[tostring(s[2])] = true end
	for _, s in ipairs(TROLL) do set[tostring(s[2])] = true end
	for _, l in pairs(LANG_SONGS) do for _, s in ipairs(l) do set[tostring(s[2])] = true end end
	for _, s in ipairs(S.custom) do set[tostring(s[2])] = true end
	return set
end
local function isBad(id) return S.bad[tostring(id)] end
local function stat(id)
	local k = tostring(id)
	local t = S.stats[k]
	if not t then t = {p = 0, s = 0}; S.stats[k] = t end
	return t
end

---------------------------------------------------------------- ses motoru (iki Sound arasında yumuşak geçiş)
local snd
local kbMuted = false
local allSnds = {}
local cur, curKind, lastTok, failStreak = 0, "music", nil, 0
local baseKind, baseCur
local adhoc, adhocList = {}, false
local nowLbl, playBtn, progFill, onSongChanged, refreshQueue, refreshIds, refreshBroken, refreshLists, refreshMini, songsTab, trollTab
local playIndex, nextSong
local Mini, miniFill

local function newSound()
	local s = N("Sound", {Name = "XMP_Main", Volume = S.vol})
	s:SetAttribute("XMP", true)
	s.Parent = SoundService
	local fx = N("EqualizerSoundEffect", {}, s)
	fx.LowGain, fx.MidGain, fx.HighGain = S.eq.low, S.eq.mid, S.eq.high
	allSnds[s] = fx
	s.Ended:Connect(function() if s == snd then nextSong(true) end end)
	s.Played:Connect(function() if s == snd then updateLoop() end end)
	s.Paused:Connect(function() if s == snd then updateLoop() end end)
	s.Resumed:Connect(function() if s == snd then updateLoop() end end)
	s.Stopped:Connect(function() if s == snd then updateLoop() end end)
	return s
end
snd = newSound()
local function applyEq()
	for s, fx in pairs(allSnds) do
		if s.Parent then fx.LowGain, fx.MidGain, fx.HighGain = S.eq.low, S.eq.mid, S.eq.high end
	end
end
local function listOf(kind)
	if kind == "troll" then return trollList() elseif kind == "adhoc" then return adhoc end
	return allSongs()
end

local function addHistory(s)
	local h = S.hist
	if h[1] and tostring(h[1][2]) == tostring(s[2]) then return end
	table.insert(h, 1, {s[1], s[2]})
	while #h > 50 do table.remove(h) end
	save()
	if refreshQueue then refreshQueue() end
end
local function enqueue(s, silent)
	S.queue[#S.queue + 1] = {s[1], s[2]}
	save()
	if not silent then toast(T("n_queued", s[1]), "ok") end
	if refreshQueue then refreshQueue() end
end
local function playEntry(s, fade)
	adhoc, adhocList = {{s[1], s[2]}}, false
	playIndex(1, "adhoc", fade)
end
local function playItems(items, startIdx)
	adhoc, adhocList = {}, true
	for _, it in ipairs(items) do adhoc[#adhoc + 1] = {it[1], it[2]} end
	playIndex(startIdx or 1, "adhoc")
end

-- çalmayan ID'yi tespit et (ses çalmadan yükleme testi)
local function probe(id)
	local s = N("Sound", {SoundId = "rbxassetid://" .. tostring(id), Volume = 0, Name = "XMP_Probe"})
	s:SetAttribute("XMP", true)
	s.Parent = SoundService
	local status
	task.spawn(function() pcall(function() ContentProvider:PreloadAsync({s}, function(_, st) status = st end) end) end)
	local t0, ok = os.clock(), false
	while os.clock() - t0 < 10 do
		if s.IsLoaded and s.TimeLength > 0 then ok = true; break end
		if status then
			local st = tostring(status)
			if st:find("Failure") or st:find("TimedOut") then break end
		end
		task.wait(0.1)
	end
	s:Destroy()
	return ok
end
local function mark(id, ok)
	local k = tostring(id)
	if ok then S.ok[k] = true; S.bad[k] = nil else S.bad[k] = true; S.ok[k] = nil end
end
local testing = false -- çalışan testin kimliği (false = test yok)
local function runTest(list, progress, finish)
	if testing then testing = false; return end
	local run = {}
	testing = run
	task.spawn(function()
		local total, idx, done, broken, alive = #list, 0, 0, 0, 3
		for _ = 1, 3 do -- aynı anda 3 istek: HTTP 429 riskini azaltır
			task.spawn(function()
				while testing == run do
					idx += 1
					local s = list[idx]
					if not s then break end
					local ok = probe(s[2])
					mark(s[2], ok)
					if not ok then broken += 1 end
					done += 1
					if testing == run then progress(done, total) end
					task.wait(0.2)
				end
				alive -= 1
			end)
		end
		while alive > 0 do task.wait(0.2) end
		if testing and testing ~= run then return end -- yeni bir test başlamış
		local stopped = testing ~= run
		testing = false
		if not Gui.Parent then return end
		save()
		finish(broken, done, total, stopped)
	end)
end

local function fadeWatcher(tok, s)
	while lastTok == tok and snd == s do
		local len, pos = s.TimeLength, s.TimePosition
		if s.IsPlaying and S.fade > 0 and len > S.fade * 2 and (len - pos) <= S.fade then
			nextSong(true, true)
			return
		end
		task.wait(0.25)
	end
end

local function refreshLists_()
	if songsTab then songsTab.refresh(true) end
	if trollTab then trollTab.refresh(true) end
	if refreshIds then refreshIds(true) end
	if refreshBroken then refreshBroken() end
end

local function watchLoad(tok, s)
	local status
	local mySnd = snd
	task.spawn(function() pcall(function() ContentProvider:PreloadAsync({mySnd}, function(_, st) status = st end) end) end)
	local t0, failed = os.clock(), false
	while lastTok == tok and os.clock() - t0 < 10 do
		if mySnd.IsLoaded and mySnd.TimeLength > 0 then
			failStreak = 0
			if S.bad[tostring(s[2])] then S.bad[tostring(s[2])] = nil; refreshLists_() end
			S.ok[tostring(s[2])] = true
			stat(s[2]).p += 1
			addHistory(s)
			if S.fade > 0 then task.spawn(fadeWatcher, tok, mySnd) end
			return
		end
		if status then
			local st = tostring(status)
			if st:find("Failure") then failed = true; break end
			if st:find("TimedOut") then break end
		end
		task.wait(0.15)
	end
	if lastTok ~= tok then return end
	if failed then mark(s[2], false) end
	failStreak += 1
	nowLbl.Text = "⚠ " .. s[1]
	toast(T("e_fail", s[1]) .. "\n" .. T("e_reason"), "err")
	save()
	refreshLists_()
	if failStreak >= 5 then
		failStreak = 0
		mySnd:Stop(); playBtn.Text = "▶"
		toast(T("e_allfail"), "err")
		return
	end
	task.wait(1.5)
	if lastTok == tok then nextSong(true) end
end

function playIndex(i, kind, fade)
	kind = kind or curKind
	local L = listOf(kind); if #L == 0 then return end
	curKind = kind
	cur = ((i - 1) % #L) + 1
	local s = L[cur]
	if kind ~= "adhoc" then baseKind, baseCur = kind, cur end
	if fade and S.fade > 0 then
		local old, dur = snd, math.max(0.5, S.fade)
		snd = newSound(); snd.Volume = 0
		TS:Create(snd, TweenInfo.new(dur), {Volume = kbMuted and 0 or S.vol}):Play()
		TS:Create(old, TweenInfo.new(dur), {Volume = 0}):Play()
		task.delay(dur + 0.2, function() pcall(function() old:Stop(); allSnds[old] = nil; old:Destroy() end) end)
	else
		snd:Stop()
	end
	snd.SoundId = "rbxassetid://" .. tostring(s[2])
	snd.TimePosition = 0
	snd:Play()
	nowLbl.Text = ((kind == "troll") and "😂 " or "♪ ") .. s[1]
	playBtn.Text = "⏸"
	if songsTab then songsTab.highlight() end
	if trollTab then trollTab.highlight() end
	if onSongChanged then onSongChanged() end
	if refreshMini then refreshMini() end
	local tok = {}; lastTok = tok
	task.spawn(watchLoad, tok, s)
	updateLoop()
end

function nextSong(auto, fade)
	if #S.queue > 0 then
		local it = table.remove(S.queue, 1)
		save()
		if refreshQueue then refreshQueue() end
		playEntry(it, fade)
		return
	end
	local kind, idx = curKind, cur
	if kind == "adhoc" then
		if adhocList then
			local nxt = idx + 1
			if nxt > #adhoc then
				if S.loop then nxt = 1
				elseif fade then return -- son şarkı kesilmesin
				else snd:Stop(); playBtn.Text = "▶"; updateLoop(); return end
			end
			playIndex(nxt, "adhoc", fade)
			return
		end
		kind, idx = baseKind or "music", baseCur or 0
	end
	local L = listOf(kind); if #L == 0 then return end
	local nxt = S.shuffle and math.random(1, #L) or (idx + 1)
	if not S.loop and not S.shuffle and nxt > #L then
		if fade then return end -- son şarkı kesilmesin
		snd:Stop(); playBtn.Text = "▶"; updateLoop(); return
	end
	if S.opt.hidebad then
		for _ = 1, #L do
			local s = L[((nxt - 1) % #L) + 1]
			if not isBad(s[2]) then break end
			nxt += 1
		end
	end
	playIndex(nxt, kind, fade)
end
local function countSkip()
	local s = listOf(curKind)[cur]
	if s and snd.IsPlaying and snd.TimeLength > 0 and snd.TimePosition / snd.TimeLength < 0.8 then stat(s[2]).s += 1; save() end
end
local function userNext() countSkip(); nextSong(false) end
local function userPrev()
	countSkip()
	if curKind == "adhoc" and not adhocList then
		snd.TimePosition = 0
		if not snd.IsPlaying then snd:Play(); playBtn.Text = "⏸"; updateLoop() end
	else
		playIndex(cur - 1)
	end
end
local function togglePlay()
	if snd.IsPlaying then snd:Pause(); playBtn.Text = "▶"
	elseif cur == 0 or snd.TimePosition == 0 then playIndex(math.max(cur, 1))
	else snd:Resume(); playBtn.Text = "⏸" end
	updateLoop()
	if refreshMini then refreshMini() end
end

local setMuteOthers
do
-- şarkı hariç tüm sesleri kapat (yoklama yok: her ses kendi Volume değişimini dinler)
local muted = setmetatable({}, {__mode = "k"})
local descConn
local function muteOne(o)
	if o:IsA("Sound") and not o:GetAttribute("XMP") and not muted[o] then
		local rec = {orig = o.Volume}
		muted[o] = rec
		o.Volume = 0
		rec.conn = o:GetPropertyChangedSignal("Volume"):Connect(function()
			if o.Volume ~= 0 then rec.orig = o.Volume; o.Volume = 0 end
		end)
	end
end
function setMuteOthers(on)
	S.muteOthers = on
	muteBtn.Text = on and "🔇" or "🔊"
	if on then
		for _, o in ipairs(game:GetDescendants()) do pcall(muteOne, o) end
		if not descConn then descConn = game.DescendantAdded:Connect(function(o) pcall(muteOne, o) end) end
	else
		if descConn then descConn:Disconnect(); descConn = nil end
		for o, rec in pairs(muted) do pcall(function() rec.conn:Disconnect(); o.Volume = rec.orig end) end
		table.clear(muted)
	end
	save()
end
muteBtn.MouseButton1Click:Connect(function() setMuteOthers(not S.muteOthers) end)
end

---------------------------------------------------------------- satır yardımcısı (Queue / ID / Broken / Lists)
local function addRow(par, n, text, specs, sub)
	local row = N("Frame", {Size = UDim2.new(1, -8, 0, 38), BackgroundColor3 = Color3.fromRGB(30, 30, 48), BorderSizePixel = 0, LayoutOrder = n}, par)
	round(row, 8)
	local w = #specs * 32 + 8
	label(row, text, UDim2.new(1, -w - 8, 0, sub and 16 or 38), UDim2.fromOffset(8, sub and 3 or 0), 12)
	local box
	if sub then
		box = N("TextBox", {Text = tostring(sub), TextEditable = false, ClearTextOnFocus = false, Size = UDim2.new(1, -w - 8, 0, 14),
			Position = UDim2.fromOffset(8, 20), BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(170, 190, 255),
			Font = Enum.Font.Code, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left}, row)
	end
	local count = #specs
	for k, sp in ipairs(specs) do
		Btn(row, sp[1], UDim2.fromOffset(28, 28), UDim2.new(1, -(count - k + 1) * 32 - 2, 0, 5), function() sp[2](box) end)
	end
	return row, box
end
local function emptyMsg(par, key)
	label(par, T(key), UDim2.new(1, 0, 0, 40), nil, 12, Color3.fromRGB(180, 180, 200))
end
local function newList(par, size, pos)
	local sf = trackScroll(N("ScrollingFrame", {
		Size = size, Position = pos, BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 4, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, par))
	R(sf, "ScrollBarImageColor3", "acc")
	N("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder}, sf)
	return sf
end
local function clearKids(sf)
	for _, c in ipairs(sf:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
	for i = #reg, 1, -1 do
		local o = reg[i][1]
		if not o.Parent then regSet[o] = nil; table.remove(reg, i) end
	end
end

local clip = setclipboard or toclipboard or (syn and syn.write_clipboard)
local function copyText(txt, box, msg)
	if clip then pcall(clip, tostring(txt)); toast(msg or T("n_copied", tostring(txt)), "ok")
	else if box then pcall(function() box:CaptureFocus() end) end; toast(T("n_nocopy"), "info") end
end

local Picker, Detail, choosePlaylist, addToPlaylist, showDetail
do
---------------------------------------------------------------- çalma listesi seçici + şarkı detay paneli
Picker = N("Frame", {Size = UDim2.new(0, 260, 0, 190), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	BackgroundColor3 = Color3.fromRGB(24, 24, 38), BorderSizePixel = 0, Visible = false, ZIndex = 50}, Main)
round(Picker, 12); N("UIStroke", {Thickness = 1.5, Color = Color3.fromRGB(120, 120, 160), Transparency = 0.4}, Picker)
local pickTitle = label(Picker, "", UDim2.new(1, -44, 0, 26), UDim2.fromOffset(12, 6), 14, nil, Enum.Font.GothamBold); pickTitle.ZIndex = 51
onLang(function() pickTitle.Text = "📁 " .. T("l_addtolist") end)
local pickList = newList(Picker, UDim2.new(1, -16, 1, -42), UDim2.fromOffset(8, 34))
Btn(Picker, "✕", UDim2.fromOffset(28, 26), UDim2.new(1, -36, 0, 5), function() Picker.Visible = false end).ZIndex = 52
local pickCb
function choosePlaylist(cb)
	if #S.playlists == 0 then toast(T("l_nolists"), "info"); return end
	pickCb = cb
	clearKids(pickList)
	for i, pl in ipairs(S.playlists) do
		local b = Btn(pickList, pl.name .. " (" .. #pl.items .. ")", UDim2.new(1, -8, 0, 32), nil, function()
			Picker.Visible = false
			if pickCb then pickCb(i) end
		end, "acc")
		b.LayoutOrder = i; b.ZIndex = 52; b.TextXAlignment = Enum.TextXAlignment.Left
	end
	Picker.Visible = true
	lightPass(Picker)
end
function addToPlaylist(pi, s)
	local pl = S.playlists[pi]; if not pl then return false end
	for _, it in ipairs(pl.items) do if tostring(it[2]) == tostring(s[2]) then return false end end
	pl.items[#pl.items + 1] = {s[1], s[2]}
	save()
	return true
end

Detail = N("Frame", {Size = UDim2.new(0, 320, 0, 214), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
	BackgroundColor3 = Color3.fromRGB(24, 24, 38), BorderSizePixel = 0, Visible = false, ZIndex = 50}, Main)
round(Detail, 12); N("UIStroke", {Thickness = 1.5, Color = Color3.fromRGB(120, 120, 160), Transparency = 0.4}, Detail)
local dName = label(Detail, "", UDim2.new(1, -52, 0, 24), UDim2.fromOffset(12, 8), 15, nil, Enum.Font.GothamBold); dName.ZIndex = 51
local dId = N("TextBox", {Text = "", TextEditable = false, ClearTextOnFocus = false, Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(12, 34),
	BackgroundTransparency = 1, TextColor3 = Color3.fromRGB(170, 190, 255), Font = Enum.Font.Code, TextSize = 14, TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 51}, Detail)
local dStat = label(Detail, "", UDim2.new(1, -24, 0, 18), UDim2.fromOffset(12, 58), 12); dStat.ZIndex = 51
local dNums = label(Detail, "", UDim2.new(1, -24, 0, 18), UDim2.fromOffset(12, 78), 12, Color3.fromRGB(190, 190, 215)); dNums.ZIndex = 51
local dGrid = N("Frame", {Size = UDim2.new(1, -24, 0, 100), Position = UDim2.fromOffset(12, 104), BackgroundTransparency = 1, ZIndex = 51}, Detail)
N("UIGridLayout", {CellSize = UDim2.new(0.25, -6, 0, 30), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder}, dGrid)
Btn(Detail, "✕", UDim2.fromOffset(28, 26), UDim2.new(1, -36, 0, 6), function() Detail.Visible = false end).ZIndex = 52
local dCur, dKind, dIdx
local function dRefresh()
	local s = dCur; if not s then return end
	local k = tostring(s[2])
	dName.Text = s[1]; dId.Text = k
	local st = S.bad[k] and ("⚠ " .. T("s_broken")) or (S.ok[k] and ("✔ " .. T("s_ok")) or ("… " .. T("s_untested")))
	dStat.Text = T("l_status") .. ": " .. st
	local ss = S.stats[k] or {p = 0, s = 0}
	dNums.Text = T("l_plays") .. ": " .. ss.p .. " " .. T("l_skips") .. ": " .. ss.s .. " " .. (S.fav[k] and "★" or "☆")
end
local function dBtn(i, key, prefix, fn)
	local b = LBtn(dGrid, key, UDim2.new(), nil, fn, nil, prefix)
	b.LayoutOrder = i; b.ZIndex = 52; scaleText(b, 11)
	return b
end
dBtn(1, "b_play", "▶ ", function() if dKind and dIdx then Detail.Visible = false; playIndex(dIdx, dKind) elseif dCur then Detail.Visible = false; playEntry(dCur) end end)
dBtn(2, "b_queuesel", "➕ ", function() if dCur then enqueue(dCur) end end)
local dFav = N("TextButton", {Text = "★", Size = UDim2.new(), BackgroundColor3 = Color3.fromRGB(42, 42, 64), TextColor3 = Color3.fromRGB(255, 210, 70), Font = Enum.Font.GothamBold, TextSize = 18,
	BorderSizePixel = 0, LayoutOrder = 3, ZIndex = 52}, dGrid)
round(dFav, 8)
dFav.MouseButton1Click:Connect(function()
	click()
	if dCur then local k = tostring(dCur[2]); S.fav[k] = (not S.fav[k]) or nil; save(); dRefresh(); refreshLists_() end
end)
dBtn(4, "l_addtolist", "📁 ", function()
	local s = dCur
	if s then choosePlaylist(function(pi) toast(addToPlaylist(pi, s) and T("n_listadded", S.playlists[pi].name) or T("n_dupes", 1), "ok"); if refreshLists then refreshLists() end end) end
end)
dBtn(5, "b_share", "📤 ", function() if dCur then copyText(dCur[1] .. "|" .. dCur[2], dId, T("n_shared")) end end)
dBtn(6, "b_testone", "🧪 ", function()
	local s = dCur; if not s then return end
	dStat.Text = T("l_status") .. ": …"
	task.spawn(function()
		local ok = probe(s[2]); mark(s[2], ok); save()
		if dCur == s then dRefresh() end
		refreshLists_()
	end)
end)
dBtn(7, "b_copy", "📋 ", function() if dCur then copyText(dCur[2], dId) end end)
function showDetail(s, kind, idx)
	dCur, dKind, dIdx = s, kind, idx
	dRefresh()
	Detail.Visible = true
	lightPass(Detail)
end
end

do
---------------------------------------------------------------- şarkı listesi sekmesi (Songs ve Troll için ortak): kategori, çoklu seçim, detay
local CATS = {"All", "Upbeat", "Chill", "Pop", "Phonk", "Meme"}
local function makeListTab(page, kind)
	local T_ = {rows = {}}
	local isTroll = kind == "troll"
	local function getList() return isTroll and trollList() or allSongs() end
	local reserve = 32 + 4 + 32 + 4 + (isTroll and 0 or 64)
	local search = N("TextBox", {
		Text = "", Size = UDim2.new(1, -reserve, 0, 30), BackgroundColor3 = Color3.fromRGB(30, 30, 48), TextColor3 = Color3.new(1, 1, 1),
		PlaceholderColor3 = Color3.fromRGB(130, 130, 160), Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false, BorderSizePixel = 0,
	}, page); round(search, 8)
	PH(search, isTroll and "s_troll" or "s_song")
	local favOnly, shown, catIdx, selecting = false, 40, 1, false
	local sel, selCount = {}, 0
	local strip, stripLbl
	local function updateStrip()
		if strip then strip.Visible = selecting and selCount > 0 end
		if stripLbl then stripLbl.Text = T("l_selected", selCount) end
	end
	Btn(page, "☆", UDim2.fromOffset(32, 30), UDim2.new(1, -32, 0, 0), function(b)
		favOnly = not favOnly; b.Text = favOnly and "★" or "☆"; shown = 40; T_.refresh()
	end)
	local selBtn = Btn(page, "☑", UDim2.fromOffset(32, 30), UDim2.new(1, -68, 0, 0), function(b)
		selecting = not selecting
		sel, selCount = {}, 0
		setC(b, selecting and TH.acc or Color3.fromRGB(42, 42, 64))
		T_.refresh(true); updateStrip()
	end)
	if not isTroll then
		local catBtn = Btn(page, "", UDim2.fromOffset(60, 30), UDim2.new(1, -132, 0, 0), function()
			catIdx = catIdx % #CATS + 1; shown = 40; T_.refreshCat(); T_.refresh()
		end)
		scaleText(catBtn, 12)
		function T_.refreshCat() catBtn.Text = "🏷 " .. (catIdx == 1 and T("c_all") or CATS[catIdx]) end
		onLang(function() T_.refreshCat() end)
	end
	local List = newList(page, UDim2.new(1, 0, 0, 152), UDim2.new(0, 0, 0, 36))

	-- seçim eylem şeridi
	strip = N("Frame", {Size = UDim2.new(1, -8, 0, 34), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 0, 186),
		BackgroundColor3 = Color3.fromRGB(24, 24, 38), BorderSizePixel = 0, Visible = false, ZIndex = 20}, page)
	round(strip, 8)
	stripLbl = label(strip, "", UDim2.new(0.34, 0, 1, 0), UDim2.fromOffset(8, 0), 12); stripLbl.ZIndex = 21
	local function selectedItems()
		local out, seen = {}, {}
		for _, s in ipairs(getList()) do
			local key = tostring(s[2])
			if sel[key] and not seen[key] then seen[key] = true; out[#out + 1] = s end
		end
		return out
	end
	local b1 = LBtn(strip, "b_queuesel", UDim2.new(0.34, -4, 0, 26), UDim2.new(0.34, 0, 0, 4), function()
		local items = selectedItems()
		for _, s in ipairs(items) do enqueue(s, true) end
		toast(T("n_queuedn", #items), "ok")
		sel, selCount = {}, 0; T_.refresh(true); updateStrip()
	end, "acc", "➕ ")
	local b2 = LBtn(strip, "l_addtolist", UDim2.new(0.24, -4, 0, 26), UDim2.new(0.68, 0, 0, 4), function()
		local items = selectedItems()
		choosePlaylist(function(pi)
			local added, dup = 0, 0
			for _, s in ipairs(items) do if addToPlaylist(pi, s) then added += 1 else dup += 1 end end
			toast(T("n_listadded", S.playlists[pi].name) .. (dup > 0 and (" (" .. T("n_dupes", dup) .. ")") or ""), "ok")
			sel, selCount = {}, 0; T_.refresh(true); updateStrip()
			if refreshLists then refreshLists() end
		end)
	end, "acc", "📁 ")
	Btn(strip, "✕", UDim2.new(0.08, 0, 0, 26), UDim2.new(0.92, 0, 0, 4), function()
		selecting, sel, selCount = false, {}, 0
		setC(selBtn, Color3.fromRGB(42, 42, 64)); T_.refresh(true); updateStrip()
	end)
	for _, b in ipairs({b1, b2}) do b.ZIndex = 21; scaleText(b, 11) end

	function T_.highlight()
		for idx, row in pairs(T_.rows) do
			setC(row, (curKind == kind and idx == cur) and TH.acc or Color3.fromRGB(30, 30, 48))
		end
	end
	function T_.refresh(keep)
		local pos = List.CanvasPosition
		clearKids(List)
		T_.rows = {}
		local L, q, n = getList(), search.Text:lower(), 0
		if #L == 0 then emptyMsg(List, "l_list_empty") end
		for idx, s in ipairs(L) do
			local key = tostring(s[2])
			local bad = S.bad[key]
			local catOk = isTroll or catIdx == 1 or catOf(s[1]) == CATS[catIdx]
			if catOk and (not favOnly or S.fav[key]) and not (bad and S.opt.hidebad) and (q == "" or s[1]:lower():find(q, 1, true) or key:find(q, 1, true)) then
				n += 1
				if n > shown then
					Btn(List, T("b_more", #L - shown), UDim2.new(1, -8, 0, 32), nil, function() shown += 40; T_.refresh(true) end, "acc").LayoutOrder = n
					break
				end
				local row = N("TextButton", {
					Text = "", Size = UDim2.new(1, -8, 0, 40), BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = n,
					BackgroundColor3 = Color3.fromRGB(30, 30, 48),
				}, List); round(row, 8)
				T_.rows[idx] = row
				local x = 8
				if S.opt.thumbs then
					local img = N("ImageLabel", {
						Size = UDim2.fromOffset(32, 32), Position = UDim2.fromOffset(4, 4), BackgroundColor3 = Color3.fromRGB(20, 20, 30),
						Image = "rbxthumb://type=Asset&id=" .. key .. "&w=150&h=150", BorderSizePixel = 0,
					}, row); round(img, 6)
					x = 42
				end
				local mark_ = selecting and (sel[key] and "☑ " or "☐ ") or ""
				label(row, mark_ .. (bad and "⚠ " or "") .. s[1], UDim2.new(1, -x - 96, 1, 0), UDim2.fromOffset(x, 0), 13, bad and Color3.fromRGB(255, 150, 150) or nil)
				local function small(txt, xo, w, fn, col)
					local b = N("TextButton", {Text = txt, Size = UDim2.fromOffset(w, 32), Position = UDim2.new(1, xo, 0, 4), BackgroundTransparency = 1,
						TextColor3 = col or Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 15}, row)
					b.MouseButton1Click:Connect(function() click(); fn(b) end)
					return b
				end
				small("ⓘ", -94, 26, function() showDetail(s, kind, idx) end)
				small("➕", -68, 26, function() enqueue(s) end)
				small(S.fav[key] and "★" or "☆", -40, 32, function(b)
					S.fav[key] = (not S.fav[key]) or nil
					b.Text = S.fav[key] and "★" or "☆"
					save()
					if favOnly then T_.refresh(true) end
				end, Color3.fromRGB(255, 210, 70))
				row.MouseButton1Click:Connect(function()
					click()
					if selecting then
						if sel[key] then sel[key] = nil; selCount -= 1 else sel[key] = s; selCount += 1 end
						T_.refresh(true); updateStrip()
					else
						playIndex(idx, kind)
					end
				end)
			end
		end
		T_.highlight()
		if keep then setCanvas(List, pos) end
		if S.light or S.font ~= "GothamMedium" then lightPass(List) end
	end
	search:GetPropertyChangedSignal("Text"):Connect(debounce(function() shown = 40; T_.refresh() end, 0.25))
	return T_
end
songsTab = makeListTab(pages[1], "music")
trollTab = makeListTab(pages[3], "troll")
end

local resetViz, loopConn
do
---------------------------------------------------------------- oynatıcı çubuğu + görselleştirici modları
Bar = N("Frame", {Size = UDim2.new(1, -20, 0, 58), Position = UDim2.new(0, 10, 0, 274), BorderSizePixel = 0}, Main)
round(Bar, 10); R(Bar, "BackgroundColor3", "bg2")
local prog = N("Frame", {Size = UDim2.new(1, -16, 0, 4), Position = UDim2.new(0, 8, 0, 6), BackgroundColor3 = Color3.fromRGB(60, 60, 85), BorderSizePixel = 0}, Bar); round(prog, 2)
progFill = N("Frame", {Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0}, prog); round(progFill, 2); R(progFill, "BackgroundColor3", "acc")
nowLbl = label(Bar, "", UDim2.new(1, -118, 0, 16), UDim2.fromOffset(8, 12), 12, Color3.fromRGB(220, 220, 240))
onLang(function() if cur == 0 then nowLbl.Text = T("l_pick") end end)

local VIZ_N = 16
local vizPool = {}
local vizArea = N("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.fromOffset(96, 28), Position = UDim2.new(1, -104, 0, 8), AutoButtonColor = false}, Bar)
for i = 1, VIZ_N do
	local f = N("Frame", {Size = UDim2.fromOffset(3, 3), AnchorPoint = Vector2.new(0.5, 1), BorderSizePixel = 0, Visible = false}, vizArea)
	round(f, 2); R(f, "BackgroundColor3", "acc"); vizPool[i] = f
end
function resetViz()
	for i, f in ipairs(vizPool) do
		if S.opt.viz and S.vizMode == 1 then
			f.Visible = true; f.AnchorPoint = Vector2.new(0.5, 1); f.Size = UDim2.fromOffset(3, 2); f.Position = UDim2.fromOffset(4 + (i - 1) * 5.7, 26)
		else
			f.Visible = false
		end
	end
end
local function drawViz(lv, t)
	local mode = S.vizMode
	for i, f in ipairs(vizPool) do
		if mode == 1 then       -- çubuklar
			f.Visible = true; f.AnchorPoint = Vector2.new(0.5, 1)
			f.Size = UDim2.fromOffset(3, 2 + 22 * lv * (0.55 + 0.45 * math.abs(math.sin(t * (2.2 + i * 0.35) + i))))
			f.Position = UDim2.fromOffset(4 + (i - 1) * 5.7, 26)
		elseif mode == 2 then   -- dalga
			f.Visible = true; f.AnchorPoint = Vector2.new(0.5, 0.5); f.Size = UDim2.fromOffset(3, 3)
			f.Position = UDim2.fromOffset(4 + (i - 1) * 5.7, 14 + math.sin(t * 6 + i * 0.6) * 11 * lv)
		elseif mode == 3 then   -- daire
			f.Visible = true; f.AnchorPoint = Vector2.new(0.5, 0.5); f.Size = UDim2.fromOffset(3, 3)
			local a = i / VIZ_N * math.pi * 2 + t * 1.5
			local r = 5 + 10 * lv * (0.7 + 0.3 * math.sin(t * 5 + i))
			f.Position = UDim2.fromOffset(48 + math.cos(a) * r, 14 + math.sin(a) * r * 0.9)
		else                    -- parçacıklar
			f.Visible = lv > 0.04; f.AnchorPoint = Vector2.new(0.5, 0.5)
			local sz = 2 + (i % 3)
			f.Size = UDim2.fromOffset(sz, sz)
			f.Position = UDim2.fromOffset(6 + ((i * 37) % 86), 26 - ((t * (0.6 + (i % 5) * 0.15) + i * 0.37) % 1) * 24)
		end
	end
end
vizArea.MouseButton1Click:Connect(function() S.vizMode = S.vizMode % 4 + 1; resetViz(); save() end)
resetViz()

local bx = 8
local function barBtn(text, cb, w)
	local b = Btn(Bar, text, UDim2.fromOffset(w or 38, 26), UDim2.fromOffset(bx, 29), cb); bx += (w or 38) + 6; return b
end
barBtn("⏮", userPrev)
playBtn = barBtn("▶", togglePlay, 46)
barBtn("⏭", userNext)
local shufBtn = barBtn("🔀", function() S.shuffle = not S.shuffle; save(); for _, f in ipairs(themeHooks) do pcall(f) end end)
local loopBtn = barBtn("🔁", function() S.loop = not S.loop; save(); for _, f in ipairs(themeHooks) do pcall(f) end end)
themeHooks[#themeHooks + 1] = function()
	setC(shufBtn, S.shuffle and TH.acc or Color3.fromRGB(42, 42, 64))
	setC(loopBtn, S.loop and TH.acc or Color3.fromRGB(42, 42, 64))
end

-- tek hafif döngü: yalnızca çalarken + (menü açık ve çubuk görünür ya da mini oynatıcı görünür) ~15 Hz
local accum = 0
local function loopStep(dt)
	accum += dt
	if accum < 0.066 then return end
	accum = 0
	local frac = snd.TimeLength > 0 and math.clamp(snd.TimePosition / snd.TimeLength, 0, 1) or 0
	if Main.Visible then progFill.Size = UDim2.new(frac, 0, 1, 0) end
	if Mini and Mini.Visible then miniFill.Size = UDim2.new(frac, 0, 1, 0) end
	if S.opt.viz and Main.Visible and Bar.Visible then drawViz(math.clamp(snd.PlaybackLoudness / 450, 0, 1), os.clock()) end
end
function updateLoop()
	if refreshMini then refreshMini() end
	local need = snd.IsPlaying and ((Main.Visible and Bar.Visible) or (Mini and Mini.Visible))
	if need and not loopConn then
		accum = 1
		loopConn = RS.Heartbeat:Connect(loopStep)
	elseif not need and loopConn then
		loopConn:Disconnect(); loopConn = nil
		resetViz()
	end
end
end

do
---------------------------------------------------------------- SEKME 2: çalma listeleri
local P2 = pages[2]
local plView
local plName = N("TextBox", {Text = "", Size = UDim2.new(1, -88, 0, 30), BackgroundColor3 = Color3.fromRGB(30, 30, 48), TextColor3 = Color3.new(1, 1, 1),
	PlaceholderColor3 = Color3.fromRGB(130, 130, 160), Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false, BorderSizePixel = 0}, P2)
round(plName, 8); PH(plName, "s_newlist")
local PList = newList(P2, UDim2.new(1, 0, 0, 154), UDim2.fromOffset(0, 36))
function refreshLists()
	local pos = PList.CanvasPosition
	clearKids(PList)
	if not plView or not S.playlists[plView] then
		plView = nil
		if #S.playlists == 0 then emptyMsg(PList, "l_nolists") end
		for i, pl in ipairs(S.playlists) do
			addRow(PList, i, "📁 " .. pl.name .. " (" .. #pl.items .. ")", {
				{"▶", function() if #pl.items > 0 then playItems(pl.items, 1) end end},
				{"▸", function() plView = i; refreshLists() end},
				{"🗑", function() table.remove(S.playlists, i); save(); refreshLists() end},
			})
		end
	else
		local pl = S.playlists[plView]
		local hdr = Btn(PList, "← " .. pl.name, UDim2.new(1, -8, 0, 30), nil, function() plView = nil; refreshLists() end, "acc")
		hdr.LayoutOrder = 0; hdr.TextXAlignment = Enum.TextXAlignment.Left
		if #pl.items == 0 then emptyMsg(PList, "l_list_empty") end
		for i, it in ipairs(pl.items) do
			addRow(PList, i, i .. ". " .. it[1], {
				{"▶", function() playItems(pl.items, i) end},
				{"➕", function() enqueue(it) end},
				{"✕", function() table.remove(pl.items, i); save(); refreshLists() end},
			})
		end
	end
	setCanvas(PList, pos)
	if S.light or S.font ~= "GothamMedium" then lightPass(PList) end
end
LBtn(P2, "b_create", UDim2.fromOffset(82, 30), UDim2.new(1, -82, 0, 0), function()
	local nm = plName.Text:gsub("^%s+", ""):gsub("%s+$", "")
	if nm == "" then return end
	local cut = utf8.offset(nm, 25) -- bayt değil karakter say (UTF-8)
	if cut then nm = nm:sub(1, cut - 1) end
	S.playlists[#S.playlists + 1] = {name = nm, items = {}}
	plName.Text = ""; plView = nil; save(); refreshLists()
end, "acc", "➕ ")
end

do
---------------------------------------------------------------- SEKME 4: kuyruk + geçmiş + en çok dinlenen
local P4 = pages[4]
local qView = "queue"
local qBtns = {}
local function qViewBtn(key, view, xs, w, prefix)
	local b = LBtn(P4, key, UDim2.new(w, -4, 0, 28), UDim2.new(xs, 0, 0, 0), function() qView = view; refreshQueue() end, nil, prefix)
	scaleText(b, 12); qBtns[view] = b
end
qViewBtn("l_queue", "queue", 0, 0.27, "")
qViewBtn("l_history", "hist", 0.27, 0.3, "")
qViewBtn("l_top", "top", 0.57, 0.24, "🔥 ")
local clr = LBtn(P4, "b_clear", UDim2.new(0.19, 0, 0, 28), UDim2.new(0.81, 0, 0, 0), function()
	if qView == "queue" then S.queue = {}; toast(T("n_queueclr"), "info")
	elseif qView == "hist" then S.hist = {}; toast(T("n_histclr"), "info")
	else S.stats = {}; toast(T("b_resetstats"), "info") end
	save(); refreshQueue()
end)
scaleText(clr, 12)
local QList = newList(P4, UDim2.new(1, 0, 0, 154), UDim2.fromOffset(0, 34))
function refreshQueue()
	local pos = QList.CanvasPosition
	clearKids(QList)
	for view, b in pairs(qBtns) do setC(b, (view == qView) and TH.acc or Color3.fromRGB(42, 42, 64)) end
	if qView == "queue" then
		if #S.queue == 0 then emptyMsg(QList, "l_queue_empty") end
		for i, it in ipairs(S.queue) do
			addRow(QList, i, i .. ". " .. it[1], {
				{"▲", function() if i > 1 then S.queue[i], S.queue[i - 1] = S.queue[i - 1], S.queue[i]; save(); refreshQueue() end end},
				{"▼", function() if i < #S.queue then S.queue[i], S.queue[i + 1] = S.queue[i + 1], S.queue[i]; save(); refreshQueue() end end},
				{"▶", function() table.remove(S.queue, i); save(); refreshQueue(); playEntry(it) end},
				{"✕", function() table.remove(S.queue, i); save(); refreshQueue() end},
			})
		end
	elseif qView == "hist" then
		if #S.hist == 0 then emptyMsg(QList, "l_hist_empty") end
		for i, it in ipairs(S.hist) do
			addRow(QList, i, it[1], {{"➕", function() enqueue(it) end}, {"▶", function() playEntry(it) end}})
		end
	else
		local names = {}
		for _, s in ipairs(allSongs()) do names[tostring(s[2])] = s[1] end
		for _, s in ipairs(trollList()) do names[tostring(s[2])] = s[1] end
		for _, it in ipairs(S.hist) do names[tostring(it[2])] = names[tostring(it[2])] or it[1] end
		local rows = {}
		for k, st in pairs(S.stats) do if st.p > 0 and names[k] then rows[#rows + 1] = {k = k, p = st.p, s = st.s} end end
		table.sort(rows, function(a, b) if a.p ~= b.p then return a.p > b.p end return a.s < b.s end)
		if #rows == 0 then emptyMsg(QList, "l_top_empty") end
		for i = 1, math.min(#rows, 30) do
			local r = rows[i]
			local it = {names[r.k], r.k}
			addRow(QList, i, i .. ". " .. it[1] .. " ▶" .. r.p .. " ⏭" .. r.s, {{"➕", function() enqueue(it) end}, {"▶", function() playEntry(it) end}})
		end
	end
	setCanvas(QList, pos)
	if S.light or S.font ~= "GothamMedium" then lightPass(QList) end
end
end

do
---------------------------------------------------------------- SEKME 5: ID'ler (müzik + troll)
local P5 = pages[5]
local idSearch = N("TextBox", {
	Text = "", Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = Color3.fromRGB(30, 30, 48), TextColor3 = Color3.new(1, 1, 1),
	PlaceholderColor3 = Color3.fromRGB(130, 130, 160), Font = Enum.Font.Gotham, TextSize = 13, ClearTextOnFocus = false, BorderSizePixel = 0,
}, P5); round(idSearch, 8); PH(idSearch, "s_id")
local card = N("Frame", {Size = UDim2.new(1, 0, 0, 46), Position = UDim2.fromOffset(0, 36), BorderSizePixel = 0}, P5)
round(card, 8); R(card, "BackgroundColor3", "acc")
local cardName = label(card, "", UDim2.new(1, -96, 0, 18), UDim2.fromOffset(8, 4), 13, nil, Enum.Font.GothamBold)
local cardId = N("TextBox", {
	Text = "", PlaceholderText = "ID", TextEditable = false, ClearTextOnFocus = false, Size = UDim2.new(1, -96, 0, 18), Position = UDim2.fromOffset(8, 24),
	BackgroundTransparency = 1, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Code, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
}, card)
LBtn(card, "b_copy", UDim2.fromOffset(80, 30), UDim2.new(1, -86, 0, 8), function() if cardId.Text ~= "" then copyText(cardId.Text, cardId) end end, nil, "📋 ")
onSongChanged = function()
	local s = listOf(curKind)[cur]
	if s then cardName.Text = "▶ " .. s[1]; cardId.Text = tostring(s[2]) end
end
onLang(function() if cur == 0 then cardName.Text = T("l_nothing") end end)
local IDList = newList(P5, UDim2.new(1, 0, 0, 160), UDim2.fromOffset(0, 88))
local idShown = 40
function refreshIds(keep)
	local pos = IDList.CanvasPosition
	clearKids(IDList)
	local entries = {}
	for i, s in ipairs(allSongs()) do entries[#entries + 1] = {s = s, i = i, kind = "music"} end
	for i, s in ipairs(trollList()) do entries[#entries + 1] = {s = s, i = i, kind = "troll"} end
	local q, n = idSearch.Text:lower(), 0
	for _, e in ipairs(entries) do
		local s = e.s
		if q == "" or s[1]:lower():find(q, 1, true) or tostring(s[2]):find(q, 1, true) then
			n += 1
			if n > idShown then
				Btn(IDList, T("b_more", #entries - idShown), UDim2.new(1, -8, 0, 30), nil, function() idShown += 40; refreshIds(true) end, "acc").LayoutOrder = n
				break
			end
			addRow(IDList, n, (e.kind == "troll" and "😂 " or "") .. (isBad(s[2]) and "⚠ " or "") .. s[1], {
				{"ⓘ", function() showDetail(s, e.kind, e.i) end},
				{"▶", function() playIndex(e.i, e.kind) end},
				{"➕", function() enqueue(s) end},
				{"📋", function(box) copyText(s[2], box) end},
			}, s[2])
		end
	end
	if keep then setCanvas(IDList, pos) end
	if S.light or S.font ~= "GothamMedium" then lightPass(IDList) end
end
idSearch:GetPropertyChangedSignal("Text"):Connect(debounce(function() idShown = 40; refreshIds() end, 0.25))
end

do
---------------------------------------------------------------- SEKME 6: bozuk şarkılar + hepsini test et
local P6 = pages[6]
local testBtn, testStatus, testFill
testBtn = Btn(P6, "", UDim2.new(0.5, -4, 0, 30), UDim2.new(0, 0, 0, 0), function()
	if testing then runTest(nil); return end
	local list = {}
	for _, s in ipairs(allSongs()) do list[#list + 1] = s end
	for _, s in ipairs(trollList()) do list[#list + 1] = s end
	testBtn.Text = "■ " .. T("b_stop")
	runTest(list, function(done, total)
		testStatus.Text = T("l_testing", done, total)
		testFill.Size = UDim2.new(done / total, 0, 1, 0)
	end, function(broken, done, total, stopped)
		testBtn.Text = "🧪 " .. T("b_test_all")
		testStatus.Text = ""
		testFill.Size = UDim2.new(0, 0, 1, 0)
		toast(T("n_test_done", broken, done), broken > 0 and "err" or "ok")
		refreshLists_()
	end)
end, "acc")
onLang(function() testBtn.Text = testing and ("■ " .. T("b_stop")) or ("🧪 " .. T("b_test_all")) end)
LBtn(P6, "b_clean", UDim2.new(0.5, 0, 0, 30), UDim2.new(0.5, 0, 0, 0), function()
	local n = 0
	for k in pairs(S.bad) do
		S.removed[k] = true; n += 1
		S.ok[k] = nil
	end
	S.bad = {}
	local function dropFrom(list) for i = #list, 1, -1 do if S.removed[tostring(list[i][2])] then table.remove(list, i) end end end
	dropFrom(S.queue); dropFrom(S.custom)
	for _, pl in ipairs(S.playlists) do dropFrom(pl.items) end
	invalidate(); save()
	toast(T("n_cleaned", n), n > 0 and "ok" or "info")
	refreshLists_(); refreshLists(); refreshQueue()
end, nil, "🧹 ")
local testBar = N("Frame", {Size = UDim2.new(1, 0, 0, 4), Position = UDim2.fromOffset(0, 36), BackgroundColor3 = Color3.fromRGB(60, 60, 85), BorderSizePixel = 0}, P6); round(testBar, 2)
testFill = N("Frame", {Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0}, testBar); round(testFill, 2); R(testFill, "BackgroundColor3", "acc")
testStatus = label(P6, "", UDim2.new(1, 0, 0, 16), UDim2.fromOffset(0, 42), 12, Color3.fromRGB(190, 220, 190))
local BList = newList(P6, UDim2.new(1, 0, 0, 180), UDim2.fromOffset(0, 62))
function refreshBroken()
	local pos = BList.CanvasPosition
	clearKids(BList)
	local names, rows = {}, {}
	for _, s in ipairs(allSongs()) do names[tostring(s[2])] = s[1] end
	for _, s in ipairs(trollList()) do names[tostring(s[2])] = s[1] end
	for k in pairs(S.bad) do if names[k] then rows[#rows + 1] = {names[k], k} end end
	table.sort(rows, function(a, b) return a[1] < b[1] end)
	if #rows == 0 then emptyMsg(BList, "l_no_broken") end
	for i, r in ipairs(rows) do
		addRow(BList, i, "⚠ " .. r[1], {
			{"🧪", function() task.spawn(function() mark(r[2], probe(r[2])); save(); refreshLists_() end) end},
			{"✕", function() S.removed[r[2]] = true; S.bad[r[2]] = nil; invalidate(); save(); refreshLists_() end},
		}, r[2])
	end
	setCanvas(BList, pos)
	if S.light or S.font ~= "GothamMedium" then lightPass(BList) end
end
end

do
---------------------------------------------------------------- SEKME 7: sohbet (sunucu + moderasyon)
local P7 = pages[7]
local Chat = trackScroll(N("ScrollingFrame", {Size = UDim2.new(1, 0, 1, -38), BackgroundColor3 = Color3.fromRGB(22, 22, 36), BorderSizePixel = 0,
	ScrollBarThickness = 4, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.new()}, P7))
round(Chat, 8); R(Chat, "BackgroundColor3", "bg2")
N("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder}, Chat)
N("UIPadding", {PaddingLeft = UDim.new(0, 6), PaddingTop = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, Chat)
local chatBox = N("TextBox", {
	Text = "", ClearTextOnFocus = false, Size = UDim2.new(1, -76, 0, 32), Position = UDim2.new(0, 0, 1, -32),
	BackgroundColor3 = Color3.fromRGB(30, 30, 48), TextColor3 = Color3.new(1, 1, 1), PlaceholderColor3 = Color3.fromRGB(130, 130, 160),
	Font = Enum.Font.Gotham, TextSize = 13, BorderSizePixel = 0,
}, P7); round(chatBox, 8); PH(chatBox, "s_chat")

local msgOrder, msgRows = 0, {}
local function esc(t)  -- RichText enjeksiyonunu engelle
	t = tostring(t):gsub("[%c]", " ")
	t = t:gsub("&", "&amp;"); t = t:gsub("<", "&lt;"); t = t:gsub(">", "&gt;"); t = t:gsub('"', "&quot;"); t = t:gsub("'", "&apos;")
	return t
end
local httpReq = (syn and syn.request) or (http and http.request) or http_request or request
local function relayCall(path, method, body)
	local headers = {["Content-Type"] = "application/json"}
	if CONFIG.RELAY_KEY ~= "" then headers["X-XMP-Key"] = CONFIG.RELAY_KEY end
	return pcall(httpReq, {Url = CONFIG.RELAY_URL .. path, Method = method, Headers = headers, Body = body and HS:JSONEncode(body) or nil})
end
local function addMsg(uid, user, text, sys, mid)
	msgOrder += 1
	local row = N("Frame", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = msgOrder}, Chat)
	local mine = tostring(uid) == tostring(LP.UserId)
	local extra = (sys or mine or not mid) and 0 or 52
	N("TextLabel", {
		Text = sys and esc(text) or ("<b>" .. esc(user) .. ":</b> " .. esc(text)), RichText = true, TextWrapped = true, BackgroundTransparency = 1,
		Size = UDim2.new(1, -extra, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = sys and Color3.fromRGB(160, 160, 190) or Color3.new(1, 1, 1), Font = Enum.Font.Gotham, TextSize = 13,
	}, row)
	if extra > 0 then
		local b1 = N("TextButton", {Text = "🚫", Size = UDim2.fromOffset(24, 20), Position = UDim2.new(1, -50, 0, 0), BackgroundTransparency = 1, TextSize = 13}, row)
		b1.MouseButton1Click:Connect(function() click(); S.muted[tostring(uid)] = true; save(); toast(T("n_usermuted"), "info"); row:Destroy() end)
		local b2 = N("TextButton", {Text = "⚑", Size = UDim2.fromOffset(24, 20), Position = UDim2.new(1, -26, 0, 0), BackgroundTransparency = 1, TextSize = 14, TextColor3 = Color3.fromRGB(255, 190, 90)}, row)
		b2.MouseButton1Click:Connect(function()
			click()
			if CONFIG.RELAY_URL ~= "" and httpReq then task.spawn(relayCall, "/report", "POST", {uid = LP.UserId, mid = mid}) end
			toast(T("n_reported"), "ok")
		end)
	end
	msgRows[#msgRows + 1] = row
	if #msgRows > 100 then table.remove(msgRows, 1):Destroy() end
	setCanvas(Chat, Vector2.new(0, 99999))
end
local lastSend = 0
local function sendChat()
	local t = chatBox.Text:gsub("^%s+", ""):gsub("%s+$", "")
	if t == "" then return end
	if #t > CONFIG.CHAT_MAX then toast(T("c_toolong", CONFIG.CHAT_MAX), "err"); return end
	if os.clock() - lastSend < 2 then toast(T("c_slow"), "info"); return end
	local low = t:lower()
	for _, w in ipairs(CONFIG.FILTER_WORDS) do
		if w ~= "" and low:find(w:lower(), 1, true) then toast(T("c_blocked"), "err"); return end
	end
	lastSend = os.clock()
	chatBox.Text = ""
	if CONFIG.RELAY_URL ~= "" and httpReq then
		task.spawn(function()
			local ok, res = relayCall("/send", "POST", {uid = LP.UserId, user = LP.DisplayName, text = t})
			if ok and res then
				if res.StatusCode == 429 then toast(T("c_slow"), "info")
				elseif res.StatusCode == 403 then toast(T("c_blocked"), "err")
				elseif res.StatusCode == 413 then toast(T("c_toolong", CONFIG.CHAT_MAX), "err") end
			else
				toast(T("c_lost"), "err")
			end
		end)
	else
		addMsg(LP.UserId, LP.DisplayName, t)
	end
end
LBtn(P7, "b_send", UDim2.fromOffset(70, 32), UDim2.new(1, -70, 1, -32), sendChat, "acc")
chatBox.FocusLost:Connect(function(enter) if enter then sendChat() end end)
local lastChatId, chatDown = 0, false
if CONFIG.RELAY_URL == "" or not httpReq then
	addMsg("", "", T("c_nochat"), true)
else
	addMsg("", "", T("c_connected"), true)
	task.spawn(function()
		while Gui.Parent do
			local active = Main.Visible and P7.Visible
			if active then
				local ok, res = relayCall("/messages?since=" .. lastChatId, "GET")
				if ok and res and res.StatusCode == 200 and res.Body then
					chatDown = false
					local ok2, d = pcall(function() return HS:JSONDecode(res.Body) end)
					if ok2 and d and d.messages then
						for _, m in ipairs(d.messages) do
							lastChatId = math.max(lastChatId, m.id or 0)
							if not S.muted[tostring(m.uid)] then addMsg(m.uid, m.user or "?", m.text or "", false, m.id) end
						end
					end
				elseif not chatDown then
					chatDown = true
					toast(T("c_lost"), "err")
				end
			end
			task.wait(active and 3 or 10)
		end
	end)
end
end

local volRender, applyLayout, IntroGui, killAll
do
---------------------------------------------------------------- SEKME 8: ayarlar
local P8 = trackScroll(N("ScrollingFrame", {
	Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4,
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, pages[8]))
R(P8, "ScrollBarImageColor3", "acc")
N("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, P8)
N("UIPadding", {PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 10)}, P8)
local order = 0
local function item(h) order += 1; return N("Frame", {Size = UDim2.new(1, 0, 0, h), BackgroundTransparency = 1, LayoutOrder = order}, P8) end
local function header(key)
	local f = item(22)
	local l = label(f, "", UDim2.new(1, 0, 1, 0), nil, 14, nil, Enum.Font.GothamBlack)
	R(l, "TextColor3", "acc")
	onLang(function() l.Text = T(key) end)
end
local function Slider(key, min, max, getv, setv, fmt, onDone)
	local f = item(42)
	local lbl = label(f, "", UDim2.new(1, 0, 0, 18), nil, 13)
	local bar = N("Frame", {Size = UDim2.new(1, -6, 0, 12), Position = UDim2.fromOffset(0, 24), BackgroundColor3 = Color3.fromRGB(45, 45, 68), BorderSizePixel = 0}, f); round(bar, 6)
	local fill = N("Frame", {Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0}, bar); round(fill, 6); R(fill, "BackgroundColor3", "acc")
	local function render(v)
		fill.Size = UDim2.new(math.clamp((v - min) / (max - min), 0, 1), 0, 1, 0)
		lbl.Text = (type(key) == "function" and key() or T(key)) .. ": " .. string.format(fmt or "%.2f", v)
	end
	onLang(function() render(getv()) end)
	local ax, aw = 0, 1 -- sürükleme başındaki konum (boyut kaydırıcısı titremesin)
	local function fromX(x)
		local v = min + (max - min) * math.clamp((x - ax) / aw, 0, 1)
		setv(v); render(getv())
	end
	bar.InputBegan:Connect(function(i)
		if i.UserInputType ~= Enum.UserInputType.MouseButton1 and i.UserInputType ~= Enum.UserInputType.Touch then return end
		ax, aw = bar.AbsolutePosition.X, math.max(bar.AbsoluteSize.X, 1)
		P8.ScrollingEnabled = false -- mobilde kaydırırken liste oynamasın
		fromX(i.Position.X)
		local conn, endConn
		conn = UIS.InputChanged:Connect(function(ii)
			if ii == i or (i.UserInputType == Enum.UserInputType.MouseButton1 and ii.UserInputType == Enum.UserInputType.MouseMovement) then fromX(ii.Position.X) end
		end)
		endConn = i.Changed:Connect(function()
			if i.UserInputState == Enum.UserInputState.End or i.UserInputState == Enum.UserInputState.Cancel then
				conn:Disconnect(); endConn:Disconnect()
				P8.ScrollingEnabled = true
				if onDone then onDone() end
				save()
			end
		end)
	end)
	return function() render(getv()) end
end
local function Toggle(key, get, set, after)
	local f = item(30)
	local lbl = label(f, "", UDim2.new(1, -60, 1, 0), nil, 13)
	onLang(function() lbl.Text = T(key) end)
	local b
	local function paint()
		b.Text = get() and "✔" or "✖"
		setC(b, get() and TH.acc or Color3.fromRGB(60, 60, 80))
	end
	b = Btn(f, "", UDim2.fromOffset(46, 24), UDim2.new(1, -52, 0, 3), function() set(not get()); paint(); save(); if after then after() end end)
	themeHooks[#themeHooks + 1] = paint
	paint()
end
local function optToggle(key, opt, after) Toggle(key, function() return S.opt[opt] end, function(v) S.opt[opt] = v end, after) end
local function gridItem(rows, cellH, cols, cellPad)
	local f = item(rows * cellH + (rows - 1) * 4)
	N("UIGridLayout", {CellSize = UDim2.new(1 / cols, -6, 0, cellH), CellPadding = UDim2.fromOffset(6, 4), SortOrder = Enum.SortOrder.LayoutOrder}, f)
	return f
end

do
-- Dil
header("l_lang")
local LANGS = {
	{"en", "🇺🇸 English"}, {"pt", "🇧🇷 Português"}, {"es", "🇪🇸 Español"}, {"tr", "🇹🇷 Türkçe"}, {"ru", "🇷🇺 Русский"},
	{"fr", "🇫🇷 Français"}, {"de", "🇩🇪 Deutsch"}, {"ja", "🇯🇵 日本語"}, {"ko", "🇰🇷 한국어"}, {"zh", "🇨🇳 简体中文"},
	{"id", "🇮🇩 Indonesia"}, {"fil", "🇵🇭 Filipino"}, {"pl", "🇵🇱 Polski"}, {"ar", "🇸🇦 العربية"}, {"th", "🇹🇭 ไทย"},
}
local langItem = gridItem(5, 28, 3)
local langBtns = {}
local function paintLangs() for code, b in pairs(langBtns) do setC(b, (code == S.lang) and TH.acc or Color3.fromRGB(42, 42, 64)) end end
for i, l in ipairs(LANGS) do
	local b = Btn(langItem, l[2], UDim2.new(), nil, function() S.lang = l[1]; paintLangs(); applyLang(); save() end)
	b.LayoutOrder = i; scaleText(b, 12)
	langBtns[l[1]] = b
end
themeHooks[#themeHooks + 1] = paintLangs
paintLangs()
end

-- Ses, boyut, saydamlık
header("l_options")
volRender = Slider("l_volume", 0, 1, function() return S.vol end, function(v) kbMuted = false; S.vol = v; snd.Volume = v end)
local setSize = Slider("l_size", 0.5, 1.5, function() return S.scale end, function(v) S.scale = v; Scale.Scale = v end)
Slider("l_opacity", 0.35, 1, function() return S.opacity end, function(v) S.opacity = v; applyOpacity() end)
Slider("o_crossfade", 0, 8, function() return S.fade end, function(v) S.fade = math.floor(v * 2 + 0.5) / 2 end, "%.1f")

do
-- Yerleşim ve cihaz
header("l_layout")
local layItem = gridItem(1, 30, 5)
local layBtns = {}
function applyLayout() Main.Size = UDim2.fromOffset(LAYOUT_W[S.layout] or 480, 360) end
local function paintLay() for i, b in ipairs(layBtns) do setC(b, (i == S.layout) and TH.acc or Color3.fromRGB(42, 42, 64)) end end
for i, txt in ipairs({"S", "M", "L"}) do
	local b = Btn(layItem, txt, UDim2.new(), nil, function() S.layout = i; applyLayout(); paintLay(); save() end)
	b.LayoutOrder = i; layBtns[i] = b
end
local pcB = Btn(layItem, "🖥", UDim2.new(), nil, function() S.scale = 1; Scale.Scale = 1; setSize(); save() end)
local mobB = Btn(layItem, "📱", UDim2.new(), nil, function() S.scale = 0.75; Scale.Scale = 0.75; setSize(); save() end)
pcB.LayoutOrder, mobB.LayoutOrder = 4, 5
themeHooks[#themeHooks + 1] = paintLay
paintLay()
end

do
-- Renkler ve tema editörü
header("l_color")
local colorItem = item(2 * 28 + 6)
N("UIGridLayout", {CellSize = UDim2.fromOffset(34, 28), CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder}, colorItem)
for i = 1, #THEMES do
	local b = Btn(colorItem, "", UDim2.new(), nil, function() S.theme = i; applyTheme(); save() end)
	b.BackgroundColor3 = THEMES[i].acc; b.LayoutOrder = i; regSet[b] = true
end
header("l_theme")
local chanNames = {"R", "G", "B"}
for c = 1, 3 do
	Slider(function() return T("l_accent") .. " " .. chanNames[c] end, 0, 255, function() return S.cacc[c] end,
		function(v) S.theme = 0; S.cacc[c] = math.floor(v + 0.5); applyTheme() end, "%d")
end
for c = 1, 3 do
	Slider(function() return T("l_bgcolor") .. " " .. chanNames[c] end, 0, 255, function() return S.cbg[c] end,
		function(v) S.theme = 0; S.cbg[c] = math.floor(v + 0.5); applyTheme() end, "%d")
end
Toggle("o_light", function() return S.light end, function(v) S.light = v end, function() applyTheme(); applyOpacity(); lightPass(Main); refreshLists_() end)
header("l_font")
local FONTS = {"GothamMedium", "Ubuntu", "Arcade", "SciFi", "FredokaOne", "Highway"}
local fontItem = gridItem(2, 28, 3)
local fontBtns = {}
local function paintFonts() for name, b in pairs(fontBtns) do setC(b, (name == S.font) and TH.acc or Color3.fromRGB(42, 42, 64)) end end
for i, name in ipairs(FONTS) do
	local b = Btn(fontItem, name == "GothamMedium" and "Gotham" or name, UDim2.new(), nil, function()
		S.font = name; paintFonts(); lightPass(Main); refreshLists_(); save()
	end)
	b.LayoutOrder = i; scaleText(b, 12); fontBtns[name] = b
end
themeHooks[#themeHooks + 1] = paintFonts
paintFonts()
end

do
-- Görselleştirici + ekolayzer
header("o_vizmode")
local vizItem = gridItem(1, 30, 4)
local vizBtns = {}
local function paintViz() for i, b in ipairs(vizBtns) do setC(b, (i == S.vizMode) and TH.acc or Color3.fromRGB(42, 42, 64)) end end
for i, txt in ipairs({"▂▄▆", "∿∿", "◯", "✦"}) do
	local b = Btn(vizItem, txt, UDim2.new(), nil, function() S.vizMode = i; resetViz(); paintViz(); save() end)
	b.LayoutOrder = i; vizBtns[i] = b
end
themeHooks[#themeHooks + 1] = paintViz
paintViz()
header("l_eq")
local eqRefresh = {}
local function eqSlider(key, field)
	eqRefresh[#eqRefresh + 1] = Slider(key, -10, 10, function() return S.eq[field] end, function(v) S.eq[field] = v; applyEq() end, "%+.1f dB")
end
eqSlider("l_bass", "low"); eqSlider("l_mid", "mid"); eqSlider("l_treble", "high")
local function setEq(lo, mi, hi)
	S.eq.low, S.eq.mid, S.eq.high = lo, mi, hi
	applyEq(); for _, r in ipairs(eqRefresh) do r() end; save()
end
local presetItem = gridItem(2, 28, 2)
for i, p in ipairs({{"l_flat", 0, 0, 0}, {"l_bassboost", 8, 0, -2}, {"l_vocal", -3, 5, 2}, {"l_trebleboost", -2, 0, 8}}) do
	local b = LBtn(presetItem, p[1], UDim2.new(), nil, function() setEq(p[2], p[3], p[4]) end, "acc")
	b.LayoutOrder = i
end
LBtn(item(28), "b_reset", UDim2.new(1, -6, 0, 28), UDim2.new(), function() setEq(0, 0, 0) end)
end

-- Seçenekler
header("l_options")
optToggle("o_anim", "anim", function() syncAnim() end)
optToggle("o_visual", "viz", function() resetViz() end)
optToggle("o_thumbs", "thumbs", function() refreshLists_() end)
optToggle("o_toasts", "toasts")
optToggle("o_click", "click")
optToggle("o_hidebad", "hidebad", function() refreshLists_() end)
optToggle("o_mini", "mini")
optToggle("o_keys", "keys")

do
-- Şarkı ekle (yinelenen kontrolü)
header("l_addsongs")
local bulkItem = item(76)
local bulk = N("TextBox", {
	Text = "", PlaceholderText = "Song 1|1234567890\nSong 2|9876543210", MultiLine = true, TextWrapped = true, ClearTextOnFocus = false,
	TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.new(1, -6, 1, 0),
	BackgroundColor3 = Color3.fromRGB(30, 30, 48), TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Gotham, TextSize = 12, BorderSizePixel = 0,
}, bulkItem); round(bulk, 8)
local function importText(txt)
	local known = knownIds()
	local added, dup = 0, 0
	txt = tostring(txt):gsub("\239\187\191", "") -- UTF-8 BOM
	for line in txt:gmatch("[^\r\n]+") do
		local n, id = line:match("^%s*(.-)%s*|%s*(%d+)%s*$")
		if n and n ~= "" and id and utf8.len(n) then
			if known[id] then
				if S.removed[id] then S.removed[id] = nil; added += 1 else dup += 1 end
			else
				known[id] = true
				S.removed[id] = nil
				S.custom[#S.custom + 1] = {n, tonumber(id)}
				added += 1
			end
		end
	end
	invalidate()
	return added, dup
end
local addItem = item(30)
LBtn(addItem, "b_add", UDim2.new(0.5, -10, 0, 30), UDim2.new(0, 0, 0, 0), function()
	local a, d = importText(bulk.Text); bulk.Text = ""; save(); refreshLists_()
	toast(T("n_added", a, #allSongs()) .. (d > 0 and ("\n" .. T("n_dupes", d)) or ""), a > 0 and "ok" or "info")
end, "acc", "➕ ")
LBtn(addItem, "b_url", UDim2.new(0.5, -4, 0, 30), UDim2.new(0.5, 0, 0, 0), function()
	if CONFIG.SONG_LIST_URL == "" then toast(T("n_nourl"), "err"); return end
	local ok, res = pcall(function() return game:HttpGet(CONFIG.SONG_LIST_URL) end)
	if ok then
		local a, d = importText(res); save(); refreshLists_()
		toast(T("n_urlok", a) .. (d > 0 and ("\n" .. T("n_dupes", d)) or ""), "ok")
	else
		toast(T("n_urlfail"), "err")
	end
end, nil, "🌐 ")
end

function killAll()
	lastTok, testing = nil, false
	pcall(function()
		local keep = S.muteOthers
		setMuteOthers(false)
		S.muteOthers = keep -- tercih kayıtlı kalsın
		save()
	end)
	pcall(function() CAS:UnbindAction("XMP_keys") end)
	pcall(function() for s in pairs(allSnds) do s:Destroy() end end)
	pcall(function() if loopConn then loopConn:Disconnect() end end)
	pcall(function() if IntroGui then IntroGui:Destroy() end end)
	pcall(function() Gui:Destroy() end)
end
pcall(function() if getgenv then getgenv().XMP_Kill = killAll end end)
local killBtn = LBtn(item(34), "b_kill", UDim2.new(1, -6, 0, 34), UDim2.new(), killAll, nil, "⛔ ")
killBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 70); regSet[killBtn] = true
end

---------------------------------------------------------------- SEKME 9: yardım
local P9 = trackScroll(N("ScrollingFrame", {
	Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4,
	CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
}, pages[9]))
R(P9, "ScrollBarImageColor3", "acc")
N("UIListLayout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder}, P9)
N("UIPadding", {PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 10)}, P9)
do
	local ttl = label(P9, "", UDim2.new(1, 0, 0, 24), nil, 16, nil, Enum.Font.GothamBlack); ttl.LayoutOrder = 0
	R(ttl, "TextColor3", "acc")
	onLang(function() ttl.Text = "❓ " .. T("t_help") end)
	for i = 1, 6 do
		local l = N("TextLabel", {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = Color3.fromRGB(225, 225, 240), Font = Enum.Font.Gotham, TextSize = 13, LayoutOrder = i}, P9)
		onLang(function() l.Text = i .. ". " .. T("h_" .. i) end)
	end
end

local Ball, ballDrag, showMenu
do
---------------------------------------------------------------- X topu, mini oynatıcı, aç/kapat
Ball = N("TextButton", {
	Text = "X", Size = UDim2.fromOffset(54, 54), AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, Visible = false,
	TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBlack, TextSize = 27, AutoButtonColor = false, ZIndex = 5,
}, Gui)
R(Ball, "BackgroundColor3", "acc"); round(Ball, 54)
local ballStroke = N("UIStroke", {Thickness = 2, Color = Color3.new(1, 1, 1), Transparency = 0.4}, Ball)
loopTween(ballTweens, Ball, 3, {Rotation = 360})
loopTween(ballTweens, ballStroke, 0.7, {Thickness = 4}, Enum.EasingStyle.Sine, true)
Ball.Position = S.ballPos and unpackPos(S.ballPos) or UDim2.new(0, 60, 0.5, 0)
ballDrag = makeDraggable(Ball, nil, function() S.ballPos = packPos(Ball.Position); save() end)

Mini = N("Frame", {Size = UDim2.fromOffset(232, 46), AnchorPoint = Vector2.new(0.5, 1), Position = S.miniPos and unpackPos(S.miniPos) or UDim2.new(0.5, 0, 1, -24),
	BackgroundColor3 = Color3.fromRGB(24, 24, 38), BorderSizePixel = 0, Visible = false, ZIndex = 8}, Gui)
round(Mini, 12)
R(N("UIStroke", {Thickness = 1.5, Transparency = 0.3}, Mini), "Color", "acc")
local miniName = label(Mini, "", UDim2.new(1, -86, 0, 18), UDim2.fromOffset(10, 6), 12); miniName.ZIndex = 9
local miniTrack = N("Frame", {Size = UDim2.new(1, -20, 0, 3), Position = UDim2.fromOffset(10, 36), BackgroundColor3 = Color3.fromRGB(60, 60, 85), BorderSizePixel = 0, ZIndex = 9}, Mini)
round(miniTrack, 2)
miniFill = N("Frame", {Size = UDim2.new(0, 0, 1, 0), BorderSizePixel = 0, ZIndex = 10}, miniTrack); round(miniFill, 2); R(miniFill, "BackgroundColor3", "acc")
local miniPlay = Btn(Mini, "▶", UDim2.fromOffset(30, 28), UDim2.new(1, -72, 0, 5), togglePlay); miniPlay.ZIndex = 9
local miniNext = Btn(Mini, "⏭", UDim2.fromOffset(30, 28), UDim2.new(1, -38, 0, 5), userNext); miniNext.ZIndex = 9
local miniOpen = N("TextButton", {Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, -86, 0, 30), Position = UDim2.fromOffset(0, 0), ZIndex = 11}, Mini)
local miniDrag = makeDraggable(miniOpen, Mini, function() S.miniPos = packPos(Mini.Position); save() end)
miniOpen.MouseButton1Click:Connect(function() if miniDrag.dist < 8 then showMenu(true) end end)
function refreshMini()
	miniName.Text = (cur == 0) and T("l_pick") or nowLbl.Text
	miniPlay.Text = snd.IsPlaying and "⏸" or "▶"
end
onLang(function() refreshMini() end)

function syncAnim()
	local runMain = S.opt.anim and Main.Visible
	for _, tw in ipairs(mainTweens) do if runMain then tw:Play() else tw:Pause() end end
	local runBall = S.opt.anim and Ball.Visible
	for _, tw in ipairs(ballTweens) do if runBall then tw:Play() else tw:Pause() end end
end

local menuBusy = false
function showMenu(v, silent)
	if v then
		menuBusy = false
		Main.Visible, Ball.Visible, Mini.Visible = true, false, false
		Scale.Scale = 0.2
		TS:Create(Scale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = S.scale}):Play()
		if not silent then uiSound("rbxasset://sounds/electronicpingshort.wav", 0.6) end
		restoreScrolls()
		syncAnim(); updateLoop()
	else
		if menuBusy or not Main.Visible then return end
		menuBusy = true
		saveScrolls(); Detail.Visible = false; Picker.Visible = false
		click()
		local tw = TS:Create(Scale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.In), {Scale = 0.2})
		tw.Completed:Connect(function()
			if not menuBusy then return end
			menuBusy = false
			Main.Visible = false
			Ball.Visible = true
			Mini.Visible = S.opt.mini
			Scale.Scale = S.scale
			refreshMini(); syncAnim(); updateLoop()
		end)
		tw:Play()
	end
end
closeBtn.MouseButton1Click:Connect(function() showMenu(false) end)
mini.MouseButton1Click:Connect(function() showMenu(false) end)
Ball.MouseButton1Click:Connect(function() if ballDrag.dist < 8 then showMenu(true) end end)
end

-- klavye kısayolları (menü açıkken): Boşluk, ←/→, ↑/↓, M
CAS:BindActionAtPriority("XMP_keys", function(_, state, input)
	if state ~= Enum.UserInputState.Begin then return Enum.ContextActionResult.Pass end
	if not S.opt.keys or not Main.Visible or UIS:GetFocusedTextBox() then return Enum.ContextActionResult.Pass end
	local k = input.KeyCode
	if k == Enum.KeyCode.Space then togglePlay()
	elseif k == Enum.KeyCode.Left then userPrev()
	elseif k == Enum.KeyCode.Right then userNext()
	elseif k == Enum.KeyCode.Up or k == Enum.KeyCode.Down then
		kbMuted = false
		S.vol = math.clamp(S.vol + (k == Enum.KeyCode.Up and 0.05 or -0.05), 0, 1)
		snd.Volume = S.vol; volRender(); save()
	elseif k == Enum.KeyCode.M then
		kbMuted = not kbMuted
		snd.Volume = kbMuted and 0 or S.vol
	else
		return Enum.ContextActionResult.Pass
	end
	return Enum.ContextActionResult.Sink
end, false, Enum.ContextActionPriority.High.Value, Enum.KeyCode.Space, Enum.KeyCode.Left, Enum.KeyCode.Right, Enum.KeyCode.Up, Enum.KeyCode.Down, Enum.KeyCode.M)

---------------------------------------------------------------- açılış ekranı (atlanamaz, ~5.7 sn)
local function playIntro(onDone)
	local vp = (workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize) or Vector2.new(800, 600)
	IntroGui = N("ScreenGui", {Name = "XMP_Intro", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, parent)
	local bg = N("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(3, 2, 5), BorderSizePixel = 0, Active = true}, IntroGui)
	local introTweens = {}
	local rng = Random.new(11)
	for k = 1, 90 do
		local s = rng:NextInteger(1, 3)
		local st = N("Frame", {Size = UDim2.fromOffset(s, s), Position = UDim2.fromScale(rng:NextNumber(), rng:NextNumber()),
			BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = rng:NextNumber(0.3, 0.85), BorderSizePixel = 0}, bg)
		if k <= 16 then
			local tw = TS:Create(st, TweenInfo.new(rng:NextNumber(0.8, 2), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {BackgroundTransparency = 0.95})
			tw:Play(); introTweens[#introTweens + 1] = tw
		end
	end
	local introAsset = resolveImage(CONFIG.INTRO_IMAGE, "XMP_intro.png") or logoAsset
	local introImg
	if introAsset then
		introImg = N("ImageLabel", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = introAsset, ScaleType = Enum.ScaleType.Fit, ImageTransparency = 1}, IntroGui)
	end
	local stage = N("Frame", {Size = UDim2.fromOffset(600, 600), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), BackgroundTransparency = 1}, IntroGui)
	N("UIScale", {Scale = math.clamp(math.min(vp.X / 620, vp.Y / 640), 0.5, 1.6)}, stage)
	local core = N("Frame", {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1}, stage)
	local pulse = N("UIScale", {Scale = 0.3}, core)
	if not introAsset then
		local glow = N("Frame", {Size = UDim2.fromOffset(440, 440), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(300, 300),
			BackgroundColor3 = Color3.fromRGB(255, 130, 60), BackgroundTransparency = 0.9, BorderSizePixel = 0, ZIndex = 1}, core); round(glow, 440)
		local disc = N("Frame", {Size = UDim2.fromOffset(300, 300), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(300, 300),
			BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 2}, core); round(disc, 300)
		N("UIStroke", {Thickness = 6, Color = Color3.fromRGB(255, 200, 130)}, disc)
		N("UIStroke", {Thickness = 18, Color = Color3.fromRGB(255, 125, 55), Transparency = 0.75}, disc)
		local function xLabel(z)
			return N("TextLabel", {Text = "X", Size = UDim2.fromOffset(260, 260), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(300, 300),
				BackgroundTransparency = 1, Font = Enum.Font.GothamBlack, TextSize = 240, TextColor3 = Color3.new(1, 1, 1), ZIndex = z}, core)
		end
		local X = xLabel(3)
		N("UIGradient", {Rotation = 90, Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 175, 185)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(235, 15, 35)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(130, 8, 22))})}, X)
		N("UIStroke", {Color = Color3.fromRGB(255, 40, 60), Thickness = 3, Transparency = 0.5}, X)
		-- parlama süpürmesi (şık ışık geçişi)
		local shineX = xLabel(4)
		local shine = N("UIGradient", {Rotation = 25, Offset = Vector2.new(-1, 0), Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.42, 1), NumberSequenceKeypoint.new(0.5, 0.25),
			NumberSequenceKeypoint.new(0.58, 1), NumberSequenceKeypoint.new(1, 1)})}, shineX)
		local stw = TS:Create(shine, TweenInfo.new(1.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, false, 0.5), {Offset = Vector2.new(1, 0)})
		stw:Play(); introTweens[#introTweens + 1] = stw
		local function disk(w, h, alpha, zi)
			local f = N("Frame", {Size = UDim2.fromOffset(w, h), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(300, 318), Rotation = -9,
				BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = zi}, core)
			round(f, h)
			N("UIGradient", {
				Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 110, 50)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 235, 200)), ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 110, 50))}),
				Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.3, alpha + 0.25), NumberSequenceKeypoint.new(0.5, alpha), NumberSequenceKeypoint.new(0.7, alpha + 0.25), NumberSequenceKeypoint.new(1, 1)}),
			}, f)
		end
		disk(600, 90, 0.35, 5)
		disk(520, 26, 0.1, 6)
	end
	local function orb(text, ang)
		local l = N("TextLabel", {Text = text, Size = UDim2.fromOffset(260, 36), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1,
			Font = Enum.Font.GothamBlack, TextSize = 24, TextColor3 = Color3.fromRGB(255, 225, 228), TextTransparency = 1, ZIndex = 8}, stage)
		local st = N("UIStroke", {Color = Color3.fromRGB(230, 20, 45), Thickness = 2, Transparency = 1}, l)
		local sc = N("UIScale", {Scale = 1}, l)
		return {l = l, st = st, sc = sc, base = math.rad(ang)}
	end
	local orbs = {orb("By Rip", -90), orb("By XTurkX", 90), orb("Music Player", 180), orb("Music Player", 0)}
	local track = N("Frame", {Size = UDim2.new(0.28, 0, 0, 3), AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -34),
		BackgroundColor3 = Color3.fromRGB(60, 20, 28), BorderSizePixel = 0, ZIndex = 9}, IntroGui); round(track, 2)
	local trackFill = N("Frame", {Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.fromRGB(235, 40, 60), BorderSizePixel = 0}, track); round(trackFill, 2)
	local fadeIn = N("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BorderSizePixel = 0, ZIndex = 20}, IntroGui)
	TS:Create(fadeIn, TweenInfo.new(0.8), {BackgroundTransparency = 1}):Play()
	TS:Create(pulse, TweenInfo.new(1.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
	if introImg then TS:Create(introImg, TweenInfo.new(1.0), {ImageTransparency = 0}):Play() end

	local T_IN, T_SPIN, T_SPIN_END, T_OPEN, T_END, R0 = 0.9, 2.3, 4.8, 5.0, 5.7, 215
	local sfx = {{0, 0.7}, {2.3, 0.9}, {3.4, 1.1}, {4.2, 1.3}, {4.8, 1.6}}
	local sfxI = 1
	local t0, opened, ended, conn, flashed = os.clock(), false, false, nil, false
	local function done()
		if not Gui.Parent then return end -- script kapatıldı
		local ok, err = pcall(onDone)
		if not ok then warn("[XMP] menü açılamadı: " .. tostring(err)) end
	end
	local function finish()
		if ended then return end
		ended = true
		if conn then conn:Disconnect() end
		for _, tw in ipairs(introTweens) do pcall(function() tw:Cancel() end) end
		if not opened then opened = true; done() end
		if IntroGui then IntroGui:Destroy(); IntroGui = nil end
	end
	task.delay(9, finish)
	conn = RS.RenderStepped:Connect(function()
		if not Gui.Parent then finish(); return end
		local t = os.clock() - t0
		while sfx[sfxI] and t >= sfx[sfxI][1] do
			uiSound("rbxasset://sounds/electronicpingshort.wav", 0.55, sfx[sfxI][2]); sfxI += 1
		end
		trackFill.Size = UDim2.fromScale(math.clamp(t / T_END, 0, 1), 1)
		local show = math.clamp((t - 0.5) / 0.8, 0, 1)
		local p = math.clamp((t - T_SPIN) / (T_SPIN_END - T_SPIN), 0, 1)
		local ease = p * p
		local R_ = R0 * (1 - ease) + ((t < T_SPIN) and 5 * math.sin(t * 3) or 0)
		for _, o in ipairs(orbs) do
			local a = o.base + math.rad(800) * (p ^ 1.3)
			o.l.Position = UDim2.fromOffset(300 + math.cos(a) * R_, 300 + math.sin(a) * R_ * 0.92)
			local tr = 1 - show * (1 - ease ^ 2.5)
			o.l.TextTransparency = tr
			o.st.Transparency = math.min(1, 0.35 + 0.65 * tr)
			o.sc.Scale = 1 - 0.55 * ease
		end
		if t >= T_IN then pulse.Scale = 1 + 0.025 * math.sin(t * 4) + 0.22 * (ease ^ 3) end
		if t >= T_SPIN_END and not flashed then
			flashed = true
			local flash = N("Frame", {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.3, BorderSizePixel = 0, ZIndex = 30}, IntroGui)
			TS:Create(flash, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play()
			stage.Visible = false
		end
		if t >= T_OPEN and not opened then
			opened = true
			TS:Create(bg, TweenInfo.new(0.6), {BackgroundTransparency = 1}):Play()
			if introImg then TS:Create(introImg, TweenInfo.new(0.5), {ImageTransparency = 1}):Play() end
			for _, d in ipairs(bg:GetChildren()) do if d:IsA("Frame") then d.Visible = false end end
			track.Visible = false
			done()
		end
		if t >= T_END then finish() end
	end)
end

---------------------------------------------------------------- başlat
applyTheme()
applyOpacity()
applyLayout()
syncShadow()
showTab(S.tab or 1)
songsTab.refresh(); trollTab.refresh(); refreshLists(); refreshQueue(); refreshIds(); refreshBroken()
-- dil değişince: önbelleği sıfırla, çalan şarkının indeksini koru, listeleri yenile
onLang(function()
	local curS = listOf(curKind)[cur]
	local baseS = baseKind and listOf(baseKind)[baseCur or 0]
	invalidate()
	local function find(kind, s)
		if not s then return nil end
		for i, x in ipairs(listOf(kind)) do if tostring(x[2]) == tostring(s[2]) then return i end end
	end
	if curKind == "music" or curKind == "troll" then cur = find(curKind, curS) or cur end
	if baseKind == "music" or baseKind == "troll" then baseCur = find(baseKind, baseS) or baseCur end
	songsTab.refresh(true); trollTab.refresh(true); refreshLists(); refreshQueue(); refreshIds(true); refreshBroken()
	if S.light or S.font ~= "GothamMedium" then lightPass(Main) end
end)
if S.light or S.font ~= "GothamMedium" then lightPass(Main) end
if S.muteOthers then setMuteOthers(true) end
Main.Visible, Ball.Visible, Mini.Visible = false, false, false
syncAnim()
local ok, err = pcall(playIntro, function() showMenu(true, true) end)
if not ok then
	warn("[XMP] açılış ekranı atlandı: " .. tostring(err))
	pcall(function() if IntroGui then IntroGui:Destroy(); IntroGui = nil end end)
	showMenu(true)
end

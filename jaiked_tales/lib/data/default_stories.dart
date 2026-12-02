import '../models/models.dart';

class DefaultStoryData {
  static List<Story> getDefaultStories() {
    return [
      // ==========================================
      // CATEGORY 1: ALAMAT (15 Stories)
      // ==========================================
      Story(
        id: 1,
        cloudId: 'alamat_1',
        title: 'Ang Alamat ng Makahiya',
        description: 'The Legend of the Sensitive Plant and the humble girl named Maria.',
        content: 'Noong unang panahon, may isang mag-asawang biniyayaan ng isang mabait at mahiyain ngunit mapagmahal na anak na nagngangalang Maria.\n\nMahilig mag-alaga si Maria ng magagandang halaman sa kanilang hardin. Isang araw, sumalakay ang mababangis na tulisan sa kanilang nayon.\n\nUpang mailigtas ang anak, itinago ng ina si Maria sa gitna ng makakapal na halaman bago siya tumakas. Pagbalik ng mga magulang matapos ang kaguluhan, wala na si Maria sa pinagtataguan.\n\nSa halip, may nakita silang isang maliit at kakaibang halaman na tumitiklop ang mga dahon kapag nahahawakan. Tinawag nila itong Makahiya bilang pag-alaala sa kanilang mahiyain ngunit dakilang anak.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_1.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 2,
        cloudId: 'alamat_2',
        title: 'Ang Alamat ng Saging',
        description: 'The Legend of the Banana and an eternal vow of celestial love.',
        content: 'Noong unang panahon sa isang tahimik na lambak, may isang dalagang nagngangalang Juana na napaibig sa isang mahiwagang nilalang na taga-ibang daigdig.\n\nNang dumating ang takdang panahon na kailangang bumalik ng engkanto sa kanyang kaharian, labis na nagdalamhati si Juana. Bilang patunay ng kanyang walang hanggang pagmamahal, iniwan ng engkanto ang kanyang mga kamay kay Juana.\n\nIbininaon ni Juana ang mga kamay sa kanilang bakuran nang may luha at pananalangin.\n\nMakalipas ang ilang panahon, sumibol mula sa pinaglibingan ang isang kakaibang puno na may malalapad na dahon at bungang hugis-daliri ng tao. Ito ang naging unang puno ng saging.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_2.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 3,
        cloudId: 'alamat_3',
        title: 'Ang Alamat ng Sampaguita',
        description: 'The Legend of the Sampaguita flower and the sacred promise "Sumpa kita".',
        content: 'Sa dalawang magkatunggaling barangay noong sinaunang panahon, nag-ibigan ang magiting na mandirigmang si Lakan Galing at ang magandang si Rosita.\n\nSumiklab ang digmaan sa pagitan ng kanilang mga lipi. Bago sumabak sa labanan, nagbitiw sila ng sagradong panata sa isa\'t isa: "Sumpa kita, pag-ibig ko\'y wagas hanggang libingan."\n\nNamatay si Lakan Galing sa digmaan, at dahil sa matinding pangungulila ay pumanaw rin si Rosita habang hawak ang panyong handog ng kasintahan.\n\nInilibing sila nang magkatabi, at mula sa kanilang libingan ay tumubo ang mababangong puting bulaklak na tinawag na Sampaguita, hango sa kanilang sumpaan.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_3.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 4,
        cloudId: 'alamat_4',
        title: 'Ang Alamat ng Kasoy',
        description: 'The Legend of the Cashew seed that wished to see the outside world.',
        content: 'Sa isang mahiwagang gubat, nagdaos ng isang masayang pagtitipon ang mga hayop at halaman sa pangunguna ng mabait na Diwata.\n\nIsang munting buto ng kasoy na nasa loob pa ng bunga ang narinig ang awitan at tawanan sa labas. Nanalangin ito sa Diwata na ilabas siya upang masilayan ang ganda ng kalikasan.\n\nNaawa ang Diwata at ipinagkaloob ang hiling: inilagay ang buto sa labas ng bunga ng kasoy.\n\nNgunit dumating ang matinding unos at unos ng kidlat at ulan. Nanginginig sa lamig at takot ang buto at ninais na bumalik sa loob, ngunit hindi na maibabalik ang orihinal na anyo. Mula noon, ang buto ng kasoy ay nanatili sa labas bilang aral sa pagiging kontento.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_4.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 5,
        cloudId: 'alamat_5',
        title: 'Ang Alamat ng Gagamba',
        description: 'The Legend of the Spider and the lesson of humility against pride.',
        content: 'May isang dalagang manghahabi na nagngangalang Amba na tanyag sa buong kapuluan dahil sa pambihirang ganda at kinis ng kanyang mga hinahabing tela.\n\nSubalit naging labis na mapagmataas si Amba. Ipinagmalaki niya na kahit ang mga diwata at bathala ay hindi mapapantayan ang husay ng kanyang mga kamay.\n\nIsang matandang pulubi ang lumapit sa kanyang dampa at humingi ng payak na kasuotan, ngunit tinaboy lamang ito ni Amba nang may panunuya.\n\nNagbagong-anyo ang matanda bilang isang makapangyarihang Diwata. Bilang parusa sa kanyang kayabangan, ginawang maliit na nilalang si Amba na walang tigil na naghahabi ng sapot sa mga sulok—ang unang gagamba.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_5.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 6,
        cloudId: 'alamat_6',
        title: 'Ang Alamat ng Araw at Buwan',
        description: 'The Legend of the Sun and Moon and why they chase each other across the sky.',
        content: 'Noong simula ng daigdig, mag-asawa ang Araw at ang Buwan at namumuhay sila nang masaya kasama ang kanilang mga anak na munting bituin.\n\nIsang araw, bago umalis ang Araw upang magbigay-liwanag, mahigpit niyang pinagbilinan ang Buwan na bantayan at alagaan ang kanilang mga anak nang may pag-iingat.\n\nNagkaroon ng matinding hindi pagkakaunawaan ang mag-asawa nang hindi sinasadyang mapaso ng Araw ang ilang bituin dahil sa kanyang naglalagablab na init.\n\nSa galit ng Buwan, lumayo siya at nagtago sa kailaliman ng kalawakan. Mula noon, patuloy na hinahabol ng Araw ang Buwan sa langit, na lumilikha ng palitan ng araw at gabi.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_6.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 7,
        cloudId: 'alamat_7',
        title: 'Ang Alamat ng Paru-paro',
        description: 'The Legend of the Butterfly and the transformation of the vain sister.',
        content: 'May dalawang magkapatid na ulila sa isang payapang nayon: si Paro na masipag at maunawain, at si Perla na ubod ng tamad at mapagmaganda sa sarili.\n\nLaging pinupuri ni Perla ang kanyang sariling anyo habang si Paro naman ang nagbabanat ng buto sa pagtatanim at paglilinis ng kanilang munting bakuran.\n\nIsang araw, dumalaw ang isang engkantada sa anyo ng matandang uhaw. Buong pusong pinatuloy at pinainom ni Paro ang panauhin, samantalang kinutya naman ito ni Perla dahil marungis.\n\nGinawaran ng gantimpala ng engkantada si Paro at binigyan ng aral si Perla: ginawa siyang isang uod na kinailangang gumapang sa lupa bago maging magandang paru-paro upang matutuhan ang tunay na kahulugan ng ganda at kababaang-loob.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_7.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 8,
        cloudId: 'alamat_8',
        title: 'Ang Alamat ng Palay',
        description: 'The Legend of Rice and how the gift of agriculture nourished early humans.',
        content: 'Noong unang panahon, hindi pa marunong magsaka ang mga tao. Umaasa lamang sila sa pangangaso at pitas ng prutas sa gubat na madalas kapusin.\n\nNang magkaroon ng matinding tagtuyot, nagutom ang mga bata at matatanda. Nanalangin ang pinuno ng tribo sa Diyos ng Kalikasan para sa kaligtasan ng kanyang nasasakupan.\n\nBumaba ang isang bathala at nagdala ng ginintuang butil. Tinuruan niya ang mga tao kung paano ihanda ang lupa, magtanim sa putik, at maghintay nang may pagtitiyaga.\n\nNang anihin ang gintong halaman, naging masaganang pagkain ito na nagbigay-lakas sa lahat. Tinawag itong palay, sagisag ng sipag at pagkakaisa.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_8.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 9,
        cloudId: 'alamat_9',
        title: 'Ang Alamat ng Pinya',
        description: 'The Legend of the Pineapple and the girl Pinang who never looked with her eyes.',
        content: 'Si Pinang ay nag-iisang anak ng masipag na si Aling Rosa. Mahal na mahal ni Aling Rosa si Pinang kaya halos hindi niya ito pinagagawa sa bahay.\n\nLumaki si Pinang na tamad at palaasa. Tuwing may ipapahanap ang ina, lagi itong nagtatanong nang hindi muna tinitingnan ang paligid.\n\nIsang araw ay nagkasakit nang malubha si Aling Rosa at nakiusap kay Pinang na magluto ng lugaw. Ngunit hindi mahanap ni Pinang ang sandok at nagreklamo nang nagreklamo.\n\nSa sama ng loob, nasabi ng ina: "Sana ay magkaroon ka ng maraming mata upang makita mo ang iyong hinahanap!" Nang gumaling ang ina, nawala si Pinang at may tumubong prutas sa bakuran na may daan-daang mata—ang pinya.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_9.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 10,
        cloudId: 'alamat_10',
        title: 'Ang Alamat ng Bahaghari',
        description: 'The Legend of the Rainbow and the harmony of diverse colors.',
        content: 'Noong mga unang araw ng sandaigdigan, nagkaroon ng malaking pagtatalo ang mga kulay: Pula, Kahel, Dilaw, Lunti, Bughaw, Indigo, at Lila.\n\nBawat isa sa kanila ay nagmamalaki na sila ang pinakamahalaga at pinakamaganda sa lahat. Dumilim ang langit at nagalit ang Ulan dahil sa kanilang alitan.\n\nBumuhos ang malakas na bagyo na muntik nang magpawi sa kanilang liwanag. Napagtanto ng mga kulay na kapag nag-iisa sila ay mahina, ngunit kapag magkakasama ay kayang magbigay-pag-asa.\n\nHawak-kamay silang tumindig nang magkasama sa himpapawid pagkatapos ng unos. Nabuo ang arko ng Bahaghari bilang tanda ng kapayapaan at pagkakaisa sa gitna ng pagkakaiba-iba.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_10.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 41,
        cloudId: 'alamat_11',
        title: 'Ang Alamat ng Mangga',
        description: 'The Legend of the Mango fruit shaped like a heart, symbolizing eternal love.',
        content: 'Noong unang panahon, may mag-asawang naninirahan sa isang liblib na baryo na kilala sa kanilang wagas at busilak na pag-iibigan.\n\nNang magkasakit at pumanaw ang asawa, labis na nagluksa ang lalaki at inilibing ang kabiyak sa gitna ng kanilang bakuran, na patuloy niyang inaalagaan at dinidiligan ng kanyang mga luha.\n\nMakalipas ang ilang buwan, may sumibol na isang luntiang puno na may mababangong bulaklak. Nang mamunga ito, naging hugis-puso ang mga bunga na nagiging matingkad na dilaw kapag hinog na.\n\nNang tikman ng mga kanayon ang prutas, natuklasan nilang kasingtamis ito ng wagas na pag-ibig ng mag-asawa. Tinawag nila itong mangga, sagisag ng pusong tapat at mapagmahal.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_1.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 42,
        cloudId: 'alamat_12',
        title: 'Ang Alamat ng Bundok Mayon',
        description: 'The Legend of Mount Mayon, the tragic love of Daragang Magayon and Pangaronon.',
        content: 'Sa mayamang lupain ng Kabikulan, nabuhay ang isang dalagang ubod ng ganda na nagngangalang Daragang Magayon, anak ng iginagalang na si Rajah Makusog.\n\nMaraming lakan at mandirigma ang sumuyo sa kanya, ngunit ang nagpatibok ng kanyang puso ay ang matapang at marangal na mandirigmang si Pangaronon mula sa malalayong ilog.\n\nSubalit naging sakim at mainggitin ang mayabang na si Pagtuga, na nagbantang papatayin ang ama ni Magayon kung hindi ito pakakasal sa kanya. Sumiklab ang madugong labanan upang iligtas ang rajah.\n\nSa gitna ng digmaan, tinamaan ng ligaw na sibat si Magayon at pumanaw rin si Pangaronon sa kanyang tabi. Mula sa pinaglibingan sa dalawa, dahan-dahang tumubo ang isang perpektong hugis-kono na bulkan—ang tanyag na Bulkang Mayon.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_2.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 43,
        cloudId: 'alamat_13',
        title: 'Ang Alamat ng Ampalaya',
        description: 'The Legend of the Bitter Gourd that coveted the virtues of other vegetables.',
        content: 'Sa hardin ng Sariwa, masayang naninirahan ang mga gulay tulad nina Kalabasa, Kamatis, Luya, at Talong na may sari-sariling kulay, bango, at lasa.\n\nNgunit may isang maputlang gulay na labis na nainggit sa katangian ng kanyang mga kasama. Nagpasiya siyang magnakaw sa kalaliman ng gabi.\n\nKinuha niya ang tamis ni Kalabasa, ang kapulahan ni Kamatis, ang anghang ni Luya, at ang kinis ni Talong. Nang sumunod na araw, ipinagyabang niya ang kanyang bagong anyo.\n\nNalaman ng Diwata ng Halaman ang kanyang kasakiman. Bilang parusa, pinagsama-sama ang lahat ng ninakaw sa kanyang katawan na naging kulubot at mapait. Mula noon, tinawag siyang Ampalaya, paalala na ang inggit ay nagdudulot ng kapaitan.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_3.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 44,
        cloudId: 'alamat_14',
        title: 'Ang Alamat ng Alitaptap',
        description: 'The Legend of the Firefly that carried small beacons of light through dark valleys.',
        content: 'Noong unang panahon sa isang lambak na napaliligiran ng matatayog na bundok, labis na kinatatakutan ng mga taganayon ang madidilim na gabi.\n\nIsang mabait na batang nagngangalang Tala ang laging nagdarasal sa mga bathala upang magkaroon ng liwanag ang mga naliligaw na manlalakbay sa kagubatan.\n\nNang magkaroon ng matinding bagyo, nawala ang ilang bata sa gubat. Hindi nagdalawang-isip si Tala na lumusong sa ulan at dilim bitbit ang munting ilawan upang sila ay hanapin.\n\nNang mahulog sa bangin si Tala, dininig ng mga diwata ang kanyang sakripisyo. Ginawa nilang daan-daang maliliit na insektong may umiilaw na buntot ang kanyang ilawan upang patuloy na magbigay-gabay sa kadiliman—ang mga alitaptap.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_4.jpg',
        category: 'Alamat',
      ),
      Story(
        id: 45,
        cloudId: 'alamat_15',
        title: 'Ang Alamat ng Rosas',
        description: 'The Legend of the Rose and the maiden Rosa whose beauty was shielded by thorns.',
        content: 'May isang marikit na dalaga na nagngangalang Rosa na kilala sa buong bayan dahil sa kanyang kahinahunan, kagandahang-asal, at pagiging matulungin sa kapwa.\n\nMaraming mayayamang banyaga at mapagmataas na ginoo ang nagtangkang agawin ang kanyang puso sa pamamagitan ng pamimilit at pananakot, ngunit nanindigan si Rosa para sa kanyang dangal.\n\nIsang araw, tinugis si Rosa ng isang malupit na binata sa kagubatan. Nanalangin si Rosa sa kalangitan na iligtas ang kanyang kalinisan at dangal bago siya maabutan.\n\nNang makarating ang humahabol, wala na si Rosa. Sa kanyang kinatatayuan ay tumubo ang isang napakagandang pulang bulaklak na may matutulis na tinik upang protektahan ang kanyang dangal—ang unang rosas.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_5.jpg',
        category: 'Alamat',
      ),

      // ==========================================
      // CATEGORY 2: PABULA (15 Stories)
      // ==========================================
      Story(
        id: 11,
        cloudId: 'pabula_1',
        title: 'Si Pagong at si Matsing',
        description: 'The famous fable of the clever turtle and the greedy monkey.',
        content: 'Magkaibigan noon sina Pagong at Matsing. Isang araw, nakakita sila ng lumulutang na puno ng saging sa ilog at napagpasyahang hatiin ito.\n\nKinuha ni Matsing ang itaas na bahagi na may mga dahon dahil inakala niyang mabilis itong mamumunga. Ang ibabang bahagi na may mga ugat ang napunta kay Pagong.\n\nItinanim nila ang kani-kanilang bahagi. Nalanta at namatay ang kay Matsing, samantalang lumago at namunga nang hitik ang kay Pagong.\n\nNang humingi ng tulong si Pagong kay Matsing upang pitasin ang bunga, kinain lahat ni Matsing ang saging nang walang itinira. Sa tulong ng talino at liksi ng isip, nagawang maturuan ni Pagong ng aral ang tusong matsing.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_11.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 12,
        cloudId: 'pabula_2',
        title: 'Ang Inahing Manok at ang Lawin',
        description: 'The Hen and the Hawk, and why chickens endlessly scratch the ground.',
        content: 'Noong unang panahon, matalik na magkaibigan ang Inahing Manok at ang Lawin. Isang araw, may dadaluhang pista ang inahin kaya humiram siya ng magandang singsing sa lawin.\n\nBuong pusong ipinahiram ng lawin ang kanyang paboritong hiyas na may mahigpit na bilin: ingatan ito at huwag iwawala.\n\nSa kasiyahan at pagsasayaw sa pista, nalaglag ang singsing sa lupa at natabunan ng alikabok nang hindi namamalayan ng inahin.\n\nNang mabatid ng lawin ang nangyari, nagalit ito at nangakong dadagitin ang mga sisiw hangga\'t hindi nahahanap ang singsing. Kaya hanggang ngayon, ang mga manok ay walang humpay na kumakaskas sa lupa.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_12.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 13,
        cloudId: 'pabula_3',
        title: 'Si Pilandok at ang Batingaw',
        description: 'Pilandok and the magical bell trick that outsmarted the greedy royal.',
        content: 'Si Pilandok ay isang maliit na usa na kilala sa kanyang pambihirang talas ng pag-iisip at katusuhan sa kagubatan ng Palawan.\n\nIsang araw, habang nagpapahinga sa ilalim ng puno, nakita niya ang isang dambuhalang pugad ng pukyutan na nakabitin sa sanga. Lumapit ang isang sakim na maharlika na naghahanap ng kayamanan.\n\nSinabi ni Pilandok na ang pugad ay isang sagradong batingaw ng datu na ang tunog ay nagdudulot ng ginto sa sinumang magpapatunog nito gamit ang patpat.\n\nNasilaw ang maharlika sa kasakiman at pinilit si Pilandok na ipaubaya ang pagpalo. Nang paluin ng maharlika ang pugad, lumabas ang libo-libong pukyutan at hinabol siya, habang ligtas na nakalayo si Pilandok.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_13.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 14,
        cloudId: 'pabula_4',
        title: 'Ang Aso at ang Kanyang Anino',
        description: 'The greedy dog who lost his meal by coveting his own reflection.',
        content: 'Isang aso ang matagumpay na nakakuha ng isang malaking tipak ng sariwang karne mula sa palengke at masayang umuwi patungo sa kanyang tirahan.\n\nUpang makarating sa kabila, kinailangan niyang tumawid sa isang makitid na tulay sa ibabaw ng malinaw na sapa.\n\nNang tumingin siya sa tubig, nakita niya ang kanyang sariling anino na may kagat ding karne. Sa pag-aakalang ibang aso iyon na may higit na malaking karne, nag-init ang kanyang kasakiman.\n\nTumahol siya nang malakas upang takutin at agawin ang karne ng nasa tubig. Pagbuka ng kanyang bibig, nahulog ang kanyang karne sa ilog at inanod ng agos, naiwang gutom at luhaan.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_14.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 15,
        cloudId: 'pabula_5',
        title: 'Ang Uwak na Nagpanggap',
        description: 'The crow who wore peacock feathers and lost both worlds.',
        content: 'Isang itim na uwak ang labis na nainggit sa maririkit at makukulay na balahibo ng mga pabo real o peacock sa hardin ng palasyo.\n\nPinulot niya ang mga nalagas na balahibo ng pabo real at maingat na idinikit sa kanyang katawan. Nagtungo siya sa kawan ng mga pabo real at nagpanggap na kauri nila.\n\nAgad napansin ng mga pabo real ang pandaraya dahil sa kanyang tinig at galaw. Pinagtutuka nila siya at tinanggal ang mga pekeng balahibo bago itinaboy palabas.\n\nNang bumalik ang uwak sa kanyang mga kapwa uwak, tinanggihan din siya ng mga ito dahil sa pagtatakwil sa kanyang tunay na lahi. Natutuhan niya na walang maidudulot na mabuti ang pagpapanggap.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_15.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 16,
        cloudId: 'pabula_6',
        title: 'Ang Leon at ang Daga',
        description: 'The mighty lion and the tiny mouse who proved no kindness is wasted.',
        content: 'Habang nahihimbing ang hari ng kagubatan na si Leon, isang munting daga ang aksidenteng napadaan at naglaro sa kanyang malalaking paa.\n\nNagising si Leon at galit na hinuli ang munting daga upang kainin. Nagmakaawa ang daga: "Patawarin mo ako, mahal na Hari! Balang araw ay baka makaganti ako sa iyong kabutihan."\n\nNatawa si Leon sa naisip na paano siya matutulungan ng isang maliit na daga, ngunit dahil sa habag ay pinakawalan niya ito.\n\nIlang araw matapos iyon, naipit si Leon sa matibay na lambat ng mga mangangaso. Narinig ng munting daga ang ungal ng leon, dali-dali itong sumugod at nginatngat ang mga lubid hanggang sa makalaya ang hari.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_16.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 17,
        cloudId: 'pabula_7',
        title: 'Ang Palaka at ang Baka',
        description: 'The vain frog who burst trying to be as large as an ox.',
        content: 'Isang araw, nakakita ang isang maliit na palaka sa pampang ng isang dambuhalang baka na nanginginain ng damo sa damuhan.\n\nNamangha ang kanyang mga anak na palaka sa laki ng baka. Sa inggit at kayabangan, sinabi ng inang palaka: "Kaya ko ring maging kasinlaki ng hayop na iyan!"\n\nHuminga nang malalim ang inang palaka at pinagpilitang palobohin ang kanyang tiyan. "Ganito na ba ako kalaki?" tanong niya.\n\n"Hindi pa po, Inay, napakalayo pa po!" sagot ng mga anak. Patuloy na nagpigil ng hininga at nagpalobo ang palaka hanggang sa sumabog ang kanyang tiyan dahil sa labis na kayabangan at kawalan ng pagtanggap sa sarili.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_17.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 18,
        cloudId: 'pabula_8',
        title: 'Ang Kabayo at ang Kalabaw',
        description: 'The proud stallion and the humble carabao in the muddy field.',
        content: 'Isang makisig at matulin na kabayo ang madalas mangutya sa mabagal at maruming kalabaw na nag-aararo sa malawak na bukirin.\n\n"Tingnan mo ako," pagmamalaki ng kabayo, "makintab ang aking balahibo at kasimbilis ako ng hanging dumaraan!" Tahimik lamang na nagpatuloy ang kalabaw sa kanyang gawain.\n\nBumuhos ang malakas na ulan at naging malalim na putikan ang buong daanan. Kinailangang maghatid ng mabibigat na sako ng palay sa kabila ng bukid.\n\nSumubok ang kabayo ngunit mabilis na bumaon ang kanyang payat na mga paa at nadulas. Ang kalabaw naman, gamit ang matatag at malalapad na kuko, ay buong tiyagang hinila ang kariton nang walang pagod.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_18.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 19,
        cloudId: 'pabula_9',
        title: 'Ang Langgam at ang Tipaklong',
        description: 'The hardworking ant and the carefree grasshopper during rainy days.',
        content: 'Sa panahon ng tag-araw, abala ang masipag na langgam sa paghahakot at pag-iimbak ng mga butil ng pagkain patungo sa kanyang munting lungga.\n\nSamantala, ang tipaklong naman ay maghapong kumakanta, sumasayaw, at nagpapasarap sa ilalim ng init ng araw. Pinagtawanan pa niya ang langgam sa labis na pagpapagod.\n\n"Bakit ka nagtatrabaho nang ganyan? Napakaraming pagkain ngayon, magsaya ka!" paanyaya ng tipaklong. Sumagot ang langgam: "Naghahanda ako para sa tag-ulan, at dapat ay ganoon ka rin."\n\nNang dumating ang bagyo at matinding lamig, walang makitang pagkain ang nanginginig na tipaklong. Lumapit siya sa pintuan ng langgam upang humingi ng tulong, natuto ng kahalagahan ng paghahanda sa bukas.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_19.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 20,
        cloudId: 'pabula_10',
        title: 'Si Pilandok at ang Buwaya',
        description: 'How Pilandok crossed the river safely using crocodile stepping stones.',
        content: 'Gutom na gutom si Pilandok at nais niyang tumawid sa kabilang ibayo ng ilog kung saan hitik sa matatamis na prutas ang mga puno.\n\nSubalit ang ilog ay pinamumugaran ng daan-daang gutom at mababangis na buwaya na handang sumakmal sa sinumang lumapit sa tubig.\n\nTumayo si Pilandok sa pampang at sumigaw: "Mga ginoong buwaya! Ipinag-utos ng Hari na bilangin ko kayo upang mabigyan kayo ng masasarap na karne bilang handog!"\n\nNatuwa ang mga buwaya at pumila nang tuwid mula sa isang pampang hanggang sa kabila. Masayang tumalon si Pilandok sa likod ng bawat isa habang nagbibilang: "Isa, dalawa, tatlo..." hanggang sa makarating nang ligtas sa kabilang ibayo.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_20.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 46,
        cloudId: 'pabula_11',
        title: 'Ang Agila at ang Maya',
        description: 'The Eagle and the Sparrow, proving that humility and quick wits triumph over arrogance.',
        content: 'Ipinagmalaki ng Agila ang kanyang malalapad na pakpak at matatalas na kuko. Hinamon niya ang munting Maya sa isang paligsahan kung sino ang makalilipad nang pinakamataas.\n\n"Wala kang laban sa akin, maliit na ibon," wika ng Agila nang may pagkutya. Ngumiti lamang ang Maya at tinanggap ang hamon nang buong kapakumbabaan.\n\nNang pumailanglang ang Agila nang buong lakas pataas sa mga ulap, palihim na sumakay ang Maya sa likod nito nang hindi namamalayan ng malaking ibon.\n\nNang mapagod ang Agila at hindi na kayang tumaas pa, lumipad ang Maya mula sa likod nito at nagwagi sa paligsahan, na nagpatunay na ang talino ay higit sa lakas.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_6.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 47,
        cloudId: 'pabula_12',
        title: 'Ang Oso at ang Dalawang Magkaibigan',
        description: 'The Bear and the Two Travelers, revealing true friends during grave peril.',
        content: 'Dalawang magkaibigan ang sabay na naglakbay sa isang masukal na kagubatan. Nangako sila sa isa\'t isa na magdadamayan sa anumang kapahamakan.\n\nBiglang lumitaw ang isang dambuhalang oso mula sa mga puno. Sa takot ng unang kasama, mabilis itong umakyat sa mataas na sanga at nagtago, iniwang mag-isa ang kaibigan.\n\nDahil walang kakayahang umakyat, dumapa sa lupa ang naiwang kaibigan at nagpigil ng hininga na parang patay, sapagkat batid niyang hindi kumakain ng patay ang oso.\n\nInamoy ng oso ang kanyang tainga at ilong bago lumayo. Nang bumaba ang kasama at magtanong kung ano ang ibinulong ng oso, sagot niya: "Huwag daw magtiwala sa kaibigang nang-iiwan sa oras ng panganib."',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_7.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 48,
        cloudId: 'pabula_13',
        title: 'Ang Lobo at ang Ubas',
        description: 'The Fox and the Grapes, teaching that we should not despise what we cannot attain.',
        content: 'Isang gutom na lobo ang naglalakad sa ilalim ng init ng araw nang makakita siya ng mga hinog na ubas na nakabitin sa mataas na balag.\n\nTulo ang laway ng lobo habang nakatitig sa makikintab at lilang bunga. Umatras siya nang ilang hakbang at buong lakas na tumalon, ngunit hindi niya naabot ang mga ito.\n\nSumubok siya nang paulit-ulit hanggang sa manghina ang kanyang mga binti at hingalin nang husto.\n\nNang mapagtantong hindi talaga niya maaabot ang mga ubas, tumalikod siya nang may simangot at nagsabi: "Malamang ay maasim naman ang mga iyan, hindi ko na kailangang pag-aksayahan ng panahon."',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_8.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 49,
        cloudId: 'pabula_14',
        title: 'Si Kuneho at si Pagong',
        description: 'The classic race between the swift hare and the steady turtle.',
        content: 'Laging ipinangangalandakan ni Kuneho ang kanyang tulin sa pagtakbo at pinagtatawanan ang mabagal na paglakad ni Pagong sa parang.\n\nNainis si Pagong at hinamon si Kuneho sa isang karera patungo sa kabilang burol. Tinawanan lamang ito ni Kuneho at pumayag sa hamon.\n\nSa simula ng karera, mabilis na lumayo si Kuneho. Dahil sa labis na tiwala sa sarili, nagpasiya siyang umidlip sa ilalim ng malilim na puno habang hinihintay si Pagong.\n\nSamantala, tuloy-tuloy na humakbang si Pagong nang walang hinto. Nang magising si Kuneho, huli na ang lahat—nakatawid na si Pagong sa finish line.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_9.jpg',
        category: 'Pabula',
      ),
      Story(
        id: 50,
        cloudId: 'pabula_15',
        title: 'Ang Gansa na Nangingitlog ng Ginto',
        description: 'The Goose that Laid Golden Eggs, warning against greed that destroys future blessings.',
        content: 'May isang mahirap na magsasaka na nagmamay-ari ng isang pambihirang gansa. Araw-araw, nangingitlog ito ng isang maningning na gintong itlog.\n\nDahil sa itlog, unti-unting yumaman ang magsasaka. Ngunit sa pagdami ng kanyang salapi ay lalo namang tumindi ang kanyang kasakiman.\n\nNaisip ng magsasaka: "Bakit ako maghihintay ng tig-iisang itlog araw-araw? Kung kukunin ko ang lahat ng ginto sa kanyang tiyan nang sabay-sabay, magiging pinakamayaman ako sa buong mundo!"\n\nPinatay niya ang gansa at binuksan ang tiyan nito, ngunit wala siyang natagpuang ginto sa loob. Nawalan siya ng alaga at nawala ang biyaya dahil sa labis na kasakiman.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_10.jpg',
        category: 'Pabula',
      ),

      // ==========================================
      // CATEGORY 3: EPIKO (15 Stories)
      // ==========================================
      Story(
        id: 21,
        cloudId: 'epiko_1',
        title: 'Biag ni Lam-ang',
        description: 'The monumental Ilocano epic of the supernatural hero and his loyal companions.',
        content: 'Sa lambak ng Nalbuan sa Ilocos, isinilang ang pambihirang sanggol na si Lam-ang. Sa oras pa lamang ng kanyang kapanganakan, nakapagsasalita na siya at siya mismo ang pumili ng kanyang pangalan.\n\nNang magbinata, hinanap niya ang kanyang amang si Don Juan na pinaslang ng mga Igorot sa kabundukan. Gamit ang mahiwagang lakas, tinalo niya ang mga kalaban at ipinaghiganti ang ama.\n\nNiligawan ni Lam-ang ang magandang si Ines Kannoyan. Kasama ang kanyang mahiwagang tandang at aso, nagpakita siya ng mga kababalaghan na nagpatunay sa kanyang kadakilaan.\n\nBagama\'t nilamon ng dambuhalang isdang Berkahan sa dagat habang nangingisda, muli siyang nabuhay sa tulong ng kanyang tapat na mga alaga at naghari nang mapayapa.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_21.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 22,
        cloudId: 'epiko_2',
        title: 'Ang Epiko ng Ibalon',
        description: 'The ancient Bicolano epic of Handiong and the vanquishing of fierce monsters.',
        content: 'Ang Ibalon ay isang matandang epiko ng Kabikulan na naglalahad sa kabayanihan nina Baltog, Handiong, at Bantong sa pagtatanggol sa kanilang lupain.\n\nSi Baltog ang unang bayani na pumaslang sa dambuhalang baboy-ramo na si Tandayag na sumisira sa mga pananim ng mga mamamayan.\n\nSumunod si Handiong na namuno sa paglupig sa mga mababangis na buwayang may pakpak, mababangis na serpyente, at sa tusong si Oryol na may kakayahang magbago ng anyo.\n\nNang maitatag ang kapayapaan, tinuruan ni Handiong ang mga tao ng pagtatanim, paggawa ng bangka, at paghabi, na nagdala ng ginintuang panahon sa Ibalon.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_1.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 23,
        cloudId: 'epiko_3',
        title: 'Hinilawod: Ang Pakikipagsapalaran ni Labaw Donggon',
        description: 'The Panay epic of demigod brothers and their celestial quests.',
        content: 'Ang Hinilawod ang pinakamahabang epiko ng Panay, na nagkukuwento sa buhay ng tatlong magigiting na magkakapatid na anak nina Alunsina at Datu Paubari.\n\nSi Labaw Donggon, ang panganay, ay naglakbay sa malalayong lupain upang suyuin ang pinakamagagandang dilag ng kapuluan at maging ang diwata ng ilalim ng lupa na si Malitong Yawa Sinagmaling Diwata.\n\nNakipaglaban siya kay Saragnayan, ang Panginoon ng Kadiliman na hindi tinatablan ng anumang patalim dahil ang kanyang buhay ay nakatago sa katawan ng isang baboy-ramo.\n\nSa tulong ng kanyang mga anak na sina Baranugon at Asu Mangga, natunton ang lihim ni Saragnayan at napalaya ang kanilang amang bayani.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_2.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 24,
        cloudId: 'epiko_4',
        title: 'Maragtas: Ang Pagdating ng Sampung Datu',
        description: 'The legend of Bornean datus seeking freedom and friendship in Panay.',
        content: 'Noong ika-labintatlong siglo, tumakas ang sampung magigiting na datu mula sa Borneo sa pamumuno ni Datu Puti upang iwasan ang malupit na pamamahala ni Sultan Makatunaw.\n\nSumakay sila sa kanilang matitibay na balangay at tinahak ang maalon na dagat hanggang sa marating ang baybayin ng Isla ng Panay.\n\nMalugod silang sinalubong ng pinuno ng mga Ati na si Marikudo at ng kanyang asawang si Maniwantiwan. Nagkasundo ang dalawang panig sa pamamagitan ng mapayapang pakikipagkalakalan.\n\nIpinagpalit ng mga datu ang isang gintong salakot at gintong kuwintas para sa kapatagan, kung saan nagtatag sila ng maunlad na pamayanan batay sa katarungan.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_3.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 25,
        cloudId: 'epiko_5',
        title: 'Darangen: Ang Kabayanihan ni Prinsipe Bantugan',
        description: 'The Maranao epic of Prince Bantugan and his enchanted flying shield.',
        content: 'Sa kaharian ng Bumbaran, nabuhay ang pinakamatapang at pinakagwapong mandirigma na si Prinsipe Bantugan, kapatid ng naghaharing hari.\n\nNaging bantog si Bantugan dahil sa kanyang mahiwagang kampilan at lumilipad na kalasag na kayang magtanggol sa kaharian laban sa libo-libong mananakop.\n\nSa inggit ng kanyang kapatid na hari, ipinagbawal nito na kausapin si Bantugan ng sinumang mamamayan, dahilan upang maglakbay nang malayo ang prinsipe hanggang sa magkasakit at pumanaw sa ibang bayan.\n\nNang malaman ng kanyang kapatid ang pagkakamali, dinalaw nila ang langit upang bawiin ang kaluluwa ni Bantugan at muling ibalik sa buhay upang ipagtanggol ang Bumbaran sa huling labanan.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_4.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 26,
        cloudId: 'epiko_6',
        title: 'Hudhud ni Aliguyon',
        description: 'The sacred Ifugao chant of valor, reconciliation, and lasting peace.',
        content: 'Sa nayon ng Hannanga sa bulubundukin ng Cordillera, lumaki si Aliguyon na isang magiting na mandirigma na dalubhasa sa paghawak ng sibat at panangga.\n\nHinamon niya si Pumbakhayon, ang pinakamahusay na mandirigma ng kalabang nayon ng Daligdigan. Nagsagupa ang dalawang bayani sa gitna ng hagdan-hagdang palayan.\n\nTumagal ang kanilang labanan nang mahigit tatlong taon. Bawat sibat na ihagis ng isa ay nasasalo at muling ibinabalik ng isa nang may pambihirang gilas nang walang sinumang nasusugatan.\n\nSa huli, napuno ng paghanga ang dalawa sa giting ng isa\'t isa. Nagkasundo silang magkapatid sa pamamagitan ng kasal sa kanilang mga kapatid, na nagbunga ng pangmatagalang kapayapaan sa buong kabundukan.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_5.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 27,
        cloudId: 'epiko_7',
        title: 'Tuwaang: Ang Bayani ng Kuaman',
        description: 'The Manobo epic of Tuwaang riding the lightning to rescue the maiden.',
        content: 'Si Tuwaang ang dakilang pinuno ng mga Manobo sa Kuaman na may kapangyarihang maglakbay sakay ng kidlat at magpalipad ng hangin.\n\nNakatanggap siya ng balita na ang magandang Dalaga ng Buhong na Langit ay tinutugis ng dambuhalang Higante ng Pangumanon dahil sa pagtanggi sa alok nitong kasal.\n\nNagtungo si Tuwaang sa kuta ng higante upang ipagtanggol ang dalaga. Nagkaroon ng madugong labanan kung saan pinutol ni Tuwaang ang mga bundok at pinatigil ang mga ilog.\n\nGamit ang kanyang mahiwagang gintong sinulid, iginapos niya ang higante at dinala ang kanyang mga nasasakupan patungo sa Katuusan, isang paraiso kung saan walang kamatayan at gutom.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_6.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 28,
        cloudId: 'epiko_8',
        title: 'Sandayo: Ang Bayani ng Subanen',
        description: 'The Subanen epic of the hero born under radiant celestial beams.',
        content: 'Isinilang si Sandayo sa gitna ng nakasisilaw na liwanag ng araw sa kaharian ng Tubig Liyasan. Sa unang araw pa lamang ng kanyang buhay ay nakatindig na siya nang buong tapang.\n\nBiniyayaan siya ng isang mahiwagang panyo na kayang lumipad at magsilbing pananggalang laban sa anumang masamang kapangyarihan.\n\nNang salakayin ng mga higanteng halimaw ang mga karatig-bayan, naglakbay si Sandayo sa pitong dagat upang puksain ang kasamaan at ibalik ang kapayapaan sa mga Subanen.\n\nPinamunuan niya ang kanyang sambayanan nang may dangal, katarungan, at pagmamahal sa kalikasan, naging huwaran ng tunay na pamumuno.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_7.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 29,
        cloudId: 'epiko_9',
        title: 'Agyu: Ang Paglalakbay sa Nalandangan',
        description: 'The Ilianon epic of Agyu guiding his people to the promised paradise.',
        content: 'Nang apihin ng mga dayuhang pinuno ang mga Ilianon dahil sa buwis na hindi makatarungan, pinamunuan ni Agyu ang kanyang mga kapatid at kababayan sa isang banal na paglalakbay.\n\nIpinagtanggol ni Agyu at ng kanyang bunsong kapatid na si Banlak ang kanilang kawan laban sa mga humahabol na kawal sa mga bangin at kagubatan ng Mindanao.\n\nNaranasan nila ang gutom at hirap, ngunit hindi nawalan ng pag-asa si Agyu. Nanalangin siya sa mga diwata para sa gabay ng kanilang mga ninuno.\n\nSa wakas, narating nila ang Nalandangan, isang mahiwagang lupain kung saan ang mga ilog ay gatas at pulot-pukyutan, at ang lahat ay nabubuhay nang malaya at ligtas.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_8.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 30,
        cloudId: 'epiko_10',
        title: 'Kudaman ng Palawan',
        description: 'The peaceful epic of Kudaman and the sacred bird of brotherhood.',
        content: 'Si Kudaman ay isang mabait at mapayapang pinuno sa gitnang Palawan na nagtataglay ng banal na ibong Kalow.\n\nHindi siya humahawak ng sandata upang maghasik ng karahasan; sa halip, ginagamit niya ang diplomasya at makatwirang pag-uusap upang ayusin ang sigalot ng mga tribu.\n\nNang dumating ang dayuhang si Ilanun upang manggulo sa kanilang kapuluan, nagdaos si Kudaman ng isang sagradong seremonya ng inuman at kapatiran.\n\nSa pamamagitan ng kanyang karunungan at kabaitan, nagawa niyang gawing kaibigan ang dating kaaway nang walang dumanak na dugo, na nagpatunay na ang kapayapaan ang pinakadakilang tagumpay.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_9.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 51,
        cloudId: 'epiko_11',
        title: 'Bidasari: Ang Epiko ng Maguindanao',
        description: 'The enchanted tale of maiden Bidasari whose life was tied to a golden fish.',
        content: 'Sa kaharian ng Kembayat, isinilang ang magandang sanggol na si Bidasari. Upang iligtas siya sa pagsalakay ng dambuhalang ibong Garuda, inilagay siya ng kanyang mga magulang sa isang bangka sa ilog.\n\nNatagpuan siya ng isang mayamang mangangalakal at inaruga bilang tunay na anak. Ang buhay at hininga ni Bidasari ay mahiwagang nakatali sa isang gintong isda sa lawa.\n\nNang mabatid ng mainggiting Reyna Lila Sari ang pambihirang ganda ni Bidasari, pinahirapan niya ito at kinuha ang gintong isda upang mapanatiling tulog ang dalaga sa araw.\n\nNang matuklasan ng matalinong Sultan Raden Mangindra ang lihim ng isda, iniligtas niya si Bidasari, pinarusahan ang masamang reyna, at pinakasalan ang mabait na dalaga.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_11.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 52,
        cloudId: 'epiko_12',
        title: 'Indarapatra at Sulayman',
        description: 'The heroic brothers of Maguindanao who defeated four terrible monsters.',
        content: 'Noong sinaunang panahon, naghari ang apat na kakila-kilabot na halimaw sa lupain ng Maguindanao: si Kurita na maraming kamay, si Tarabusaw na mukhang tao, ang dambuhalang ibong Pah, at ang ibong may pitong ulo na si Balbal.\n\nNang mabalitaan ito ni Haring Indarapatra ng Mantapuli, inatasan niya ang kanyang magiting na kapatid na si Prinsipe Sulayman na lipulin ang mga salot.\n\nBuong tapang na pinaslang ni Sulayman ang unang tatlong halimaw, ngunit nabagsakan siya ng pakpak ng ibong Pah at binawian ng buhay.\n\nDumating si Haring Indarapatra, binuhay ang kapatid sa pamamagitan ng banal na tubig, at magkasama nilang nilupig ang huling halimaw upang ibalik ang kasaganaan sa kapuluan.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_12.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 53,
        cloudId: 'epiko_13',
        title: 'Ullalim: Ang Epiko ng Kalinga',
        description: 'The sacred Kalinga chants of Banna, warrior honor, and community reconciliation.',
        content: 'Sa gitna ng matatayog na bundok ng Cordillera, nagmula ang Ullalim na naglalarawan sa kabayanihan ng mandirigmang si Banna mula sa bayan ng Dulawon.\n\nBiniyayaan si Banna ng pambihirang lakas, bilis sa pagtakbo sa mga bangin, at kahusayan sa paghawak ng sibat at kalasag.\n\nNang magkaroon ng digmaan sa pagitan ng kanyang nayon at ng karatig-tribo, ipinamalas ni Banna ang kanyang katapangan hindi lamang sa pakikipaglaban kundi sa pag-aalay ng kapayapaan.\n\nSa pamamagitan ng kanyang giting at makatarungang paninindigan, napagkasundo niya ang mga pinuno ng nayon sa isang sagradong kasunduan ng Bodong o kapayapaan.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_13.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 54,
        cloudId: 'epiko_14',
        title: 'Ang Pakikipagsapalaran ni Humadapnon',
        description: 'The Panay epic of Humadapnon sailing the Golden Boat through enchanted seas.',
        content: 'Si Humadapnon ang pangalawang kapatid ni Labaw Donggon sa epikong Hinilawod ng Panay, na naglakbay sakay ng kanyang mahiwagang gintong bangka upang suyuin ang magandang si Nagmalitong Yawa.\n\nSa kanyang paglalayag sa karagatan, naakit at nabihag siya ng mga engkantadang binukot sa Tarangban, isang mahiwagang yungib na puno ng pang-aakit at ilusyon.\n\nNang mabatid ito ng kanyang tapat na kaibigan at kapatid na si Buyung Dumalapdap, sinugod nila ang yungib at nilabanan ang mga masasamang espiritu ng dagat.\n\nNapalaya si Humadapnon mula sa sumpa at matagumpay na nakabalik sa kanyang sariling lupain dala ang karangalan at tagumpay para sa buong lahi.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_14.jpg',
        category: 'Epiko',
      ),
      Story(
        id: 55,
        cloudId: 'epiko_15',
        title: 'Tudbulul: Ang Bayani ng T\'boli',
        description: 'The sacred T\'boli epic of Tudbulul and his enchanted gong uniting the lake realm.',
        content: 'Sa magandang baybayin ng Lawa ng Sebu sa Timog Cotabato, ipinagdiriwang ang kabayanihan ni Tudbulul, ang tagapagtanggol ng mga T\'boli.\n\nMay taglay siyang mahiwagang agong na gawa sa tanso na kapag pinatugtog ay nagdudulot ng lakas sa mga mandirigma at kapayapaan sa mga nag-aalitan.\n\nNang salakayin ng mga dayuhang mandirigma ang kanilang mga kabukiran at lambak, pinamunuan ni Tudbulul ang kanyang sambayanan gamit ang kanyang ginintuang espada at sagradong panalangin.\n\nIpinagtanggol niya ang kanilang kultura, ang sining ng paghahabi ng T\'nalak, at ang kalikasan, na naging inspirasyon ng bawat salinlahi ng mga T\'boli.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_15.jpg',
        category: 'Epiko',
      ),

      // ==========================================
      // CATEGORY 4: KWENTONG BAYAN (15 Stories)
      // ==========================================
      Story(
        id: 31,
        cloudId: 'kwentong_bayan_1',
        title: 'Si Juan Tamad at ang Bayabas',
        description: 'The classic comedic tale of extreme laziness under the fruit tree.',
        content: 'Si Juan Tamad ay tanyag sa buong nayon dahil sa kanyang walang kapantay na katamaran. Ayaw niyang magbuhat ng kahit munting gamit o gumawa ng anumang gawaing-bahay.\n\nIsang mainit na hapon, nakaramdam siya ng gutom habang naglalakad sa ilalim ng isang punong bayabas na hitik sa hinog at matatamis na bunga.\n\nSa halip na umakyat sa mababang puno o kumuha ng patpat upang sungkitin ang prutas, humiga si Juan sa ilalim ng sanga at ibinuka nang malaki ang kanyang bibig.\n\nInihabilin niya ang sarili sa hangin, naghihintay na kusa na lamang malaglag ang bayabas sa kanyang bibig. Nagdaan ang gabi at araw habang nananatili siyang nakahiga, naging katatawanan at aral sa buong komunidad.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_10.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 32,
        cloudId: 'kwentong_bayan_2',
        title: 'Bakit Mataas ang Langit',
        description: 'The mythical tale of early days when the sky was near the earth.',
        content: 'Noong mga unang araw ng daigdig, ang langit ay napakababa kung kaya\'t kayang abutin ng mga tao gamit lamang ang kanilang mga kamay.\n\nMadaling magluto ang mga tao noon dahil maaari nilang isabit ang kanilang mga kaldero at ilawan sa mga ulap sa himpapawid.\n\nIsang araw, isang babae ang nagbayo ng palay sa kanyang malaking lusong gamit ang mahabang pestle o halo. Sa bawat pag-angat ng halo, tumatama ito sa mukha ng langit.\n\nNakiusap ang langit na mag-ingat siya, ngunit patuloy pa rin ang babae sa padaskol na pagbayo. Dahil sa matinding pananakit, nagpasiya ang langit na umangat nang umangat paitaas hanggang sa hindi na maabot ng mga tao.',
        isUnlocked: true,
        cost: 0,
        imageUrl: 'assets/images/stories/story_11.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 33,
        cloudId: 'kwentong_bayan_3',
        title: 'Si Maria Makiling',
        description: 'The legendary diwata who guards the pristine forests of Mount Makiling.',
        content: 'Sa mahiwagang Bundok Makiling sa Laguna, naninirahan ang isang ubod ng gandang diwata na nagngangalang Maria Makiling na tagapangalaga ng kalikasan.\n\nLikas na bukas-palad si Maria sa mga maralitang taganayon. Nag-iiwan siya ng masasarap na prutas at gulay sa paanan ng bundok upang pakinabangan ng mga nagugutom.\n\nNagpahiram din siya ng mga gintong kubyertos sa mga ikakasal na taga-nayon, sa kondisyong ibabalik ito nang buo at malinis.\n\nNgunit naging sakim ang ilang tao; sinira nila ang mga puno, nanghuli ng labis na usa, at nagnakaw ng kanyang mga gamit. Nalungkot si Maria at nagtago sa kailaliman ng bundok, ngunit patuloy niyang binabantayan ang kagubatan.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_12.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 34,
        cloudId: 'kwentong_bayan_4',
        title: 'Si Malakas at si Maganda',
        description: 'The Filipino creation legend of the first humans emerging from bamboo.',
        content: 'Noong wala pang mga tao sa daigdig, tanging ang Langit, ang Dagat, at ang ibong Manaul lamang ang namamayani sa kalawakan.\n\nNang mapagod ang ibong Manaul sa paglipad, naghagis ito ng mga bato sa dagat upang magkaroon ng mga pulo na kanyang mapagpapahingahan.\n\nIsang araw, may napansin ang ibon na isang dambuhalang kawayan na lumulutang sa dalampasigan. Tinuka niya ang biyas ng kawayan nang buong lakas.\n\nNang mahati ang kawayan, lumabas mula sa unang biyas ang isang matikas at matapang na lalaki na tinawag na Malakas, at mula sa pangalawang biyas ay ang marikit at mahinahong si Maganda, ang mga unang ninuno ng lahing Pilipino.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_13.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 35,
        cloudId: 'kwentong_bayan_5',
        title: 'Ang Sirena ng Lawa',
        description: 'The folkloric tale of the lake mermaid who protected water dwellers.',
        content: 'Sa isang liblib na baryo sa tabi ng malawak na lawa, may umiiral na lumang alamat tungkol sa isang magandang sirena na may ginintuang tinig.\n\nTuwing kabilugan ng buwan, umaawit ang sirena sa gitna ng lawa upang patulugin ang bagyo at gabayan ang mga mangingisda sa ligtas na pampang.\n\nIsang sakim na mangangalakal ang nagtangkang hulihin ang sirena gamit ang malalaking lambat na bakal upang gawing palabas sa lungsod.\n\nNang iladlad ang lambat, nagalit ang mga diwata ng tubig. Lumikha ng dambuhalang ipo-ipo sa lawa na nagwasak sa bangka ng mangangalakal, na nagpaalala sa lahat na igalang ang kabanalan ng kalikasan.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_14.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 36,
        cloudId: 'kwentong_bayan_6',
        title: 'Ang Prinsesa ng Bundok Kanlaon',
        description: 'The courageous sacrifice that subdued the fiery dragon of Negros.',
        content: 'Noong sinaunang panahon sa Pulo ng Negros, may isang marahas na dragong may pitong ulo na naninirahan sa tuktok ng Bundok Kanlaon.\n\nBawat taon, humihingi ang dragon ng handog mula sa mga mamamayan kung hindi ay bubuga ito ng kumukulong putik at apoy sa buong kabayanan.\n\nNang dumating ang taon na ang pinakamamahal na prinsesa ang kailangang ialay, isang banyagang kabalyero na nagngangalang Khan Laon ang dumating upang mag-alay ng tulong.\n\nSa tulong ng mga langgam na kumagat sa mga mata ng dragon at ng mga lawin na sumalakay sa himpapawid, napatay ni Khan Laon ang dambuhala at iniligtas ang buong kaharian.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_15.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 37,
        cloudId: 'kwentong_bayan_7',
        title: 'Si Juan at ang mga Alimango',
        description: 'Juan Tamad sending mud crabs to walk home by themselves.',
        content: 'Inutusan ng ina si Juan na pumunta sa kabayanan upang bumili ng isang basket ng matatabang alimango para sa kanilang tanghalian.\n\nBumili nga si Juan ng mga alimango. Ngunit habang naglalakad pauwi, nabigatan siya sa basket dahil sa matinding sikat ng araw.\n\nNapansin ni Juan na ang mga alimango ay may maraming paa. Naisip niya: "Yamang kayo ay may walong paa at ako ay dalawa lamang, mas mabilis kayong makakalakad pauwi kaysa sa akin!"\n\nPinakawalan niya ang mga alimango sa tabing-ilog at sinabihan: "Mauna na kayo sa bahay at sabihin kay Inay na ihanda na ang lutuan." Pag-uwi ni Juan, labis ang galit ng ina nang malamang nawala ang lahat ng alimango sa tubig.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_16.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 38,
        cloudId: 'kwentong_bayan_8',
        title: 'Ang Diwata ng Kagubatan',
        description: 'The forest guardian who taught the hunter not to take more than needed.',
        content: 'Isang mangangaso na nagngangalang Lucas ang labis na masipag ngunit may labis na kasakiman sa panghuhuli ng mga usa at baboy-damo sa gubat.\n\nHindi lamang ang kanyang pamilya ang kanyang pinapakain kundi nagtatambak siya ng karne hanggang sa mabulok ito nang walang pakinabang.\n\nIsang hapon, nakatagpo niya ang isang puting usa na may gintong sungay. Sinundan niya ito sa pinakapusod ng kagubatan hanggang sa maglaho ang usa at lumitaw ang Diwata.\n\nIpinakita ng Diwata kay Lucas ang mga umiiyak na hayop at natuyong ilog dahil sa kanyang kalupitan. Nangako si Lucas na mula noon ay tanging sapat lamang para sa pangangailangan ang kanyang kukunin.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_17.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 39,
        cloudId: 'kwentong_bayan_9',
        title: 'Ang Mahiwagang Singsing',
        description: 'The magical ring rewarded to a faithful son who protected living creatures.',
        content: 'May isang binatang ulila na nagngangalang Pedro na nagligtas ng isang aso, isang pusa, at isang ahas mula sa kapahamakan kahit siya mismo ay salat sa salapi.\n\nAng ahas pala ay anak ng Hari ng mga Engkanto sa ilalim ng lupa. Bilang pasasalamat, dinala siya sa palasyo at binigyan ng isang mahiwagang singsing.\n\nAnumang hilingin ni Pedro sa singsing ay agad na natutupad: nagkaroon siya ng pagkain para sa mga dukha at maayos na tirahan para sa mga nangangailangan.\n\nNang nakawin ng isang tusong mangangalakal ang singsing, ang nailigtas niyang aso at pusa ang nagtulungan upang mabawi ang hiyas at ibalik sa kanilang mabait na amo.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_18.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 40,
        cloudId: 'kwentong_bayan_10',
        title: 'Ang Pulong Lumubog',
        description: 'The ancient folktale of the sunken paradise and reverence for ancestral seas.',
        content: 'Noong unang panahon, may isang mayaman at magandang pulo sa gitna ng Karagatang Pasipiko kung saan ang buhangin ay pilak at ang tubig ay kristal.\n\nSubalit naging mapagmataas at sakim ang mga pinuno nito. Itinapon nila ang mga basura sa dagat at nilabag ang mga batas ng kalikasan at ng mga ninuno.\n\nNagbabala ang mga pantas na paparating ang poot ng karagatan, ngunit pinagtawanan lamang sila ng mga mayayaman at patuloy na nagdaos ng maluhong pagdiriwang.\n\nLumindol nang malakas sa kailaliman at dahan-dahang lumubog ang buong pulo sa ilalim ng asul na alon. Hanggang ngayon, sinasabing maririnig pa rin ang mga kampana ng lumubog na bayan tuwing tahimik ang gabi.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_19.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 56,
        cloudId: 'kwentong_bayan_11',
        title: 'Si Bernardo Carpio',
        description: 'The legendary giant who holds back colliding mountains to protect mankind.',
        content: 'Si Bernardo Carpio ay isang lalaking nagtataglay ng pambihirang lakas na kayang magbuhat ng dambuhalang bato at magpatag ng mga burol sa Montalban.\n\nIpinagtanggol niya ang mga mamamayan laban sa kalupitan ng mga mananakop at masasamang engkanto sa kagubatan.\n\nUpang mapigil ang kanyang kapangyarihan, nilinlang siya ng isang salamangkero at ipinaipit sa pagitan ng dalawang nag-uumpugang bundok sa San Mateo.\n\nBuong lakas na pinipigil ni Bernardo Carpio ang dalawang bundok gamit ang kanyang mga balikat. Ayon sa matatanda, sa tuwing nagpupumiglas siya upang makalaya, nagkakaroon ng lindol sa buong kapuluan.',
        isUnlocked: false,
        cost: 20,
        imageUrl: 'assets/images/stories/story_16.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 57,
        cloudId: 'kwentong_bayan_12',
        title: 'Ang Mahiwagang Palakol',
        description: 'The honest woodcutter rewarded with golden and silver axes by the water nymph.',
        content: 'Isang mahirap ngunit tapat na magtotroso ang aksidenteng nakahulog ng kanyang lumang bakal na palakol sa malalim na ilog habang nagpuputol ng kahoy.\n\nLabis siyang nalungkot dahil iyon lamang ang tanging gamit niya upang kumita para sa kanyang pamilya. Biglang lumitaw ang diwata ng ilog mula sa tubig.\n\nInilabas ng diwata ang isang gintong palakol at nagtanong: "Ito ba ang iyong palakol?" Sumagot ang lalaki: "Hindi po." Sumunod ay inilabas ang pilak na palakol, at muli siyang tumanggi.\n\nNang ilabas ang kanyang lumang palakol, masaya niya itong tinanggap. Dahil sa kanyang katapatan, ibinigay ng diwata ang ginto at pilak na palakol bilang gantimpala.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_17.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 58,
        cloudId: 'kwentong_bayan_13',
        title: 'Si Juan Tamad at ang Palayok',
        description: 'Juan Tamad buying a clay pot and expecting it to walk home on its three legs.',
        content: 'Inutusan ng ina si Juan Tamad na bumili ng palayok sa kabayanan upang magamit sa pagluluto ng kanilang ulam.\n\nNang makabili ng palayok na may tatlong paa, naramdaman ni Juan ang bigat nito habang naglalakad pauwi sa ilalim ng matinding sikat ng araw.\n\nNapansin ni Juan ang tatlong paa ng palayok at naisip: "Ako ay may dalawang paa lamang ngunit nakakalakad, bakit kailangan kitang buhatin kung ikaw ay may tatlong paa?"\n\nIbinaba niya ang palayok sa daan at sinabing: "Mauna ka nang maglakad pauwi at sabihin kay Inay na ihanda na ang apoy." Nang balikan ng galit na ina ang palayok, nabasag na ito ng mga dumaraang kariton.',
        isUnlocked: false,
        cost: 25,
        imageUrl: 'assets/images/stories/story_18.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 59,
        cloudId: 'kwentong_bayan_14',
        title: 'Ang Alamat ni Maria Sinukuan',
        description: 'The fair guardian diwata of Mount Arayat and her grove of abundance.',
        content: 'Sa Bundok Arayat sa gitna ng kapatagan ng Pampanga, nananahan ang makapangyarihang diwatang si Maria Sinukuan.\n\nAng buong bundok ay hitik sa matatamis na bungangkahoy, malulusog na usa, at malinis na bukal na bukas para sa sinumang nagugutom na manlalakbay.\n\nSubalit may mahigpit na alituntunin si Maria Sinukuan: maaaring kumain ang sinuman hangga\'t gusto sa bundok, ngunit bawal mag-uwi ng kahit isang pirasong prutas o hayop sa kapatagan.\n\nNang may mga mangangasong nagpuslit ng mga baboy-ramo at gintong prutas, naging bato at uling ang kanilang mga dala bago makababa ng bundok, nagpatunay na ang kasakiman ay walang kapupuntahan.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_19.jpg',
        category: 'Kwentong Bayan',
      ),
      Story(
        id: 60,
        cloudId: 'kwentong_bayan_15',
        title: 'Ang Diwata ng Karagatan at ang Mangingisda',
        description: 'The ocean nymph who blessed sustainable fishermen and punished dynamiters.',
        content: 'Isang matandang mangingisda na nagngangalang Mang Kanor ang araw-araw na pumapalaot gamit ang payak na bangka at bingwit nang may paggalang sa dagat.\n\nKailanman ay hindi siya gumamit ng pampasabog o lason, at lagi niyang ibinabalik sa tubig ang mga maliliit na isda upang makapagparami.\n\nIsang gabi, lumitaw sa kanyang bangka ang Diwata ng Karagatan at ginantimpalaan siya ng lambat na laging puno ng matatabang isda bilang parangal sa kanyang malasakit sa kalikasan.\n\nNang subukin ng mga mapang-abusong mangingisda na gumamit ng dinamita sa lugar, lumikha ang diwata ng malalaking alon na nagpabagsak sa kanilang mga bangka, nag-iwan ng babala sa lahat na ingatan ang karagatan.',
        isUnlocked: false,
        cost: 30,
        imageUrl: 'assets/images/stories/story_20.jpg',
        category: 'Kwentong Bayan',
      ),
    ];
  }

  static List<Question> getDefaultQuestions() {
    return [
      // Alamat 1
      Question(id: 1, storyId: 1, questionText: 'Ano ang pangalan ng mahiyain ngunit mabait na dalaga sa kwento?', optionA: 'Juana', optionB: 'Maria', optionC: 'Rosita', optionD: 'Pinang', correctOption: 'B'),
      Question(id: 2, storyId: 1, questionText: 'Ano ang nangyari sa halaman nang hawakan ito?', optionA: 'Nalanta', optionB: 'Tumiklop ang mga dahon', optionC: 'Nagbunga ng ginto', optionD: 'Nagliwanag', correctOption: 'B'),

      // Alamat 2
      Question(id: 3, storyId: 2, questionText: 'Sino ang napaibig sa mahiwagang engkanto?', optionA: 'Juana', optionB: 'Maria', optionC: 'Rosa', optionD: 'Perla', correctOption: 'A'),
      Question(id: 4, storyId: 2, questionText: 'Anong bahagi ng katawan ang iniwan ng engkanto bilang patunay ng pag-ibig?', optionA: 'Puso', optionB: 'Mga kamay', optionC: 'Buhok', optionD: 'Mata', correctOption: 'B'),

      // Alamat 3
      Question(id: 5, storyId: 3, questionText: 'Ano ang kahulugan ng salitang "Sumpa kita"?', optionA: 'Paalam na sa iyo', optionB: 'Ipinapangako ko sa iyo', optionC: 'Lumayo ka sa akin', optionD: 'Patawarin mo ako', correctOption: 'B'),
      Question(id: 6, storyId: 3, questionText: 'Anong kulay ng bulaklak ang tumubo sa libingan ng magkasintahan?', optionA: 'Pula', optionB: 'Puti', optionC: 'Dilaw', optionD: 'Asul', correctOption: 'B'),

      // Alamat 4
      Question(id: 7, storyId: 4, questionText: 'Bakit nais ng buto ng kasoy na lumabas mula sa bunga?', optionA: 'Gusto niyang tumakas sa magnanakaw', optionB: 'Nais niyang marinig at makita ang ganda ng daigdig', optionC: 'Naiinitan siya sa loob', optionD: 'Tinaboy siya ng diwata', correctOption: 'B'),
      Question(id: 8, storyId: 4, questionText: 'Ano ang aral ng Alamat ng Kasoy?', optionA: 'Laging humiling ng higit pa', optionB: 'Maging kontento at mag-isip bago humiling', optionC: 'Iwasan ang mga diwata', optionD: 'Mabilis magbago ang panahon', correctOption: 'B'),

      // Alamat 5
      Question(id: 9, storyId: 5, questionText: 'Ano ang naging kasalanan ni Amba sa kwento?', optionA: 'Pagnanakaw ng sinulid', optionB: 'Labis na kayabangan at panlalait sa kapwa', optionC: 'Pagsisinungaling sa magulang', optionD: 'Pagsira sa kalikasan', correctOption: 'B'),
      Question(id: 10, storyId: 5, questionText: 'Sa anong hayop ginawang parusa si Amba?', optionA: 'Uod', optionB: 'Gagamba', optionC: 'Paru-paro', optionD: 'Langgam', correctOption: 'B'),

      // Alamat 6
      Question(id: 11, storyId: 6, questionText: 'Ano ang kinakatawan ng mga anak nina Araw at Buwan?', optionA: 'Mga ulap', optionB: 'Mga bituin', optionC: 'Mga planeta', optionD: 'Mga bulalakaw', correctOption: 'B'),
      Question(id: 12, storyId: 6, questionText: 'Bakit nagalit ang Buwan sa Araw?', optionA: 'Dahil ayaw nitong magtrabaho', optionB: 'Dahil napaso ang mga bituin sa kanyang init', optionC: 'Dahil ninakaw nito ang liwanag', optionD: 'Dahil lumipad ito papalayo', correctOption: 'B'),

      // Alamat 7
      Question(id: 13, storyId: 7, questionText: 'Sino ang masipag at matulunging kapatid sa kwento?', optionA: 'Perla', optionB: 'Paro', optionC: 'Maria', optionD: 'Rosa', correctOption: 'B'),
      Question(id: 14, storyId: 7, questionText: 'Ano ang naging unang anyo ni Perla bago naging paru-paro?', optionA: 'Ibon', optionB: 'Uod', optionC: 'Palaka', optionD: 'Bubuyog', correctOption: 'B'),

      // Alamat 8
      Question(id: 15, storyId: 8, questionText: 'Ano ang itinuro ng bathala sa mga sinaunang tao?', optionA: 'Paggawa ng armas', optionB: 'Pagtatanim at pagsasaka ng palay', optionC: 'Panghuhuli ng mababangis na hayop', optionD: 'Paglalayag sa malalayong dagat', correctOption: 'B'),
      Question(id: 16, storyId: 8, questionText: 'Ano ang sinasagisag ng ginintuang palay?', optionA: 'Kayamanan at kasakiman', optionB: 'Sipag, tiyaga, at pagkakaisa', optionC: 'Katamaran at paghihintay', optionD: 'Kapangyarihan sa kapwa', correctOption: 'B'),

      // Alamat 9
      Question(id: 17, storyId: 9, questionText: 'Ano ang ugali ni Pinang tuwing may ipinapahanap ang kanyang ina?', optionA: 'Matiyaga niyang hinahanap', optionB: 'Nagtatanong agad nang hindi muna tinitingnan', optionC: 'Umiiyak siya at nagtatago', optionD: 'Bumabale-wala at naglalaro', correctOption: 'B'),
      Question(id: 18, storyId: 9, questionText: 'Ano ang sumibol sa bakuran na may maraming mata?', optionA: 'Bayabas', optionB: 'Pinya', optionC: 'Mangga', optionD: 'Saging', correctOption: 'B'),

      // Alamat 10
      Question(id: 19, storyId: 10, questionText: 'Ano ang naging dahilan ng pagtatalo ng mga kulay?', optionA: 'Nais nilang magkanya-kanya ng langit', optionB: 'Bawat isa ay nagmamalaking sila ang pinakamahalaga', optionC: 'Ninakaw ang kanilang liwanag', optionD: 'Ayaw nila sa ulan', correctOption: 'B'),
      Question(id: 20, storyId: 10, questionText: 'Ano ang nabuo nang magkaisa ang mga kulay pagkatapos ng bagyo?', optionA: 'Isang bagong araw', optionB: 'Bahaghari', optionC: 'Isang malaking bituin', optionD: 'Gintong ulap', correctOption: 'B'),

      // Pabula 11
      Question(id: 21, storyId: 11, questionText: 'Aling bahagi ng puno ng saging ang pinili ni Matsing?', optionA: 'Ang ugat', optionB: 'Ang itaas na may mga dahon', optionC: 'Ang balat', optionD: 'Wala siyang pinili', correctOption: 'B'),
      Question(id: 22, storyId: 11, questionText: 'Kaninong tanim ang lumago at namunga?', optionA: 'Kay Matsing', optionB: 'Kay Pagong', optionC: 'Pareho silang nalanta', optionD: 'Pareho silang namunga', correctOption: 'B'),

      // Pabula 12
      Question(id: 23, storyId: 12, questionText: 'Ano ang hiniram ng Inahing Manok sa Lawin?', optionA: 'Korona', optionB: 'Singsing', optionC: 'Kwintas', optionD: 'Panyo', correctOption: 'B'),
      Question(id: 24, storyId: 12, questionText: 'Bakit patuloy na kumakaskas sa lupa ang mga manok ngayon?', optionA: 'Naghahanap ng tubig', optionB: 'Hinahanap ang nawawalang singsing ng lawin', optionC: 'Nagtatago sa araw', optionD: 'Naglalaro sa buhangin', correctOption: 'B'),

      // Pabula 13
      Question(id: 25, storyId: 13, questionText: 'Ano ang totoong nakasabit sa sanga na sinabi ni Pilandok na batingaw?', optionA: 'Gintong kampana', optionB: 'Pugad ng pukyutan', optionC: 'Malaking prutas', optionD: 'Bungo ng kalabaw', correctOption: 'B'),
      Question(id: 26, storyId: 13, questionText: 'Bakit napaniwala ni Pilandok ang maharlika?', optionA: 'Dahil sa takot ng maharlika', optionB: 'Dahil sa kasakiman ng maharlika sa ginto', optionC: 'Dahil may kasamang sundalo si Pilandok', optionD: 'Dahil totoo ang batingaw', correctOption: 'B'),

      // Pabula 14
      Question(id: 27, storyId: 14, questionText: 'Ano ang nakita ng aso sa tubig habang tumatawid sa tulay?', optionA: 'Isang isda', optionB: 'Kanyang sariling anino na may karne', optionC: 'Isang buwaya', optionD: 'Isang bato', correctOption: 'B'),
      Question(id: 28, storyId: 14, questionText: 'Ano ang nangyari sa karne ng aso nang tumahol siya?', optionA: 'Dumami ito', optionB: 'Nahulog sa ilog at inanod ng agos', optionC: 'Naging mas malaki', optionD: 'Nakuha ng kabilang aso', correctOption: 'B'),

      // Pabula 15
      Question(id: 29, storyId: 15, questionText: 'Anong balahibo ang idinikit ng uwak sa kanyang sarili?', optionA: 'Balahibo ng agila', optionB: 'Balahibo ng pabo real (peacock)', optionC: 'Balahibo ng manok', optionD: 'Balahibo ng loro', correctOption: 'B'),
      Question(id: 30, storyId: 15, questionText: 'Bakit itinaboy ng mga kapwa uwak ang nagpanggap na uwak?', optionA: 'Dahil ninakaw ang kanilang pagkain', optionB: 'Dahil itinakwil niya ang kanyang tunay na lahi', optionC: 'Dahil hindi siya marunong lumipad', optionD: 'Dahil marumi ang kanyang pugad', correctOption: 'B'),

      // Pabula 16
      Question(id: 31, storyId: 16, questionText: 'Paano nakalaya si Leon mula sa lambat ng mangangaso?', optionA: 'Sinira niya gamit ang kanyang kuko', optionB: 'Nginatngat ng munting daga ang mga lubid', optionC: 'Tinulungan siya ng elepante', optionD: 'Dumating ang ulan at lumambot ang lubid', correctOption: 'B'),
      Question(id: 32, storyId: 16, questionText: 'Ano ang aral ng kwento ng Leon at Daga?', optionA: 'Ang malalakas lamang ang may kakayahan', optionB: 'Walang kabutihang nasasayang, kahit gaano kaliit', optionC: 'Huwag magtiwala sa mga daga', optionD: 'Mapanganib ang mangangaso', correctOption: 'B'),

      // Pabula 17
      Question(id: 33, storyId: 17, questionText: 'Sinong hayop ang labis na kinainggitan ng palaka dahil sa laki nito?', optionA: 'Kabayo', optionB: 'Baka', optionC: 'Elepante', optionD: 'Kalabaw', correctOption: 'B'),
      Question(id: 34, storyId: 17, questionText: 'Ano ang nangyari sa palaka sa pagpupumilit na magpalaki?', optionA: 'Naging kasinlaki siya ng baka', optionB: 'Sumabog ang kanyang tiyan dahil sa labis na hangin', optionC: 'Nakalipad siya sa langit', optionD: 'Naging higanteng palaka', correctOption: 'B'),

      // Pabula 18
      Question(id: 35, storyId: 18, questionText: 'Bakit nahirapan ang kabayo sa malalim na putikan?', optionA: 'Dahil mabigat ang kanyang sakay', optionB: 'Dahil mabilis bumaon ang kanyang payat na mga paa', optionC: 'Dahil natakot siya sa ulan', optionD: 'Dahil ayaw niyang maglakad', correctOption: 'B'),
      Question(id: 36, storyId: 18, questionText: 'Sino ang matagumpay na naghila sa kariton ng palay?', optionA: 'Ang asno', optionB: 'Ang kalabaw', optionC: 'Ang kabayo', optionD: 'Ang baka', correctOption: 'B'),

      // Pabula 19
      Question(id: 37, storyId: 19, questionText: 'Ano ang ginagawa ng langgam noong panahon ng tag-araw?', optionA: 'Naglalaro at nagpapakanta', optionB: 'Naghahakot at nag-iimbak ng pagkain', optionC: 'Natutulog buong araw', optionD: 'Lumalangoy sa sapa', correctOption: 'B'),
      Question(id: 38, storyId: 19, questionText: 'Ano ang sinapit ng tipaklong nang sumapit ang tag-ulan?', optionA: 'Naging mas masaya siya', optionB: 'Nagutom at ginaw dahil walang naimpok na pagkain', optionC: 'Lumipad patungo sa ibang bansa', optionD: 'Nagkaroon ng sariling lungga', correctOption: 'B'),

      // Pabula 20
      Question(id: 39, storyId: 20, questionText: 'Ano ang idinahilan ni Pilandok upang patayuin nang tuwid ang mga buwaya?', optionA: 'May paligsahan sa paglangoy', optionB: 'Bibilangin sila para sa handog na karne ng hari', optionC: 'Tuturuan silang kumanta', optionD: 'Lilinisin ang kanilang mga ngipin', correctOption: 'B'),
      Question(id: 40, storyId: 20, questionText: 'Paano nakatawid si Pilandok sa kabila ng ilog?', optionA: 'Sumakay sa bangka', optionB: 'Tumalon sa likod ng mga buwaya habang nagbibilang', optionC: 'Lumangoy nang mabilis', optionD: 'Lumipad gamit ang dahon', correctOption: 'B'),

      // Epiko 21
      Question(id: 41, storyId: 21, questionText: 'Saan nagmula ang pambihirang epiko ni Lam-ang?', optionA: 'Bicol', optionB: 'Ilocos', optionC: 'Panay', optionD: 'Mindanao', correctOption: 'B'),
      Question(id: 42, storyId: 21, questionText: 'Sino ang niligawan ni Lam-ang gamit ang tulong ng kanyang tandang at aso?', optionA: 'Maniwantiwan', optionB: 'Ines Kannoyan', optionC: 'Alunsina', optionD: 'Maria', correctOption: 'B'),

      // Epiko 22
      Question(id: 43, storyId: 22, questionText: 'Sa anong rehiyon nagmula ang epiko ng Ibalon?', optionA: 'Ilocos', optionB: 'Kabikulan (Bicol)', optionC: 'Cebu', optionD: 'Palawan', correctOption: 'B'),
      Question(id: 44, storyId: 22, questionText: 'Sino ang bayani na namuno sa paglupig sa mga lumilipad na buwaya at kay Oryol?', optionA: 'Baltog', optionB: 'Handiong', optionC: 'Bantong', optionD: 'Lam-ang', correctOption: 'B'),

      // Epiko 23
      Question(id: 45, storyId: 23, questionText: 'Bakit hindi tinatablan ng patalim si Saragnayan sa Hinilawod?', optionA: 'Dahil sa makapal niyang baluti', optionB: 'Dahil ang kanyang buhay ay nakatago sa isang baboy-ramo', optionC: 'Dahil siya ay isang multo', optionD: 'Dahil may mahiwagang kalasag siya', correctOption: 'B'),
      Question(id: 46, storyId: 23, questionText: 'Sino ang dalawang anak na nagligtas kay Labaw Donggon?', optionA: 'Baltog at Handiong', optionB: 'Baranugon at Asu Mangga', optionC: 'Aliguyon at Pumbakhayon', optionD: 'Lam-ang at Tuwaang', correctOption: 'B'),

      // Epiko 24
      Question(id: 47, storyId: 24, questionText: 'Ilang datu mula sa Borneo ang naglakbay patungong Panay?', optionA: 'Pito', optionB: 'Sampu', optionC: 'Labindalawa', optionD: 'Lima', correctOption: 'B'),
      Question(id: 48, storyId: 24, questionText: 'Ano ang ipinagpalit ng mga datu para sa kapatagan ng Panay kay Marikudo?', optionA: 'Mga kabayo at sandata', optionB: 'Gintong salakot at gintong kuwintas', optionC: 'Sako-sakong bigas at sutla', optionD: 'Mga perlas at kabibe', correctOption: 'B'),

      // Epiko 25
      Question(id: 49, storyId: 25, questionText: 'Sino ang magiting na prinsipe ng kaharian ng Bumbaran?', optionA: 'Aliguyon', optionB: 'Prinsipe Bantugan', optionC: 'Sandayo', optionD: 'Agyu', correctOption: 'B'),
      Question(id: 50, storyId: 25, questionText: 'Ano ang pambihirang gamit ni Bantugan sa pakikipaglaban?', optionA: 'Mahiwagang pana', optionB: 'Mahiwagang kampilan at lumilipad na kalasag', optionC: 'Sibad ng kidlat', optionD: 'Busal ng ginto', correctOption: 'B'),

      // Epiko 26
      Question(id: 51, storyId: 26, questionText: 'Sino ang nakatunggali ni Aliguyon sa loob ng mahigit tatlong taon?', optionA: 'Bantugan', optionB: 'Pumbakhayon', optionC: 'Saragnayan', optionD: 'Handiong', correctOption: 'B'),
      Question(id: 52, storyId: 26, questionText: 'Paano natapos ang digmaan nina Aliguyon at Pumbakhayon?', optionA: 'Sa pagkatalo at kamatayan ng isa', optionB: 'Sa pagkakaibigan at pag-iisang dibdib ng kanilang mga kapatid', optionC: 'Nawasak ang parehong nayon', optionD: 'Dumating ang mga Espanyol', correctOption: 'B'),

      // Epiko 27
      Question(id: 53, storyId: 27, questionText: 'Saan nagmula ang epikong bayani na si Tuwaang?', optionA: 'Kultura ng mga Manobo sa Kuaman', optionB: 'Kultura ng mga Tagalog', optionC: 'Kultura ng mga Ilocano', optionD: 'Kultura ng mga Waray', correctOption: 'A'),
      Question(id: 54, storyId: 27, questionText: 'Saan dinala ni Tuwaang ang kanyang mga mamamayan kung saan walang gutom at kamatayan?', optionA: 'Bumbaran', optionB: 'Katuusan', optionC: 'Ibalon', optionD: 'Hannanga', correctOption: 'B'),

      // Epiko 28
      Question(id: 55, storyId: 28, questionText: 'Sa anong pangkat-etniko sa Mindanao nagmula ang epiko ni Sandayo?', optionA: 'Maranao', optionB: 'Subanen', optionC: 'Ifugao', optionD: 'Bicolano', correctOption: 'B'),
      Question(id: 56, storyId: 28, questionText: 'Ano ang mahiwagang gamit na taglay ni Sandayo?', optionA: 'Mahiwagang panyo na lumilipad at nagtatanggol', optionB: 'Gintong singsing', optionC: 'Lumilipad na kabayo', optionD: 'Mahiwagang sungay', correctOption: 'A'),

      // Epiko 29
      Question(id: 57, storyId: 29, questionText: 'Bakit lumikas si Agyu at ang kanyang mga kababayan mula sa kanilang tirahan?', optionA: 'Dahil sa lindol', optionB: 'Dahil sa hindi makatarungang pang-aapi at buwis ng mga dayuhan', optionC: 'Dahil sa taggutom', optionD: 'Nais nilang maglakbay para sa kasiyahan', correctOption: 'B'),
      Question(id: 58, storyId: 29, questionText: 'Ano ang pangalan ng ipinangakong paraiso na narating ni Agyu?', optionA: 'Bumbaran', optionB: 'Nalandangan', optionC: 'Kuaman', optionD: 'Hannanga', correctOption: 'B'),

      // Epiko 30
      Question(id: 59, storyId: 30, questionText: 'Ano ang pangunahing pamamaraan ni Kudaman sa paglutas ng alitan?', optionA: 'Digmaan at sandata', optionB: 'Diplomasya, kapayapaan, at seremonya ng kapatiran', optionC: 'Pagtakas sa dagat', optionD: 'Paghingi ng buwis', correctOption: 'B'),
      Question(id: 60, storyId: 30, questionText: 'Anong banal na ibon ang kasama ni Kudaman?', optionA: 'Agila', optionB: 'Kalow', optionC: 'Tandang', optionD: 'Maya', correctOption: 'B'),

      // Kwentong Bayan 31
      Question(id: 61, storyId: 31, questionText: 'Ano ang ginawa ni Juan Tamad sa ilalim ng puno ng bayabas?', optionA: 'Inakyat niya ang puno', optionB: 'Humiga at ibinuka ang bibig naghihintay na mahulog ang bunga', optionC: 'Sinungkit gamit ang patpat', optionD: 'Ibinenta ang mga bayabas', correctOption: 'B'),
      Question(id: 62, storyId: 31, questionText: 'Ano ang itinuturo ng kwento ni Juan Tamad?', optionA: 'Maging matiisin sa paghihintay', optionB: 'Ang kahangalan ng labis na katamaran at kahalagahan ng pagkilos', optionC: 'Matamis ang hinog na bayabas', optionD: 'Masarap matulog sa hapon', correctOption: 'B'),

      // Kwentong Bayan 32
      Question(id: 63, storyId: 32, questionText: 'Bakit tumaas ang langit noong unang panahon?', optionA: 'Dahil sa init ng araw', optionB: 'Dahil paulit-ulit na natatamaan ng halo o pestle sa pagbayo ng palay', optionC: 'Dahil lumipad ang mga ulap', optionD: 'Dahil sa baha', correctOption: 'B'),
      Question(id: 64, storyId: 32, questionText: 'Ano ang ginagawa ng mga tao sa ulap noong mababa pa ang langit?', optionA: 'Isinasabit ang kanilang mga kaldero at ilawan', optionB: 'Ginagawang kumot', optionC: 'Kinakain nila ito', optionD: 'Tinatapakan bilang hagdan', correctOption: 'A'),

      // Kwentong Bayan 33
      Question(id: 65, storyId: 33, questionText: 'Saang bundok naninirahan ang diwatang si Maria Makiling?', optionA: 'Bundok Apo', optionB: 'Bundok Makiling sa Laguna', optionC: 'Bundok Banahaw', optionD: 'Bundok Kanlaon', correctOption: 'B'),
      Question(id: 66, storyId: 33, questionText: 'Bakit lumayo at nagtago si Maria Makiling sa kailaliman ng bundok?', optionA: 'Dahil sa ingay ng lungsod', optionB: 'Dahil sa kasakiman, pagnanakaw, at pagkasira ng kalikasan ng ilang tao', optionC: 'Nais niyang maglakbay sa ibang daigdig', optionD: 'Nawala ang kanyang kapangyarihan', correctOption: 'B'),

      // Kwentong Bayan 34
      Question(id: 67, storyId: 34, questionText: 'Saan nagmula ang unang lalaki at babae ayon sa alamat?', optionA: 'Mula sa putik ng ilog', optionB: 'Mula sa nahating biyas ng dambuhalang kawayan', optionC: 'Mula sa mga bituin sa langit', optionD: 'Mula sa puso ng isang bulaklak', correctOption: 'B'),
      Question(id: 68, storyId: 34, questionText: 'Anong ibon ang tumuka sa kawayan upang mahati ito?', optionA: 'Agila', optionB: 'Manaul', optionC: 'Kalaw', optionD: 'Pipit', correctOption: 'B'),

      // Kwentong Bayan 35
      Question(id: 69, storyId: 35, questionText: 'Kailan kadalasang maririnig ang awit ng sirena ng lawa?', optionA: 'Tuwing hatinggabi lamang', optionB: 'Tuwing kabilugan ng buwan', optionC: 'Tuwing madaling araw', optionD: 'Tuwing may bagyo lamang', correctOption: 'B'),
      Question(id: 70, storyId: 35, questionText: 'Bakit nagalit ang mga diwata ng tubig sa mangangalakal?', optionA: 'Dahil lumangoy siya nang walang paalam', optionB: 'Dahil tinangka niyang hulihin ang sirena gamit ang lambat na bakal', optionC: 'Dahil kinuha niya ang mga isda', optionD: 'Dahil nagtapon siya ng ginto', correctOption: 'B'),

      // Kwentong Bayan 36
      Question(id: 71, storyId: 36, questionText: 'Ilang ulo mayroon ang mabangis na dragon sa Bundok Kanlaon?', optionA: 'Tatlo', optionB: 'Pito', optionC: 'Sampu', optionD: 'Isa lamang', correctOption: 'B'),
      Question(id: 72, storyId: 36, questionText: 'Sino ang bayaning tumalo sa dragon at nagligtas sa prinsesa?', optionA: 'Lam-ang', optionB: 'Khan Laon', optionC: 'Bantugan', optionD: 'Tuwaang', correctOption: 'B'),

      // Kwentong Bayan 37
      Question(id: 73, storyId: 37, questionText: 'Bakit pinakawalan ni Juan ang mga biniling alimango sa tabing-ilog?', optionA: 'Dahil naawa siya sa kanila', optionB: 'Inakala niyang dahil may 8 paa sila ay kaya nilang maglakad pauwi nang mag-isa', optionC: 'Naisip niyang marumi ang mga ito', optionD: 'Nalaglag ang mga ito nang kusa', correctOption: 'B'),
      Question(id: 74, storyId: 37, questionText: 'Ano ang sinabi ni Juan sa mga alimango bago sila pakawalan?', optionA: 'Magtago sa ilalim ng bato', optionB: 'Mauna na sa bahay at sabihin sa ina na ihanda na ang lutuan', optionC: 'Lumangoy patungo sa dagat', optionD: 'Maghanap ng kanilang pagkain', correctOption: 'B'),

      // Kwentong Bayan 38
      Question(id: 75, storyId: 38, questionText: 'Anong hayop ang may gintong sungay na sinundan ng mangangasong si Lucas?', optionA: 'Baboy-damo', optionB: 'Puting usa', optionC: 'Tamaraw', optionD: 'Kabayo', correctOption: 'B'),
      Question(id: 76, storyId: 38, questionText: 'Ano ang ipinangako ni Lucas sa Diwata ng Kagubatan?', optionA: 'Hinding-hindi na muling mangangaso kailanman', optionB: 'Kukuha lamang ng sapat para sa pangangailangan nang may paggalang', optionC: 'Lilipat siya ng ibang bayan', optionD: 'Magtatanim siya ng mga puno', correctOption: 'B'),

      // Kwentong Bayan 39
      Question(id: 77, storyId: 39, questionText: 'Anong tatlong nilalang ang iniligtas ni Pedro mula sa kapahamakan?', optionA: 'Kabayo, kalabaw, at baka', optionB: 'Aso, pusa, at ahas', optionC: 'Ibon, palaka, at daga', optionD: 'Langgam, tipaklong, at uwak', correctOption: 'B'),
      Question(id: 78, storyId: 39, questionText: 'Ano ang kapangyarihan ng mahiwagang singsing na ibinigay kay Pedro?', optionA: 'Gawing bato ang kalaban', optionB: 'Tuparin ang anumang hilingin ng nagmamay-ari nito', optionC: 'Lumipad sa himpapawid', optionD: 'Makipag-usap sa mga halaman', correctOption: 'B'),

      // Kwentong Bayan 40
      Question(id: 79, storyId: 40, questionText: 'Bakit lumubog ang marangyang pulo sa ilalim ng karagatan?', optionA: 'Dahil sa isang dambuhalang bagyo lamang', optionB: 'Dahil sa kayabangan, kasakiman, at paglapastangan sa kalikasan ng mga pinuno', optionC: 'Dahil sa pagsabog ng bulkan', optionD: 'Dahil sa pagsalakay ng mga pirata', correctOption: 'B'),
      Question(id: 80, storyId: 40, questionText: 'Ano ang sinasabing maririnig pa rin sa kailaliman ng dagat tuwing tahimik ang gabi?', optionA: 'Awit ng mga sirena', optionB: 'Tunog ng mga kampana ng lumubog na bayan', optionC: 'Ungol ng dragon', optionD: 'Iyak ng mga mangangalakal', correctOption: 'B'),

      // Alamat 41
      Question(id: 81, storyId: 41, questionText: 'Saan inilibing ng lalaki ang kanyang yumaong asawa?', optionA: 'Sa bundok', optionB: 'Sa gitna ng kanilang bakuran', optionC: 'Sa tabing-ilog', optionD: 'Sa sementeryo', correctOption: 'B'),
      Question(id: 82, storyId: 41, questionText: 'Ano ang hugis ng bunga ng mangga sa kwento?', optionA: 'Bilog', optionB: 'Hugis-puso', optionC: 'Hugis-bituin', optionD: 'Hugis-buwan', correctOption: 'B'),

      // Alamat 42
      Question(id: 83, storyId: 42, questionText: 'Sino ang magiting na mandirigma na inibig ni Daragang Magayon?', optionA: 'Pagtuga', optionB: 'Pangaronon', optionC: 'Makusog', optionD: 'Handiong', correctOption: 'B'),
      Question(id: 84, storyId: 42, questionText: 'Ano ang nabuo sa pinaglibingan nina Magayon at Pangaronon?', optionA: 'Isang malalim na lawa', optionB: 'Bulkang Mayon na may perpektong hugis-kono', optionC: 'Isang gintong kweba', optionD: 'Isang isla', correctOption: 'B'),

      // Alamat 43
      Question(id: 85, storyId: 43, questionText: 'Ano ang ginawa ng gulay na naging dahilan ng kanyang kaparusahan?', optionA: 'Sinira ang hardin', optionB: 'Ninakaw ang kulay, tamis, at lasa ng ibang gulay', optionC: 'Hindi sumunod sa diwata', optionD: 'Ayaw magbunga', correctOption: 'B'),
      Question(id: 86, storyId: 43, questionText: 'Ano ang naging parusa sa ampalaya?', optionA: 'Naging maitim ang kulay', optionB: 'Naging kulubot ang balat at mapait ang lasa', optionC: 'Nalanta ang mga dahon', optionD: 'Hindi na nakapamunga', correctOption: 'B'),

      // Alamat 44
      Question(id: 87, storyId: 44, questionText: 'Ano ang dala ni Tala nang lumusong siya sa gubat upang hanapin ang mga nawawalang bata?', optionA: 'Sibat', optionB: 'Munting ilawan', optionC: 'Batingaw', optionD: 'Gintong prutas', correctOption: 'B'),
      Question(id: 88, storyId: 44, questionText: 'Sa anong nilalang ginawa ng mga diwata ang ilawan ni Tala?', optionA: 'Paru-paro', optionB: 'Mga alitaptap na may umiilaw na buntot', optionC: 'Mga bubuyog', optionD: 'Mga tutubi', correctOption: 'B'),

      // Alamat 45
      Question(id: 89, storyId: 45, questionText: 'Bakit nanalangin si Rosa sa kalangitan habang tinutugis sa gubat?', optionA: 'Upang humingi ng ginto', optionB: 'Upang iligtas ang kanyang kalinisan at dangal', optionC: 'Upang maging ibon', optionD: 'Upang magkaroon ng sandata', correctOption: 'B'),
      Question(id: 90, storyId: 45, questionText: 'Ano ang tumubo sa kinatatayuan ni Rosa na may mga tinik bilang proteksyon?', optionA: 'Sampaguita', optionB: 'Rosas', optionC: 'Gumamela', optionD: 'Makahiya', correctOption: 'B'),

      // Pabula 46
      Question(id: 91, storyId: 46, questionText: 'Saan sumakay ang munting Maya habang lumilipad paitaas ang Agila?', optionA: 'Sa mga ulap', optionB: 'Sa likod ng Agila nang hindi nito namamalayan', optionC: 'Sa isang sanga', optionD: 'Sa hangin', correctOption: 'B'),
      Question(id: 92, storyId: 46, questionText: 'Ano ang pinatunayan ng panalo ng Maya laban sa Agila?', optionA: 'Ang laki ang laging nananalo', optionB: 'Ang talino at kapakumbabaan ay higit sa lakas', optionC: 'Mas mabilis lumipad ang Agila', optionD: 'Hindi dapat magpaligsahan', correctOption: 'B'),

      // Pabula 47
      Question(id: 93, storyId: 47, questionText: 'Ano ang ginawa ng isang kaibigan nang makita ang oso?', optionA: 'Nakipaglaban sa oso', optionB: 'Umakyat sa puno at iniwan ang kasama', optionC: 'Tumakbo sa ilog', optionD: 'Sumigaw nang tulong', correctOption: 'B'),
      Question(id: 94, storyId: 47, questionText: 'Bakit dumapa at nagkunwaring patay ang naiwang kaibigan?', optionA: 'Dahil pagod na siya', optionB: 'Dahil hindi kumakain ng patay ang oso', optionC: 'Dahil natutulog siya', optionD: 'Dahil madulas ang lupa', correctOption: 'B'),

      // Pabula 48
      Question(id: 95, storyId: 48, questionText: 'Bakit hindi nakuha ng lobo ang mga ubas?', optionA: 'Dahil may bakod', optionB: 'Dahil masyadong mataas ang balag at hindi niya naabot', optionC: 'Dahil tinakot siya ng magsasaka', optionD: 'Dahil maasim talaga ang mga ito', correctOption: 'B'),
      Question(id: 96, storyId: 48, questionText: 'Ano ang sinabi ng lobo nang sumuko siya sa pagtalon?', optionA: 'Babalik ako bukas', optionB: 'Maasim naman ang mga ubas na iyon', optionC: 'Ibibigay ko na lang sa iba', optionD: 'Masarap ang ubas', correctOption: 'B'),

      // Pabula 49
      Question(id: 97, storyId: 49, questionText: 'Bakit natalo si Kuneho sa karera laban kay Pagong?', optionA: 'Nadapa siya at nasugatan', optionB: 'Dahil sa labis na kayabangan at pagtulog sa ilalim ng puno', optionC: 'Naligaw siya ng daan', optionD: 'Tinulungan ng ibang hayop si Pagong', correctOption: 'B'),
      Question(id: 98, storyId: 49, questionText: 'Ano ang naging susi sa tagumpay ni Pagong sa karera?', optionA: 'Tumakbo siya nang mabilis', optionB: 'Tuloy-tuloy at matiyagang paghakbang nang walang hinto', optionC: 'Sumakay siya sa kariton', optionD: 'Gumising siya nang maaga', correctOption: 'B'),

      // Pabula 50
      Question(id: 99, storyId: 50, questionText: 'Ano ang pambihirang ibinibigay ng gansa sa magsasaka araw-araw?', optionA: 'Pilak na balahibo', optionB: 'Isang gintong itlog', optionC: 'Masarap na gatas', optionD: 'Mahiwagang butil', correctOption: 'B'),
      Question(id: 100, storyId: 50, questionText: 'Bakit pinatay ng magsasaka ang gansa?', optionA: 'Dahil may sakit ito', optionB: 'Dahil sa kasakiman na makuha agad ang lahat ng ginto sa tiyan', optionC: 'Dahil ayaw na nitong mangitlog', optionD: 'Dahil nagutom siya', correctOption: 'B'),

      // Epiko 51
      Question(id: 101, storyId: 51, questionText: 'Sa anong nilalang mahiwagang nakatali ang buhay at hininga ni Bidasari?', optionA: 'Isang puting usa', optionB: 'Isang gintong isda sa lawa', optionC: 'Isang ibong Garuda', optionD: 'Isang mahiwagang bulaklak', correctOption: 'B'),
      Question(id: 102, storyId: 51, questionText: 'Sino ang mainggiting reyna na nagtangkang magpahamak kay Bidasari?', optionA: 'Reyna Magayon', optionB: 'Reyna Lila Sari', optionC: 'Reyna Ines', optionD: 'Reyna Juana', correctOption: 'B'),

      // Epiko 52
      Question(id: 103, storyId: 52, questionText: 'Ilang mababangis na halimaw ang nilupig nina Indarapatra at Sulayman sa Maguindanao?', optionA: 'Dalawa', optionB: 'Apat (Kurita, Tarabusaw, Pah, at Balbal)', optionC: 'Pito', optionD: 'Sampu', correctOption: 'B'),
      Question(id: 104, storyId: 52, questionText: 'Paano muling binuhay ni Indarapatra ang kanyang kapatid na si Sulayman?', optionA: 'Gamit ang mahiwagang singsing', optionB: 'Gamit ang banal na tubig', optionC: 'Sa pamamagitan ng panalangin sa bundok', optionD: 'Gamit ang gintong agong', correctOption: 'B'),

      // Epiko 53
      Question(id: 105, storyId: 53, questionText: 'Mula sa anong tribu sa bulubundukin ng Cordillera nagmula ang epiko ng Ullalim?', optionA: 'Ifugao', optionB: 'Kalinga', optionC: 'Ibaloi', optionD: 'Bontoc', correctOption: 'B'),
      Question(id: 106, storyId: 53, questionText: 'Ano ang sagradong kasunduan ng kapayapaan na itinatag ni Banna sa pagitan ng mga nayon?', optionA: 'Hinilawod', optionB: 'Bodong', optionC: 'Hudhud', optionD: 'Maragtas', correctOption: 'B'),

      // Epiko 54
      Question(id: 107, storyId: 54, questionText: 'Ano ang sinakyan ni Humadapnon sa kanyang mahiwagang paglalayag?', optionA: 'Lumilipad na kalasag', optionB: 'Mahiwagang gintong bangka', optionC: 'Dambuhalang agila', optionD: 'Banal na kabayo', correctOption: 'B'),
      Question(id: 108, storyId: 54, questionText: 'Saang mahiwagang yungib nabihag si Humadapnon bago siya iniligtas ng kapatid?', optionA: 'Katuusan', optionB: 'Tarangban', optionC: 'Nalandangan', optionD: 'Bumbaran', correctOption: 'B'),

      // Epiko 55
      Question(id: 109, storyId: 55, questionText: 'Anong sagradong instrumento ang taglay ng bayaning si Tudbulul?', optionA: 'Plawta ng kawayan', optionB: 'Mahiwagang tansong agong', optionC: 'Gitara ng kahoy', optionD: 'Batingaw ng ginto', correctOption: 'B'),
      Question(id: 110, storyId: 55, questionText: 'Anong tanyag na sining ng paghahabi ang pinangangalagaan ng mga T\'boli sa kwento?', optionA: 'Inabel', optionB: 'T\'nalak', optionC: 'Yakan', optionD: 'Hablon', correctOption: 'B'),

      // Kwentong Bayan 56
      Question(id: 111, storyId: 56, questionText: 'Saan sinasabing naipit ang higanteng si Bernardo Carpio?', optionA: 'Sa ilalim ng dagat', optionB: 'Sa pagitan ng dalawang nag-uumpugang bundok sa San Mateo', optionC: 'Sa kailaliman ng Bulkang Mayon', optionD: 'Sa gitna ng kagubatan', correctOption: 'B'),
      Question(id: 112, storyId: 56, questionText: 'Ano ang pinaniniwalaang sanhi ng lindol ayon sa kwento ni Bernardo Carpio?', optionA: 'Pagbagsak ng bulalakaw', optionB: 'Sa tuwing nagpupumiglas si Bernardo Carpio upang makalaya', optionC: 'Pagsabog ng bulkan', optionD: 'Paggalaw ng mga dragon', correctOption: 'B'),

      // Kwentong Bayan 57
      Question(id: 113, storyId: 57, questionText: 'Anong mga palakol ang unang inalok ng diwata ng ilog sa tapat na magtotroso?', optionA: 'Tansong palakol', optionB: 'Ginto at pilak na mga palakol', optionC: 'Bakal at batong palakol', optionD: 'Kahoy na palakol', correctOption: 'B'),
      Question(id: 114, storyId: 57, questionText: 'Bakit ginantimpalaan ng diwata ang magtotroso?', optionA: 'Dahil sa kanyang lakas', optionB: 'Dahil sa kanyang katapatan sa pag-amin sa tunay niyang palakol', optionC: 'Dahil magaling siyang lumangoy', optionD: 'Dahil binayaran niya ang diwata', correctOption: 'B'),

      // Kwentong Bayan 58
      Question(id: 115, storyId: 58, questionText: 'Bakit pinabayaan ni Juan Tamad ang palayok na maglakad nang mag-isa?', optionA: 'Dahil ayaw niyang lutuin ang ulam', optionB: 'Dahil may tatlong paa ito at inakala niyang mas mabilis makalalakad kaysa sa kanya', optionC: 'Dahil natakot siya sa palayok', optionD: 'Dahil madulas ang daan', correctOption: 'B'),
      Question(id: 116, storyId: 58, questionText: 'Ano ang nangyari sa palayok na iniwan ni Juan sa daan?', optionA: 'Nakauwi ito sa bahay', optionB: 'Nabasag ito ng mga dumaraang kariton', optionC: 'Kinuha ng magnanakaw', optionD: 'Lumipad paitaas', correctOption: 'B'),

      // Kwentong Bayan 59
      Question(id: 117, storyId: 59, questionText: 'Saang bundok naninirahan ang diwatang si Maria Sinukuan?', optionA: 'Bundok Makiling', optionB: 'Bundok Arayat sa Pampanga', optionC: 'Bundok Banahaw', optionD: 'Bundok Kanlaon', correctOption: 'B'),
      Question(id: 118, storyId: 59, questionText: 'Ano ang mahigpit na alituntunin ni Maria Sinukuan sa mga bisita ng bundok?', optionA: 'Bawal uminom ng tubig', optionB: 'Maaaring kumain doon ngunit bawal mag-uwi ng prutas o hayop', optionC: 'Bawal magsalita', optionD: 'Kailangang mag-iwan ng ginto', correctOption: 'B'),

      // Kwentong Bayan 60
      Question(id: 119, storyId: 60, questionText: 'Paano nangingisda si Mang Kanor nang may paggalang sa kalikasan?', optionA: 'Gumagamit ng dinamita', optionB: 'Gumagamit ng payak na bangka at bingwit at ibinabalik ang maliliit na isda', optionC: 'Gumagamit ng lason', optionD: 'Nagtatapon ng lambat na bakal', correctOption: 'B'),
      Question(id: 120, storyId: 60, questionText: 'Ano ang ginawa ng diwata sa mga mapang-abusong mangingisda na gumamit ng dinamita?', optionA: 'Binigyan ng ginto', optionB: 'Lumikha ng malalaking alon na nagpabagsak sa kanilang bangka', optionC: 'Tinuruan silang lumangoy', optionD: 'Pinatawad sila agad', correctOption: 'B'),
    ];
  }
}

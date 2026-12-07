/-
Erdős problem 850 (Erdős–Woods), bounded: there are no x ≠ y ≤ N with
  rad(x) = rad(y), rad(x+1) = rad(y+1), rad(x+2) = rad(y+2)
(stated with `Nat.primeFactors`, exactly as in Formal Conjectures `Erdos850.erdos_850`).

Idea. If x < y is a solution and p ∣ y + i is prime, then p ∣ x + i, so p ∣ y − x.
Hence every squarefree divisor b of y + i divides y − x, and so does lcm(b₀, b₁, b₂).
So lcm(b₀, b₁, b₂) ≤ y − x < y. The kernel checks, for every y in range, explicit squarefree
divisors bᵢ of y + i (equal to rad(y + i)) with lcm(b₀, b₁, b₂) ≥ y. Only kernel arithmetic is
used (`decide +kernel`); no `native_decide`, no `sorry`.
-/
import Mathlib

namespace Erdos850Bound

/-- Candidate squarefree divisor of `n`: `gcd n M` times the cofactor left after removing
the `M`-smooth part `gcd n MK`. -/
def bval (M MK n : ℕ) : ℕ := Nat.gcd n M * (n / Nat.gcd n MK)

/-- Per-number check: the cofactor has no prime factor ≤ B (`gcd · F = 1`), is `< B²`,
and `bval` divides `n`. -/
def okN (F M MK B2 n : ℕ) : Bool :=
  Nat.beq (Nat.gcd (n / Nat.gcd n MK) F) 1 && Nat.blt (n / Nat.gcd n MK) B2 &&
    Nat.beq (n % bval M MK n) 0

def okY (F M MK B2 y : ℕ) : Bool :=
  okN F M MK B2 y && okN F M MK B2 (y + 1) && okN F M MK B2 (y + 2) &&
    Nat.ble y (Nat.lcm (Nat.lcm (bval M MK y) (bval M MK (y + 1))) (bval M MK (y + 2)))

/-- `checkRange … a k` checks every `y` with `a ≤ y < a + 2^k` (binary splitting keeps the
kernel's recursion depth at `k`). -/
def checkRange (F M MK B2 : ℕ) : ℕ → ℕ → Bool
  | a, 0 => okY F M MK B2 a
  | a, k + 1 => checkRange F M MK B2 a k && checkRange F M MK B2 (a + 2 ^ k) k

theorem checkRange_sound (F M MK B2 : ℕ) : ∀ k a, checkRange F M MK B2 a k = true →
    ∀ y, a ≤ y → y < a + 2 ^ k → okY F M MK B2 y = true := by
  intro k
  induction k with
  | zero =>
    intro a h y h1 h2
    rw [pow_zero] at h2
    have : y = a := by omega
    subst this
    simpa [checkRange] using h
  | succ k ih =>
    intro a h y h1 h2
    simp only [checkRange, Bool.and_eq_true] at h
    rcases Nat.lt_or_ge y (a + 2 ^ k) with hy | hy
    · exact ih a h.1 y h1 hy
    · exact ih (a + 2 ^ k) h.2 y hy (by rw [pow_succ] at h2; omega)

/-- A number with no prime factor ≤ B and below B² is 1 or prime, hence squarefree. -/
theorem rough_squarefree {B F D : ℕ} (hB : 2 ≤ B) (hF : ∀ p, p.Prime → p ≤ B → p ∣ F)
    (hg : Nat.gcd D F = 1) (hD : D < B * B) : Squarefree D := by
  rcases Nat.lt_or_ge D 2 with h | h
  · interval_cases D
    · exfalso
      rw [Nat.gcd_zero_left] at hg
      have := hF 2 Nat.prime_two hB
      rw [hg] at this
      omega
    · exact squarefree_one
  · have hp : D.minFac.Prime := Nat.minFac_prime (by omega)
    have hpd : D.minFac ∣ D := Nat.minFac_dvd D
    have hBp : B < D.minFac := by
      by_contra hle
      have h1 : D.minFac ∣ Nat.gcd D F := Nat.dvd_gcd hpd (hF _ hp (by omega))
      rw [hg] at h1
      exact hp.one_lt.ne' (Nat.dvd_one.mp h1)
    by_cases hDp : D.Prime
    · exact (Nat.prime_iff.mp hDp).squarefree
    · have hsq := Nat.minFac_sq_le_self (by omega) hDp
      have : B * B < D.minFac ^ 2 := by rw [pow_two]; exact Nat.mul_lt_mul'' hBp hBp
      omega

theorem okN_sound {B F M MK n : ℕ} (hB : 2 ≤ B) (hF : ∀ p, p.Prime → p ≤ B → p ∣ F)
    (hM : Squarefree M) (hMF : M ∣ F) (h : okN F M MK (B * B) n = true) :
    Squarefree (bval M MK n) ∧ bval M MK n ∣ n := by
  simp only [okN, Bool.and_eq_true, Nat.beq_eq, Nat.blt_eq] at h
  obtain ⟨⟨hg, hlt⟩, hmod⟩ := h
  have hDs : Squarefree (n / Nat.gcd n MK) := rough_squarefree hB hF hg hlt
  have hcop : Nat.Coprime (Nat.gcd n M) (n / Nat.gcd n MK) := by
    have h2 : Nat.Coprime (n / Nat.gcd n MK) M := Nat.Coprime.coprime_dvd_right hMF hg
    exact (Nat.Coprime.coprime_dvd_right (Nat.gcd_dvd_right n M) h2).symm
  refine ⟨?_, Nat.dvd_of_mod_eq_zero hmod⟩
  unfold bval
  exact Nat.squarefree_mul_iff.mpr
    ⟨hcop, Squarefree.squarefree_of_dvd (Nat.gcd_dvd_right n M) hM, hDs⟩

/-- A squarefree number divides `d` as soon as each of its prime factors does. -/
theorem sqf_dvd {b d : ℕ} (hb : Squarefree b) (hd : d ≠ 0)
    (h : ∀ p, p.Prime → p ∣ b → p ∣ d) : b ∣ d := by
  have hb0 : b ≠ 0 := hb.ne_zero
  rw [← Nat.factorization_le_iff_dvd hb0 hd, Finsupp.le_def]
  intro p
  by_cases hp : p.Prime
  · by_cases hpb : p ∣ b
    · have h1 : b.factorization p ≤ 1 := (Nat.squarefree_iff_factorization_le_one hb0).mp hb p
      have h2 : 1 ≤ d.factorization p := (hp.dvd_iff_one_le_factorization hd).mp (h p hp hpb)
      omega
    · simp [Nat.factorization_eq_zero_of_not_dvd hpb]
  · simp [Nat.factorization_eq_zero_of_not_prime b hp]

/-- Key lemma: in a solution with x < y, every squarefree divisor of y + i divides y − x. -/
theorem key {x y : ℕ} (hxy : x < y) (i : ℕ)
    (h : (x + i).primeFactors = (y + i).primeFactors) (b : ℕ) (hb : Squarefree b)
    (hbd : b ∣ y + i) : b ∣ y - x := by
  apply sqf_dvd hb (by omega)
  intro p hp hpb
  have hpy : p ∈ (y + i).primeFactors :=
    Nat.mem_primeFactors.mpr ⟨hp, dvd_trans hpb hbd, by omega⟩
  rw [← h] at hpy
  have hpx : p ∣ x + i := (Nat.mem_primeFactors.mp hpy).2.1
  have hsub : p ∣ (y + i) - (x + i) := Nat.dvd_sub (dvd_trans hpb hbd) hpx
  have e : y + i - (x + i) = y - x := by omega
  rwa [e] at hsub

theorem no_solution_of_check {F M MK B N k : ℕ} (hB : 2 ≤ B)
    (hF : ∀ p, p.Prime → p ≤ B → p ∣ F) (hM : Squarefree M) (hMF : M ∣ F)
    (hN : N < 1 + 2 ^ k) (hc : checkRange F M MK (B * B) 1 k = true)
    {x y : ℕ} (hxy : x < y) (hy : y ≤ N)
    (h0 : x.primeFactors = y.primeFactors) (h1 : (x + 1).primeFactors = (y + 1).primeFactors)
    (h2 : (x + 2).primeFactors = (y + 2).primeFactors) : False := by
  -- x = 0 forces y = 1, and then rad(1) ≠ rad(2)
  rcases Nat.eq_zero_or_pos x with rfl | hx0
  · have hy0 : y.primeFactors = ∅ := by rw [← h0, Nat.primeFactors_zero]
    rcases Nat.primeFactors_eq_empty.mp hy0 with h | h
    · omega
    · subst h
      have h2' : (2 : ℕ).primeFactors = ∅ := by
        rw [show (2 : ℕ) = 1 + 1 from rfl, ← h1, zero_add, Nat.primeFactors_one]
      rw [Nat.prime_two.primeFactors] at h2'
      exact Finset.singleton_ne_empty 2 h2'
  have hok := checkRange_sound F M MK (B * B) k 1 hc y (by omega) (by omega)
  simp only [okY, Bool.and_eq_true, Nat.ble_eq] at hok
  obtain ⟨⟨⟨o0, o1⟩, o2⟩, hle⟩ := hok
  obtain ⟨s0, d0⟩ := okN_sound hB hF hM hMF o0
  obtain ⟨s1, d1⟩ := okN_sound hB hF hM hMF o1
  obtain ⟨s2, d2⟩ := okN_sound hB hF hM hMF o2
  have e0 := key hxy 0 (by simpa using h0) _ s0 (by simpa using d0)
  have e1 := key hxy 1 h1 _ s1 d1
  have e2 := key hxy 2 h2 _ s2 d2
  have hl := Nat.lcm_dvd (Nat.lcm_dvd e0 e1) e2
  have := Nat.le_of_dvd (by omega) hl
  omega

/-- Generic bounded statement in the Formal Conjectures shape. -/
theorem bounded_of_check {F M MK B N k : ℕ} (hB : 2 ≤ B)
    (hF : ∀ p, p.Prime → p ≤ B → p ∣ F) (hM : Squarefree M) (hMF : M ∣ F)
    (hN : N < 1 + 2 ^ k) (hc : checkRange F M MK (B * B) 1 k = true)
    (x y : ℕ) (hxy : x ≠ y) (hx : x ≤ N) (hy : y ≤ N) :
    ¬ (x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors
      ∧ (x + 2).primeFactors = (y + 2).primeFactors) := by
  rintro ⟨h0, h1, h2⟩
  rcases Nat.lt_or_gt_of_ne hxy with h | h
  · exact no_solution_of_check hB hF hM hMF hN hc h hy h0 h1 h2
  · exact no_solution_of_check hB hF hM hMF hN hc h hx h0.symm h1.symm h2.symm

def Ml : ℕ := 21478363629567679312259319453935363565443981095452566705080452708322708236009211787527526492191887317885238962450067872570050466053446278915582600422284251638623556667474519905665795932766067302751540238304676458644604001230120803197643188971642395909492123531921468211113296322602696202570134125841947854915393736396006420067642029914921729932441016795506483727902363597394803915984006594331458185412579343431740116647560553262430
def Fl : ℕ := 657396571647001254782598706967690117136608007910349509295020914562321666491104003665887344537915216962187009043731529358450625202944816642474644353653319981975986184236382141472661381936092178534507311158142475046298692882419395290922715195866715339274800025231447792470949742245616277078238791824798804564968903559168360329693752304649558902420735743520686940580563289531597221763249955279999577183405113605770504174198629435935978946721978623753525230767099510585150357635201636478036698734126938292724062471147692940842691235819637423909891018664970862478367848541384492513431374685707614359157285138592905249852690870414368458949228149988904067530918898987027352070195769509286297702025502966248062715106302670342316057184475582761380358010841746344014810462582144129497403140021049852955717104871073980316699536100434450572947946359554807514557120707133732063065574994355714693061500518294296968748133957059396056914397685089989590512032924284816630362557314128924942893062584219712312463591635438361411377371582542659251671193092873409676646542303150795506014177174289632848429528563020335108889707044246289522916482745706574663163621744809883543376858434707272254716250768911357856566370542579823922490863801218897155022479792137343610258194044645093403117293836406834352633340664522645468241763116172884994700612456465962974352197448230442190415721578201226600172763843832737671097112787686929161034452408513432878796055972928605676951357037485217737288621842375706257109803584783620342615471659969738669359083729691272450412149170741771279810976509135783724901107393173883923329270050293910345806565974704906299662805244201421201870494233813275224608105825728947048511419563360230701495966026284665660999880139434931045907044833062101814422036083230402794801447022498225131311796023390372098664287574539061991623626120207024498465569599716322125469295062657398394037162470461640448311647226475475403472404057370931012252399598194212459560911190619199805735928761933916748350247273425332825682565882483277544703389735566640228466211710994771599771462544972114446615654054380176265396832980277574045852435979680404284394851685520929101543718704824644902554948906501713542430406582872928823780437599256927282909240954259530939357220319086051440559903576413373325240781421718369757177167844436481606291897799665219407043955699470299014718080994552937634518376319601360531905081086834013197150464245760000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000
def MKl : ℕ := 9376159902895313650654146727602951562239587431029654346200395945697828974357494060039472053516471290938692318836320493067933615593312115713214668138006622613737970283922670934426605924198738244647799424048884361857722614758351982050143544055844611128509164250644060882311235864014179044371431671503940856132725881869947015657308332859176052221871367998878606613763511062776881612565719585712680979767552390470826167619393228176121627246383678374578967246698731156086232638411557621839768736355884742251859738729727411294466401301194308083706378804422696727176292005638272020261163536240186174622169149422833652274883978017605556579999511569362422664462310146954759595198624757100563387566292205701955586312407235928940526599835478391599250870051214245347837624791492029104350208096688974101544455418898178612733428388186430918028924233303019779643749080950536214418799275024257555830492648773949199295502695775374016694198891668949567806687047362335746621661728046799132996362086039285910371986617918929892159732874260681940994934941462626775033299548611877564358029357420095353014136110086245992482714191971241802750836963557148501957018311787754820314072294080295955949834509058388738119676298777439101943789924063331013676027767030035103579214340941594057059678556045201862126791111877360913785147007954586788449752629282554288842063289464019390139454316285192711029120026472160056655838709419281016968529542425235055055098683261727211905246299848818151313526376971767494849238837445847700680431226408423858891713660994730881836453310114224472648608947956089416932103833075111891632996073620689328854627282175281434308872943083517804859026547062777020862036332610473182709283545995411496185677953000724055119792863853304860025445659533060380925293143345412642984144471986348540557428606852411739517238924945606227956489807874566399586406743071373585404990755869412803197351726612225103542396566125798690529785176539937053142636144247590917856574039723342450327045560327075717356484066856739219783722126290245476005703610373139924405517067545745332293478969257461689201840691429376210564442257145740581531551607371227794865215986888727234933264787228763075903660581337009549384958006554435258709331577464200951573607271544612991313169277919390382969174710084574100060407650686344908722549225115844716145698403411160589225451188662765374483252076026452074547957581335350566580626989274623721709541299315378481284117924318676199697271748558157741883215794440948642680238848042688555681101962387986054011229535628127933167677724123188841097213838300719949486953308526349136022181661238781167391543084576703000694609337793827993311740349834020404410418533223027796281161600798368782971571149302676068733343691970824932218497033021814896951844168288028550572603860005491172964498180805456939756644846658607785291326723272666839332402761229642294089190062844722668024719461634620912983216354980415162422216618471766680621699361668945198779649203127696293205199945949830186214055303226945644448032526268931269241931176516709610944908475590326335207604305746153582787608190700908388236096072936872463175276896454827530069697569248300710051439749773891332184450319786583568251568621295736169950542502055180178809362401228339895528086909822931133005703380976393685598037150295544838287235581929416745806564610354227473817268210887133271225943649288924948872469152367649541111850705273960556888047953776531595407530136133113854634639574976133420551606045911510175608715421089100640086940902367038935294176664586429755949733710296979708692044840293266022209967764826980343291168865864286310255927036979263135452071451290503336530445387183704900947518756340704661281861782077112945176246905215234265652683677971350757229305422671460521344416060051117487129034405035165323706116298405251212418748524913136151853522562650799764164721525068716244106443998302877500463933147419606753039513919282375896184961770730358319344637090051159313765056598494567609614443469461365842949883795523359434123802766238860899196892335287472978584891520842006170922966839372868695433991262218208107549444922960686207509438963922637426617908921168326075633214995706485727972042954663437691020247829870945693704733634279231807100636267581830677105469697697156520354526812863722549168078566398970528574858604923897024788029744712217963336719292594708668094268287731957476041824023922988787406877310761103019881707160511646903102632680120544966976719590059437577981971387311412803342049820913269903510136127276170061291312013186626638206907435915607056870811543077854688485516120014306783946595417043317981986905512458118866825208460235503968534853270630186009717670620989703962222283525138687930544985040418104954364140734328067912134936415657044872394109497843625361946664319470028059038441006225462767634390191371425405247028668535188078104251734516946147240143000055206762901305488787253016836645636770109749959161480042124936488158173671648870125394864478281432443535843041939990333028736550978599553506865806584043774176970464246509497147756452205171053502628799555339113854209125929687675910425697473368978998187594418412860107389797016361032042971440253838524597176305003286360095930277946859653739652916771042799791981746238318058364588630229144939570186119289045127149423789426459526982896822346093710708189908401854134271271321332047085595588620308690176658436090522394951985858129246269408182286060790696930016984445580701586320034783968567808321276255152275676939469320580028909466294192095314103440036337495743307523158686114183914607760829363203787325906198397730719154540757980027351635738715535716238046312660343347838449560096547682040943436042388188091560364383962186563207655320509895869822969023963241701154417824140968955890280523419560863548440831764504668599079452271732912878581766137558748601985562091321218377879687975412383931120943763978808717388963329857930308345175722231985012429340083596581379006074936770387516436415169956507195248678090853773910574591008047650046590546100431012885141865809426722010865199116568708190190554169457570779445175408269562430219208661454990209802129871957991934465361986798509052449518150754103579467164828651530713146679996595041621145204859822885894829497681660869468367261997407231609143558266155267277798889783377452838598195860852083871879912392403941234903575450875877270750405484646646624937895178703516637224028273043195773581600077038188961885410748262575855483299490293590580770205109001138147643441459431720271417250614253696485055565640820223056726076096014098937775341490631511889567685674278655159445484362491772845838596718253686543717655868072464612244408280913821962978979689193039238880823632876145857449283037315542722404832642789594108753348260941134484380555718582245296193529163215218075920188069180134895946251594740348161632076329198031192860977633631434655830057920643861200709363244962112890179129968932262226511655154061192959102605029521530029657848804988656797091882244642909080987216284734967321877971309210626825190184376638941072828922608228361592513279939501317976161008073820484291308728398213565008212389328764046525282293716162817607010975562495133654457572733998435348666804479321943413433589166151627366474517750106488550916037705227239938906559290935688041594879728057423057240779192996657170515496120436142456447014957377738490358360359805552381274121067645481593080853194145285403914845626878668807801923202228107420778865691412093954240312753359959912824552454036893761704700591925181852567966333452656825515986253779020672219879690402711756434231006505987572322453840821970395936564825105297885971371951426889968964458833026686483924583708183509655333526498458021330480576681535255279312286304491584043025515268610523366092692310331954169001234893454113048575592681075222046164080056537440467547295931699947394677801297384568000671093738902411223623446447201898459029734002306881230466949175250134076586880840627459821636221661377099682891389219765029911941521591798092716392870719511470867266775230948336154810217525555958726440206685702411212678881522904722908086450183511978822844922648206482443860540477774498930938718629245812098347659555245122551011558028773621676965437780698542909595789262907908340078922881193413819051458986706149311159794326345231212285241443508427750192186971664260548197143935030484762895255033419187641315463177352100260370987647994474018025853102802798769962620126767649731600772921711278252324362369536300664724237975673506215306474736695130349959904452024048704741571519023078731476954060666358911455258776942223184955724378832144880647096931168163201286371723440633528926567617504957700654983178306590305343920077607464895704213751871242754784551065226551474078989286372162545001986706228393753747318199891189489615187026714382186684896016571316803282378927720674557114917061894773395238672696868653586248270146624451590932124583943046256756030730435441163942122977927677773709642836521235623105421782454688406366462136372504065562602443294361792078640458392388880225488801892814269510436878278440807756621692243000000000000000000000

def Pl : List ℕ := [2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97, 101, 103, 107, 109, 113, 127, 131, 137, 139, 149, 151, 157, 163, 167, 173, 179, 181, 191, 193, 197, 199, 211, 223, 227, 229, 233, 239, 241, 251, 257, 263, 269, 271, 277, 281, 283, 293, 307, 311, 313, 317, 331, 337, 347, 349, 353, 359, 367, 373, 379, 383, 389, 397, 401, 409, 419, 421, 431, 433, 439, 443, 449, 457, 461, 463, 467, 479, 487, 491, 499, 503, 509, 521, 523, 541, 547, 557, 563, 569, 571, 577, 587, 593, 599, 601, 607, 613, 617, 619, 631, 641, 643, 647, 653, 659, 661, 673, 677, 683, 691, 701, 709, 719, 727, 733, 739, 743, 751, 757, 761, 769, 773, 787, 797, 809, 811, 821, 823, 827, 829, 839, 853, 857, 859, 863, 877, 881, 883, 887, 907, 911, 919, 929, 937, 941, 947, 953, 967, 971, 977, 983, 991, 997, 1009, 1013, 1019, 1021, 1031]

/-- Each listed `p` is prime (`gcd p (p-1)! = 1`) and does not divide the product of the rest. -/
def sqfCheck : List ℕ → Bool
  | [] => true
  | p :: l => Nat.ble 2 p && Nat.beq (Nat.gcd p (Nat.factorial (p - 1))) 1 &&
      Nat.blt 0 (l.prod % p) && sqfCheck l

theorem prime_of_gcd_fact {p : ℕ} (h2 : 2 ≤ p) (h : Nat.gcd p (Nat.factorial (p - 1)) = 1) :
    p.Prime := by
  rw [Nat.prime_def_minFac]
  refine ⟨h2, ?_⟩
  by_contra hne
  have hle : p.minFac ≤ p := Nat.minFac_le (by omega)
  have hlt : p.minFac ≤ p - 1 := by omega
  have hd : p.minFac ∣ Nat.gcd p (Nat.factorial (p - 1)) :=
    Nat.dvd_gcd (Nat.minFac_dvd p) (Nat.dvd_factorial (Nat.minFac_pos p) hlt)
  rw [h] at hd
  exact (Nat.minFac_prime (show p ≠ 1 by omega)).one_lt.ne' (Nat.dvd_one.mp hd)

theorem sqf_of_list : ∀ l : List ℕ, sqfCheck l = true → Squarefree l.prod
  | [], _ => by simp
  | p :: l, h => by
    simp only [sqfCheck, Bool.and_eq_true, Nat.blt_eq, Nat.ble_eq, Nat.beq_eq] at h
    obtain ⟨⟨⟨h2, hg⟩, hmod⟩, hrest⟩ := h
    rw [List.prod_cons]
    have hpp : p.Prime := prime_of_gcd_fact h2 hg
    have ih := sqf_of_list l hrest
    refine Nat.squarefree_mul_iff.mpr ⟨?_, (Nat.prime_iff.mp hpp).squarefree, ih⟩
    exact (Nat.Prime.coprime_iff_not_dvd hpp).mpr (fun hd => by
      have := Nat.mod_eq_zero_of_dvd hd; omega)

theorem Pl_sqf : Squarefree Pl.prod := sqf_of_list Pl (by decide +kernel)
theorem Ml_eq : Ml = Pl.prod := by decide +kernel
theorem hM1031 : Squarefree Ml := Ml_eq ▸ Pl_sqf
theorem Fl_eq : Fl = Nat.factorial 1031 := by decide +kernel
theorem Ml_dvd_Fl : Ml ∣ Fl := Nat.dvd_of_mod_eq_zero (by decide +kernel)
theorem hF1031 : ∀ p, p.Prime → p ≤ 1031 → p ∣ Fl := fun p hp hle => by
  rw [Fl_eq]; exact Nat.dvd_factorial hp.pos hle

/-! ## Main result: no solution with x, y ≤ 2^20 = 1 048 576 -/

/-- Glue two adjacent ranges: `[a, a + 2^k)` and `[b, b + 2^k)` with `b = a + 2^k`. -/
theorem cr_glue {F M MK B2 a b k : ℕ} (h1 : checkRange F M MK B2 a k = true)
    (h2 : checkRange F M MK B2 b k = true) (hb : a + 2 ^ k = b) :
    checkRange F M MK B2 a (k + 1) = true := by
  subst hb; simp [checkRange, h1, h2]

/-! The kernel checks 64 blocks of 2^14 values separately (one big `decide` runs out of memory),
then the blocks are glued into one range of length 2^20. -/

theorem c14_0 : checkRange Fl Ml MKl (1031 * 1031) 1 14 = true := by decide +kernel
theorem c14_1 : checkRange Fl Ml MKl (1031 * 1031) 16385 14 = true := by decide +kernel
theorem c14_2 : checkRange Fl Ml MKl (1031 * 1031) 32769 14 = true := by decide +kernel
theorem c14_3 : checkRange Fl Ml MKl (1031 * 1031) 49153 14 = true := by decide +kernel
theorem c14_4 : checkRange Fl Ml MKl (1031 * 1031) 65537 14 = true := by decide +kernel
theorem c14_5 : checkRange Fl Ml MKl (1031 * 1031) 81921 14 = true := by decide +kernel
theorem c14_6 : checkRange Fl Ml MKl (1031 * 1031) 98305 14 = true := by decide +kernel
theorem c14_7 : checkRange Fl Ml MKl (1031 * 1031) 114689 14 = true := by decide +kernel
theorem c14_8 : checkRange Fl Ml MKl (1031 * 1031) 131073 14 = true := by decide +kernel
theorem c14_9 : checkRange Fl Ml MKl (1031 * 1031) 147457 14 = true := by decide +kernel
theorem c14_10 : checkRange Fl Ml MKl (1031 * 1031) 163841 14 = true := by decide +kernel
theorem c14_11 : checkRange Fl Ml MKl (1031 * 1031) 180225 14 = true := by decide +kernel
theorem c14_12 : checkRange Fl Ml MKl (1031 * 1031) 196609 14 = true := by decide +kernel
theorem c14_13 : checkRange Fl Ml MKl (1031 * 1031) 212993 14 = true := by decide +kernel
theorem c14_14 : checkRange Fl Ml MKl (1031 * 1031) 229377 14 = true := by decide +kernel
theorem c14_15 : checkRange Fl Ml MKl (1031 * 1031) 245761 14 = true := by decide +kernel
theorem c14_16 : checkRange Fl Ml MKl (1031 * 1031) 262145 14 = true := by decide +kernel
theorem c14_17 : checkRange Fl Ml MKl (1031 * 1031) 278529 14 = true := by decide +kernel
theorem c14_18 : checkRange Fl Ml MKl (1031 * 1031) 294913 14 = true := by decide +kernel
theorem c14_19 : checkRange Fl Ml MKl (1031 * 1031) 311297 14 = true := by decide +kernel
theorem c14_20 : checkRange Fl Ml MKl (1031 * 1031) 327681 14 = true := by decide +kernel
theorem c14_21 : checkRange Fl Ml MKl (1031 * 1031) 344065 14 = true := by decide +kernel
theorem c14_22 : checkRange Fl Ml MKl (1031 * 1031) 360449 14 = true := by decide +kernel
theorem c14_23 : checkRange Fl Ml MKl (1031 * 1031) 376833 14 = true := by decide +kernel
theorem c14_24 : checkRange Fl Ml MKl (1031 * 1031) 393217 14 = true := by decide +kernel
theorem c14_25 : checkRange Fl Ml MKl (1031 * 1031) 409601 14 = true := by decide +kernel
theorem c14_26 : checkRange Fl Ml MKl (1031 * 1031) 425985 14 = true := by decide +kernel
theorem c14_27 : checkRange Fl Ml MKl (1031 * 1031) 442369 14 = true := by decide +kernel
theorem c14_28 : checkRange Fl Ml MKl (1031 * 1031) 458753 14 = true := by decide +kernel
theorem c14_29 : checkRange Fl Ml MKl (1031 * 1031) 475137 14 = true := by decide +kernel
theorem c14_30 : checkRange Fl Ml MKl (1031 * 1031) 491521 14 = true := by decide +kernel
theorem c14_31 : checkRange Fl Ml MKl (1031 * 1031) 507905 14 = true := by decide +kernel
theorem c14_32 : checkRange Fl Ml MKl (1031 * 1031) 524289 14 = true := by decide +kernel
theorem c14_33 : checkRange Fl Ml MKl (1031 * 1031) 540673 14 = true := by decide +kernel
theorem c14_34 : checkRange Fl Ml MKl (1031 * 1031) 557057 14 = true := by decide +kernel
theorem c14_35 : checkRange Fl Ml MKl (1031 * 1031) 573441 14 = true := by decide +kernel
theorem c14_36 : checkRange Fl Ml MKl (1031 * 1031) 589825 14 = true := by decide +kernel
theorem c14_37 : checkRange Fl Ml MKl (1031 * 1031) 606209 14 = true := by decide +kernel
theorem c14_38 : checkRange Fl Ml MKl (1031 * 1031) 622593 14 = true := by decide +kernel
theorem c14_39 : checkRange Fl Ml MKl (1031 * 1031) 638977 14 = true := by decide +kernel
theorem c14_40 : checkRange Fl Ml MKl (1031 * 1031) 655361 14 = true := by decide +kernel
theorem c14_41 : checkRange Fl Ml MKl (1031 * 1031) 671745 14 = true := by decide +kernel
theorem c14_42 : checkRange Fl Ml MKl (1031 * 1031) 688129 14 = true := by decide +kernel
theorem c14_43 : checkRange Fl Ml MKl (1031 * 1031) 704513 14 = true := by decide +kernel
theorem c14_44 : checkRange Fl Ml MKl (1031 * 1031) 720897 14 = true := by decide +kernel
theorem c14_45 : checkRange Fl Ml MKl (1031 * 1031) 737281 14 = true := by decide +kernel
theorem c14_46 : checkRange Fl Ml MKl (1031 * 1031) 753665 14 = true := by decide +kernel
theorem c14_47 : checkRange Fl Ml MKl (1031 * 1031) 770049 14 = true := by decide +kernel
theorem c14_48 : checkRange Fl Ml MKl (1031 * 1031) 786433 14 = true := by decide +kernel
theorem c14_49 : checkRange Fl Ml MKl (1031 * 1031) 802817 14 = true := by decide +kernel
theorem c14_50 : checkRange Fl Ml MKl (1031 * 1031) 819201 14 = true := by decide +kernel
theorem c14_51 : checkRange Fl Ml MKl (1031 * 1031) 835585 14 = true := by decide +kernel
theorem c14_52 : checkRange Fl Ml MKl (1031 * 1031) 851969 14 = true := by decide +kernel
theorem c14_53 : checkRange Fl Ml MKl (1031 * 1031) 868353 14 = true := by decide +kernel
theorem c14_54 : checkRange Fl Ml MKl (1031 * 1031) 884737 14 = true := by decide +kernel
theorem c14_55 : checkRange Fl Ml MKl (1031 * 1031) 901121 14 = true := by decide +kernel
theorem c14_56 : checkRange Fl Ml MKl (1031 * 1031) 917505 14 = true := by decide +kernel
theorem c14_57 : checkRange Fl Ml MKl (1031 * 1031) 933889 14 = true := by decide +kernel
theorem c14_58 : checkRange Fl Ml MKl (1031 * 1031) 950273 14 = true := by decide +kernel
theorem c14_59 : checkRange Fl Ml MKl (1031 * 1031) 966657 14 = true := by decide +kernel
theorem c14_60 : checkRange Fl Ml MKl (1031 * 1031) 983041 14 = true := by decide +kernel
theorem c14_61 : checkRange Fl Ml MKl (1031 * 1031) 999425 14 = true := by decide +kernel
theorem c14_62 : checkRange Fl Ml MKl (1031 * 1031) 1015809 14 = true := by decide +kernel
theorem c14_63 : checkRange Fl Ml MKl (1031 * 1031) 1032193 14 = true := by decide +kernel
theorem c15_0 : checkRange Fl Ml MKl (1031 * 1031) 1 15 = true :=
  cr_glue c14_0 c14_1 (by norm_num)
theorem c15_1 : checkRange Fl Ml MKl (1031 * 1031) 32769 15 = true :=
  cr_glue c14_2 c14_3 (by norm_num)
theorem c15_2 : checkRange Fl Ml MKl (1031 * 1031) 65537 15 = true :=
  cr_glue c14_4 c14_5 (by norm_num)
theorem c15_3 : checkRange Fl Ml MKl (1031 * 1031) 98305 15 = true :=
  cr_glue c14_6 c14_7 (by norm_num)
theorem c15_4 : checkRange Fl Ml MKl (1031 * 1031) 131073 15 = true :=
  cr_glue c14_8 c14_9 (by norm_num)
theorem c15_5 : checkRange Fl Ml MKl (1031 * 1031) 163841 15 = true :=
  cr_glue c14_10 c14_11 (by norm_num)
theorem c15_6 : checkRange Fl Ml MKl (1031 * 1031) 196609 15 = true :=
  cr_glue c14_12 c14_13 (by norm_num)
theorem c15_7 : checkRange Fl Ml MKl (1031 * 1031) 229377 15 = true :=
  cr_glue c14_14 c14_15 (by norm_num)
theorem c15_8 : checkRange Fl Ml MKl (1031 * 1031) 262145 15 = true :=
  cr_glue c14_16 c14_17 (by norm_num)
theorem c15_9 : checkRange Fl Ml MKl (1031 * 1031) 294913 15 = true :=
  cr_glue c14_18 c14_19 (by norm_num)
theorem c15_10 : checkRange Fl Ml MKl (1031 * 1031) 327681 15 = true :=
  cr_glue c14_20 c14_21 (by norm_num)
theorem c15_11 : checkRange Fl Ml MKl (1031 * 1031) 360449 15 = true :=
  cr_glue c14_22 c14_23 (by norm_num)
theorem c15_12 : checkRange Fl Ml MKl (1031 * 1031) 393217 15 = true :=
  cr_glue c14_24 c14_25 (by norm_num)
theorem c15_13 : checkRange Fl Ml MKl (1031 * 1031) 425985 15 = true :=
  cr_glue c14_26 c14_27 (by norm_num)
theorem c15_14 : checkRange Fl Ml MKl (1031 * 1031) 458753 15 = true :=
  cr_glue c14_28 c14_29 (by norm_num)
theorem c15_15 : checkRange Fl Ml MKl (1031 * 1031) 491521 15 = true :=
  cr_glue c14_30 c14_31 (by norm_num)
theorem c15_16 : checkRange Fl Ml MKl (1031 * 1031) 524289 15 = true :=
  cr_glue c14_32 c14_33 (by norm_num)
theorem c15_17 : checkRange Fl Ml MKl (1031 * 1031) 557057 15 = true :=
  cr_glue c14_34 c14_35 (by norm_num)
theorem c15_18 : checkRange Fl Ml MKl (1031 * 1031) 589825 15 = true :=
  cr_glue c14_36 c14_37 (by norm_num)
theorem c15_19 : checkRange Fl Ml MKl (1031 * 1031) 622593 15 = true :=
  cr_glue c14_38 c14_39 (by norm_num)
theorem c15_20 : checkRange Fl Ml MKl (1031 * 1031) 655361 15 = true :=
  cr_glue c14_40 c14_41 (by norm_num)
theorem c15_21 : checkRange Fl Ml MKl (1031 * 1031) 688129 15 = true :=
  cr_glue c14_42 c14_43 (by norm_num)
theorem c15_22 : checkRange Fl Ml MKl (1031 * 1031) 720897 15 = true :=
  cr_glue c14_44 c14_45 (by norm_num)
theorem c15_23 : checkRange Fl Ml MKl (1031 * 1031) 753665 15 = true :=
  cr_glue c14_46 c14_47 (by norm_num)
theorem c15_24 : checkRange Fl Ml MKl (1031 * 1031) 786433 15 = true :=
  cr_glue c14_48 c14_49 (by norm_num)
theorem c15_25 : checkRange Fl Ml MKl (1031 * 1031) 819201 15 = true :=
  cr_glue c14_50 c14_51 (by norm_num)
theorem c15_26 : checkRange Fl Ml MKl (1031 * 1031) 851969 15 = true :=
  cr_glue c14_52 c14_53 (by norm_num)
theorem c15_27 : checkRange Fl Ml MKl (1031 * 1031) 884737 15 = true :=
  cr_glue c14_54 c14_55 (by norm_num)
theorem c15_28 : checkRange Fl Ml MKl (1031 * 1031) 917505 15 = true :=
  cr_glue c14_56 c14_57 (by norm_num)
theorem c15_29 : checkRange Fl Ml MKl (1031 * 1031) 950273 15 = true :=
  cr_glue c14_58 c14_59 (by norm_num)
theorem c15_30 : checkRange Fl Ml MKl (1031 * 1031) 983041 15 = true :=
  cr_glue c14_60 c14_61 (by norm_num)
theorem c15_31 : checkRange Fl Ml MKl (1031 * 1031) 1015809 15 = true :=
  cr_glue c14_62 c14_63 (by norm_num)
theorem c16_0 : checkRange Fl Ml MKl (1031 * 1031) 1 16 = true :=
  cr_glue c15_0 c15_1 (by norm_num)
theorem c16_1 : checkRange Fl Ml MKl (1031 * 1031) 65537 16 = true :=
  cr_glue c15_2 c15_3 (by norm_num)
theorem c16_2 : checkRange Fl Ml MKl (1031 * 1031) 131073 16 = true :=
  cr_glue c15_4 c15_5 (by norm_num)
theorem c16_3 : checkRange Fl Ml MKl (1031 * 1031) 196609 16 = true :=
  cr_glue c15_6 c15_7 (by norm_num)
theorem c16_4 : checkRange Fl Ml MKl (1031 * 1031) 262145 16 = true :=
  cr_glue c15_8 c15_9 (by norm_num)
theorem c16_5 : checkRange Fl Ml MKl (1031 * 1031) 327681 16 = true :=
  cr_glue c15_10 c15_11 (by norm_num)
theorem c16_6 : checkRange Fl Ml MKl (1031 * 1031) 393217 16 = true :=
  cr_glue c15_12 c15_13 (by norm_num)
theorem c16_7 : checkRange Fl Ml MKl (1031 * 1031) 458753 16 = true :=
  cr_glue c15_14 c15_15 (by norm_num)
theorem c16_8 : checkRange Fl Ml MKl (1031 * 1031) 524289 16 = true :=
  cr_glue c15_16 c15_17 (by norm_num)
theorem c16_9 : checkRange Fl Ml MKl (1031 * 1031) 589825 16 = true :=
  cr_glue c15_18 c15_19 (by norm_num)
theorem c16_10 : checkRange Fl Ml MKl (1031 * 1031) 655361 16 = true :=
  cr_glue c15_20 c15_21 (by norm_num)
theorem c16_11 : checkRange Fl Ml MKl (1031 * 1031) 720897 16 = true :=
  cr_glue c15_22 c15_23 (by norm_num)
theorem c16_12 : checkRange Fl Ml MKl (1031 * 1031) 786433 16 = true :=
  cr_glue c15_24 c15_25 (by norm_num)
theorem c16_13 : checkRange Fl Ml MKl (1031 * 1031) 851969 16 = true :=
  cr_glue c15_26 c15_27 (by norm_num)
theorem c16_14 : checkRange Fl Ml MKl (1031 * 1031) 917505 16 = true :=
  cr_glue c15_28 c15_29 (by norm_num)
theorem c16_15 : checkRange Fl Ml MKl (1031 * 1031) 983041 16 = true :=
  cr_glue c15_30 c15_31 (by norm_num)
theorem c17_0 : checkRange Fl Ml MKl (1031 * 1031) 1 17 = true :=
  cr_glue c16_0 c16_1 (by norm_num)
theorem c17_1 : checkRange Fl Ml MKl (1031 * 1031) 131073 17 = true :=
  cr_glue c16_2 c16_3 (by norm_num)
theorem c17_2 : checkRange Fl Ml MKl (1031 * 1031) 262145 17 = true :=
  cr_glue c16_4 c16_5 (by norm_num)
theorem c17_3 : checkRange Fl Ml MKl (1031 * 1031) 393217 17 = true :=
  cr_glue c16_6 c16_7 (by norm_num)
theorem c17_4 : checkRange Fl Ml MKl (1031 * 1031) 524289 17 = true :=
  cr_glue c16_8 c16_9 (by norm_num)
theorem c17_5 : checkRange Fl Ml MKl (1031 * 1031) 655361 17 = true :=
  cr_glue c16_10 c16_11 (by norm_num)
theorem c17_6 : checkRange Fl Ml MKl (1031 * 1031) 786433 17 = true :=
  cr_glue c16_12 c16_13 (by norm_num)
theorem c17_7 : checkRange Fl Ml MKl (1031 * 1031) 917505 17 = true :=
  cr_glue c16_14 c16_15 (by norm_num)
theorem c18_0 : checkRange Fl Ml MKl (1031 * 1031) 1 18 = true :=
  cr_glue c17_0 c17_1 (by norm_num)
theorem c18_1 : checkRange Fl Ml MKl (1031 * 1031) 262145 18 = true :=
  cr_glue c17_2 c17_3 (by norm_num)
theorem c18_2 : checkRange Fl Ml MKl (1031 * 1031) 524289 18 = true :=
  cr_glue c17_4 c17_5 (by norm_num)
theorem c18_3 : checkRange Fl Ml MKl (1031 * 1031) 786433 18 = true :=
  cr_glue c17_6 c17_7 (by norm_num)
theorem c19_0 : checkRange Fl Ml MKl (1031 * 1031) 1 19 = true :=
  cr_glue c18_0 c18_1 (by norm_num)
theorem c19_1 : checkRange Fl Ml MKl (1031 * 1031) 524289 19 = true :=
  cr_glue c18_2 c18_3 (by norm_num)
theorem c20_0 : checkRange Fl Ml MKl (1031 * 1031) 1 20 = true :=
  cr_glue c19_0 c19_1 (by norm_num)
theorem check20 : checkRange Fl Ml MKl (1031 * 1031) 1 20 = true := c20_0

/-- **Erdős 850, bounded.** There are no distinct `x, y ≤ 2^20` such that `x, y`, `x+1, y+1`
and `x+2, y+2` have the same prime factors. Same predicate as Formal Conjectures `Erdos850.erdos_850`. -/
theorem erdos_850_le_two_pow_20 : ∀ x y : ℕ, x ≠ y → x ≤ 2 ^ 20 → y ≤ 2 ^ 20 →
    ¬ (x.primeFactors = y.primeFactors ∧ (x + 1).primeFactors = (y + 1).primeFactors
      ∧ (x + 2).primeFactors = (y + 2).primeFactors) :=
  bounded_of_check (by norm_num) hF1031 hM1031 Ml_dvd_Fl (by norm_num) check20

/-! Negative controls: the same machinery answers `false` when it should. -/
def okY4 (F M MK B2 y : ℕ) : Bool :=
  Nat.ble (4 * y) (Nat.lcm (Nat.lcm (bval M MK y) (bval M MK (y + 1))) (bval M MK (y + 2)))
/-- demanding `lcm ≥ 4y` fails at `y = 2` (rad(2·3·4) = 6 < 8) -/
theorem neg1 : okY4 Fl Ml MKl (1031 * 1031) 2 = false := by decide +kernel
/-- a square of a prime above the bound (1033²) is rejected -/
theorem neg2 : okN Fl Ml MKl (1031 * 1031) (1033 * 1033) = false := by decide +kernel
/-- a prime just above 1031² (1062977) is rejected: the cofactor is not below the bound -/
theorem neg3 : okN Fl Ml MKl (1031 * 1031) 1062977 = false := by decide +kernel
/-- `bval` is the radical on Makowski's pair: rad(1215) = 15, rad(1216) = 38 -/
theorem ex1 : bval Ml MKl 1215 = 15 ∧ bval Ml MKl 1216 = 38 := by decide +kernel

#print axioms erdos_850_le_two_pow_20
end Erdos850Bound

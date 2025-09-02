# Bankovní report – Základní přehled klíčových ukazatelů

## Popis
Tento projekt představuje rychlý a stručný report základních ukazatelů. Zaměřuje se na účty, půjčky a transakce. Poskytuje také informace o výkonnosti poboček, co se týče právě účtů a půjček. Vznikl za účelem tréninku a učení v datové analýze po absolvování datové akademie od Engeta. Cílem bylo zejména propojit v jednom projektu jak práci s jazykem SQL, tak vizualizaci v Power BI. Také jsem si chtěla vyzkoušet relativně automatický tok dat z DBeaveru do Power BI. Mým záměrem také bylo vytvořit projekt, který bude časově méně náročný než předchozí projekty realizovány v rámci akademie. Nicméně čas strávený na reportu je poněkud relativní – myslím, že se jedná nejen o jednodušší projekt, ale také se zrychlilo mé tempo orientace v datech a nástrojích.

## Zdroje
Jako zdroj dat jsem využila syntetický dataset dostupný zde: https://www.kaggle.com/datasets/salikhussaini49/bank-dataset. Jedná se tedy o uměle vytvořená data, což přináší své výhody i nevýhody, které budou dále diskutovány v části reflexe. Dataset ke stažení obsahoval pět tabulek ve formátu CSV. Pomocí programu DBeaver jsem si vytvořila databázi, kam jsem importovala tyto tabulky. 

## Metodika, výpočty
Po importu jsem provedla exploraci dat pomocí základních SQL klauzulí, jakými jsou SELECT, FROM, WHERE, GROUP BY a jednoduchých agregací jako COUNT, MIN, MAX apod. Zjistila jsem, že identifikační kódy nejsou jedinečné, a tak jsem duplikáty smazala (blíže viz. reflexe). Také jsem na základě explorace změnila datové typy u sloupců, u kterých nedošlo při importu k zcela správnému rozpoznání. Následně jsem mezi tabulkami vytvořila relace prostřednictvím primárních a cizích klíčů a nastavila indexy. Dále jsem vytvořila čtyři view v takové podobě, abych mohla informace snadno interpretovat v Power BI. Vytvořené view jsem nahrála do Power BI prostřednictvím ODBC. Zvolila jsem view právě proto, že svůj výpočet provádí nad daty vždy při spuštění. Při aktualizaci v Power BI bychom tedy měli mít vždy k dispozici aktuální data. V reportu jsem pak využila vizuálů typu karta, sloupcové grafy, matice a tlačítka. Prezentovány jsou pak jednoduché výpočty – průměry, počty a součty.

## Pohledy (views)
Cílem hlavního view bylo spojit informace z tabulek a agregovat je na takovou podobu, aby každý jedinec (customer_id) měl přesně jeden řádek. Také jsem k zákazníkům přiřadila pomocí příkazu CASE věkovou skupinu. Získala jsem tak jedinou tabulku (přesněji view), která obsahovala informace o tom, kolik je zákazníkovi let, do jaké jej řadím věkové kategorie a dále např. kolik aktivních účtů má, kolik půjček si vzal, kolik provedl výběrů za sledované období apod. Pohled s názvem branch_report byl vytvořen za účelem prezentace výkonnosti poboček. Obsahuje ID pobočky, kolik účtů založila a kolik půjček sjednala. Pro možnost zahrnutí časového rozměru založení účtů jsem vytvořila pohled, který zahrnuje jedinečný identifikátor účtu a extrahované sloupce s měsícem a rokem založením. Poslední view obsahuje jediný jednoduchý výpočet průměrného počtu transakcí na osobu. Byly sečteny údaje čtyř typů transakcí a vyděleny počtem zákazníků (blíže viz. reflexe)

## Struktura
Součástí tohoto projektu jsou čtyři SQL skripty, pomocí kterých bylo získáváno vše výše zmíněné:
- data_model_procedure
- data_types_change
- main_view_procedure
- other_views_procedure
Dále soubor Power BI, který má tři stránky:
1. Hlavní stránku: obsahující název, účel reportu, jméno autora a datum poslední aktualizace (skrze *CURRENT_DATE()* v SQL – vizualizováno prostřednictvím karty)
2. Souhrn ukazatelů: zde jsou prezentovány tyto ukazatele:
- Průměrný počet aktivních účtů na osobu
- Průměrný počet půjček na osobu
- Průměrný počet účtů na osobu
- Počet účtů, které byly založeny v jednotlivých měsících
- Tabulky obsahující metriky účtů, půjček, způsobů a typů transakcí pro každou věkovou skupinu
3. Výkonnost poboček: zde můžete vidět dvě tabulky prezentující počet půjček a počet účtů, které jednotlivé pobočky sjednaly. Také pak dva sloupcové grafy, které zobrazují výsledky pěti nejúspěšnějších poboček v počtu účtů a půjček
Obsahuje také soubor pdf reportu pro případ, že nemůžete Power BI soubor zobrazit (bohužel bez veškeré interaktivity – tlačítka pro zobrazení tabulek, navigace po stránkách apod.)

## Technologie
Byly využity programy Power BI Desktop (včetně jazyka DAX), DBeaver s využitím jazyka SQL, okrajově také Power Query. Power Query bylo užito pouze pro kontrolu datových typů.

## Reflexe
Jak jsem zmínila výše, jedná se o uměle vytvořená data. Poměrně rychle jsem tak narazila na problém, že identifikační kódy v tabulkách nejsou jedinečné. Pokud by se mi to stalo v praxi, konzultovala bych to jednoznačně se zkušenějšími kolegy a hledala cesty, jak data upravit do potřebné podoby. Jelikož zde jsou data smyšlená a spojit se s autorem by bylo přinejmenším obtížné, ne-li nemožné, rozhodla jsem přebytečná data smazat. Jsem si vědoma toho, že to není pro praxi zcela využitelný postup. Avšak z takového datasetu plyne minimálně jedna výhoda. Data jsou naprosto čistá, bez odhlehlých či nesmyslných hodnot. Nebyla tedy potřeba data čistit. 
Osobně bych nejraději věnovala každou stránku reportu každé oblasti (účty, půjčky, transakce). Po prozkoumání dat mi však nepřipadalo, že bych měla dostatečné množství proměnných, aby každé oblasti mohla být věnována samostatná stránka. Připouštím však, že je možné, že mě pouze další relevantní metriky nenapadly, zejména kvůli nedostatečné praxi v oboru. 
Jelikož je to můj třetí projekt, tak s největší pravděpodobností obsahuje navíc ještě řadu chyb a nesrovnalostí, kterých si v současnosti nejsem vědoma. Velmi ráda bych měla příležitost je konzultovat s kolegy z oblasti datové analýzy a rychleji se tak posouvat kupředu.
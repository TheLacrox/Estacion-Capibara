food-prep-verb = Preparar comida
food-prep-nothing = No puedes hacer nada con lo que hay en la tabla.
food-prep-start = Empiezas a preparar {$result}.
food-prep-missing = Faltan algunos ingredientes.
food-prep-done = Preparas {THE($result)}.
cooking-appliance-full = {CAPITALIZE(THE($appliance))} no admite nada más.
cooking-appliance-turn-on = Encender
cooking-appliance-turn-off = Apagar
cooking-appliance-eject = Sacarlo todo
cooking-appliance-examine-on = Tiene el interruptor en [color=green]encendido[/color].
cooking-appliance-examine-off = Tiene el interruptor en [color=gray]apagado[/color].
cooking-appliance-examine-contents = Hay {$count ->
    [one] [color=yellow]1[/color] cosa
   *[other] [color=yellow]{$count}[/color] cosas
} dentro.
cooking-progress-examine = Lleva hecho un [color=yellow]{$percent}%[/color] aproximadamente ({$method}).
cooking-progress-burning = ¡Se está empezando a [color=red]quemar[/color]!
cooking-method-assemble = Tabla de cortar
cooking-method-microwave = Microondas
cooking-method-oven = Horno
cooking-method-griddle = Plancha o parrilla
cooking-method-fry = Freidora
cooking-method-pot = Olla de sopa
cooking-method-process = Procesador de alimentos
cooking-method-roll = Rodillo
cooking-method-dry = Secadero
cooking-verb-assemble = montaje
cooking-verb-microwave = microondas
cooking-verb-oven = horneado
cooking-verb-griddle = a la plancha
cooking-verb-fry = fritura
cooking-verb-pot = cocción
cooking-verb-process = procesado
cooking-verb-roll = amasado
cooking-verb-dry = secado
cooking-tag-meat = cualquier carne
cooking-group-pizza = Pizza
cooking-group-savory = Salado
cooking-group-breads = Panes
cooking-group-breakfast = Desayuno
cooking-group-moth = Polilla
cooking-group-pasta = Pasta
cooking-group-dessert = Postre
cooking-group-soup = Sopa
cooking-group-pie = Tarta
cooking-group-bars-and-cookies = Barritas y galletas
cooking-group-cake = Pastel
cooking-group-salad = Ensalada
cooking-group-other = Otros
cooking-group-medicinal = Medicinal
cooking-group-secret = Secreto
cooking-group-basics = Básicos
cooking-group-burgers = Hamburguesas
cooking-group-sandwiches = Sándwiches
cooking-group-pastries = Bollería
cooking-group-frozen = Helados
cooking-group-mexican = Mexicana
cooking-group-lizard = Tizirana
cooking-group-martian = Marciana
food-quality-examine = Tiene una pinta [color=yellow]{$quality ->
    [1] decente
    [2] buena
    [3] muy buena
    [4] excelente
   *[5] magistral
}[/color]. Quien dé el primer bocado se va a dar un gusto.
food-quality-examine-bitten = Tiene una pinta [color=yellow]{$quality ->
    [1] decente
    [2] buena
    [3] muy buena
    [4] excelente
   *[5] magistral
}[/color], pero alguien ya le ha dado un bocado.
deep-fryer-examine-oil = La cuba contiene [color=yellow]{$amount}u[/color] de aceite.
deep-fryer-examine-low-oil = La cuba contiene [color=red]{$amount}u[/color] de aceite. Necesita al menos {$minimum}u para funcionar.
deep-fried-name-1 = {$baseName} (algo frito)
deep-fried-name-2 = {$baseName} (frito)
deep-fried-name-3 = {$baseName} (muy frito)
deep-fried-examine-1 = Lo han pasado por aceite caliente.
deep-fried-examine-2 = Está dorado y crujiente.
deep-fried-examine-3 = Está frito hasta tener una costra marrón oscura.
grilled-food-name-1 = {$name} (algo a la parrilla)
grilled-food-name-2 = {$name} (a la parrilla)
grilled-food-name-3 = {$name} (muy a la parrilla)
grilled-food-name-4 = {$name} (Poderosamente a la Parrilla)
grilled-food-desc-1 = {$desc} Ha pasado un poco por la parrilla.
grilled-food-desc-2 = {$desc} Está hecho a la parrilla.
grilled-food-desc-3 = {$desc} Está muy hecho a la parrilla.
grilled-food-desc-4 = {$name} Poderosamente a la Parrilla. Te recuerda a tu esposa. Espera, no, ¡es más bonito!
cooking-fuel-full = {CAPITALIZE(THE($appliance))} no admite más combustible.
cooking-fuel-added = Echas {THE($fuel)} en {THE($appliance)}.
cooking-fuel-examine = Tiene combustible para unos [color=yellow]{$seconds}[/color] segundos.
cooking-pot-added = Echas {THE($item)} en {THE($pot)}.
cooking-pot-custom = Notas un olor asqueroso que sale de {THE($pot)}.
metamorphic-name-bowl = cuenco de {$reagent}
cooking-pot-eject = Sacar los ingredientes
cooking-pot-examine-header = Contiene estos ingredientes:
cooking-pot-examine-item = - {$item}
cooking-pot-cooked = {CAPITALIZE(THE($pot))} burbujea mientras se cuecen los ingredientes.
food-dispenser-make = Hacer {$item}
food-dispenser-selected = Ahora sirve {$item}.
food-dispenser-missing = No tiene suficientes ingredientes para eso.
food-dispenser-none-selected = Primero elige qué servir.
food-dispenser-cannot-add = Eso no se puede poner en {THE($target)}.
food-dispenser-examine = Está configurado para servir [color=yellow]{$item}[/color].
food-dispenser-none = nada
food-sequence-ice-cream-gen = helado de {$content}
food-sequence-ice-cream-separator = {" "}y{" "}
food-sequence-content-ice-cream-vanilla = vainilla
food-sequence-content-ice-cream-chocolate = chocolate
food-sequence-content-ice-cream-berry = bayas
food-sequence-content-ice-cream-lemon = limón
food-sequence-content-ice-cream-banana = plátano
food-sequence-content-ice-cream-cherry = cereza
food-sequence-content-ice-cream-orange = naranja
coffeemaker-brew = Hacer café
coffeemaker-take = Coger {$item}
coffeemaker-busy = Ya está haciendo café.
coffeemaker-unpowered = No tiene energía.
coffeemaker-no-cartridge = No tiene ningún cartucho de café.
coffeemaker-cartridge-empty = El cartucho está gastado.
coffeemaker-no-pot = No tiene ninguna jarra de café.
coffeemaker-pot-full = La jarra de café ya está llena.
coffeemaker-stock-full = No le caben más de esos.
coffeemaker-examine-cartridge = Al cartucho le quedan [color=yellow]{$charges}[/color] cafés.
coffeemaker-examine-stock = Tiene [color=yellow]{$count}[/color] × {$item} en reserva.
coffeemaker-slot-pot = Jarra de café
coffeemaker-slot-cartridge = Cartucho
coffee-cartridge-examine = Le quedan [color=yellow]{$charges}[/color] cafés.
guidebook-meal-ingredients-header = Ingredientes
guidebook-meal-tools-header = Utensilios
guidebook-meal-products-header = Produce
guidebook-meal-result-count = {$name} × {$count}
guidebook-meal-method = [bold]{$method}[/bold], {$seconds}s
guidebook-meal-temperature = a {$temperature}K o más
guidebook-meal-solid = [bold]{$ingredient}[/bold]
guidebook-meal-count = × {$amount}
guidebook-meal-tag = [bold]{$tag}[/bold]
guidebook-meal-group = [bold]cualquiera de: {$group}[/bold]
guidebook-meal-reagent-color = [color={$color}]■[/color]
guidebook-meal-reagent = [bold]{$reagent}[/bold]
guidebook-meal-reagent-amount = × {$amount}u
guidebook-meal-quality = Calidad: [color=yellow]{$stars}[/color]
guidebook-meal-buff = Beneficio: {$buff}
guidebook-meal-source-link = [textlink="(receta)" link="{$guide}"]
guidebook-meal-used-in = Se usa en: {$recipes}
guidebook-meal-used-in-link = [textlink="{$name}" link="{$guide}"]
guide-entry-cooking = Cocina
guide-entry-cooking-basics-recipes = Básicos
guide-entry-burger-recipes = Hamburguesas
guide-entry-sandwich-recipes = Sándwiches
guide-entry-pastry-recipes = Bollería
guide-entry-frozen-recipes = Helados
guide-entry-mexican-recipes = Mexicana
guide-entry-lizard-recipes = Tizirana
guide-entry-martian-recipes = Marciana
alerts-food-haste-name = Bien alimentado
alerts-food-haste-desc = Esa comida te ha dado brío. Te mueves y trabajas un poco más rápido.
alerts-food-chill-name = Refrescándote
alerts-food-chill-desc = Nada como un helado en un día de calor. Tu cuerpo se mantiene más fresco.
alerts-food-grounded-name = Con toma de tierra
alerts-food-grounded-desc = Esa comida te hace sentir como un superconductor. La electricidad pasa de largo.
alerts-food-mute-name = Sin palabras
alerts-food-mute-desc = ...
alerts-food-waddle-name = Andares de pato
alerts-food-waddle-desc = Esa comida te da ganas de hacer el payaso.
alerts-food-ashstorm-name = A prueba de tormentas de ceniza
alerts-food-ashstorm-desc = Esa comida te hace sentir como si hubieras nacido en Lavaland. Las tormentas de ceniza no te afectan.
alerts-food-italian-name = Abrazo de linguini
alerts-food-italian-desc = Sientes unas ganas repentinas de gesticular como loco.
alerts-food-french-name = Café Chic
alerts-food-french-desc = De repente, todo parece digno de un debate apasionado.
reagent-name-soup-tomato = sopa de tomate
reagent-desc-soup-tomato = Caliente, roja y reconfortante.
reagent-name-love = amor
reagent-desc-love = El ingrediente secreto.
reagent-love-effect-1 = Te sientes querido.
reagent-love-effect-2 = Alguien ha puesto el corazón en esto.
flavor-complex-love = a algo hecho con amor
chef-kiss-verb = Dar un beso de chef
chef-kiss-self = Le das un beso de chef a {THE($food)}.
chef-kiss-others = {CAPITALIZE(THE($user))} le da un beso de chef a {THE($food)}.
chef-kiss-examine = Un beso de chef sacaría algo especial de {THE($food)}.
plate-slot-food = Comida
reagent-name-sprinkles = fideos de colores
reagent-desc-sprinkles = Trocitos de azúcar de colores para decorar dulces.
reagent-name-caramel = caramelo
reagent-desc-caramel = Azúcar calentado hasta quedar dorado y pegajoso.
reagent-name-peanut-butter = mantequilla de cacahuete
reagent-desc-peanut-butter = Una crema espesa de cacahuete para untar.
reagent-name-vanilla = vainilla
reagent-desc-vanilla = Extracto de vainilla dulce y fragante.
reagent-name-cherry-jelly = gelatina de cereza
reagent-desc-cherry-jelly = Una gelatina dulce hecha de cerezas.
reagent-name-blue-cherry-jelly = gelatina de cereza azul
reagent-desc-blue-cherry-jelly = Una gelatina dulce hecha de cerezas azules.
reagent-name-honey = miel
reagent-desc-honey = Dulce, pegajosa y dorada.
reagent-name-korta-flour = harina de korta
reagent-desc-korta-flour = Una harina gruesa molida a partir de nueces de korta. Un básico para los lagartos.
reagent-name-korta-nectar = néctar de korta
reagent-desc-korta-nectar = Néctar dulce prensado de nueces de korta.
reagent-name-korta-milk = leche de korta
reagent-desc-korta-milk = Una leche con sabor a fruto seco hecha de nueces de korta.
reagent-name-char = chamuscado
reagent-desc-char = Trocitos ahumados y quemados de la parrilla.
reagent-name-martian-batter = masa marciana
reagent-desc-martian-batter = Una masa líquida que se usa en la cocina marciana.
reagent-name-juice-blumpkin = zumo de calabazul
reagent-desc-juice-blumpkin = Un zumo azul y espeso de calabazul. Sabe fatal.
reagent-name-yoghurt = yogur
reagent-desc-yoghurt = Crema fermentada, espesa y ácida.
reagent-name-worcestershire = salsa worcestershire
reagent-desc-worcestershire = Una sabrosa salsa fermentada.
reagent-name-pancake-batter = masa de tortitas
reagent-desc-pancake-batter = Una masa líquida para tortitas.
reagent-name-red-bay = laurel rojo
reagent-desc-red-bay = Una mezcla picante de condimentos.
reagent-name-gravy = salsa de carne
reagent-desc-gravy = Una salsa marrón y sabrosa para verter sobre la comida.
reagent-name-dashi = dashi
reagent-desc-dashi = Un caldo ligero que sirve de base para muchas sopas.
reagent-name-cornmeal-batter = masa de harina de maíz
reagent-desc-cornmeal-batter = Una masa para pan de maíz.
reagent-name-laugh-syrup = sirope de risa
reagent-desc-laugh-syrup = Un sirope dulce prensado de guisantes risueños.
reagent-name-teriyaki = salsa teriyaki
reagent-desc-teriyaki = Un glaseado dulce y salado.
reagent-name-curry-powder = curry en polvo
reagent-desc-curry-powder = Una cálida mezcla de especias molidas.
reagent-name-corn-starch = almidón de maíz
reagent-desc-corn-starch = Un polvo blanco y fino hecho de maíz.
reagent-name-curry-sauce = salsa de curry
reagent-desc-curry-sauce = Una salsa especiada para currys.
reagent-name-chocolate-pudding = pudin de chocolate
reagent-desc-chocolate-pudding = Un pudin de chocolate suave e intenso.
reagent-name-vanilla-pudding = pudin de vainilla
reagent-desc-vanilla-pudding = Un pudin de vainilla suave.
reagent-name-rice-flour = harina de arroz
reagent-desc-rice-flour = Harina molida a partir de arroz.
reagent-name-olive-paste = pasta de aceitunas
reagent-desc-olive-paste = Aceitunas machacadas. Prénsala con agua para obtener aceite de oliva.
reagent-name-coconut-milk = leche de coco
reagent-desc-coconut-milk = Una leche cremosa prensada de cocos.
reagent-name-juice-peach = zumo de melocotón
reagent-desc-juice-peach = Zumo dulce de melocotones.
reagent-name-menthol = mentol
reagent-desc-menthol = Un extracto refrescante de menta.
reagent-name-mint-extract = extracto de menta
reagent-desc-mint-extract = Aroma de menta concentrado.
reagent-name-liquid-gibs = vísceras líquidas
reagent-desc-liquid-gibs = Carne batida. Mejor no preguntes.
reagent-name-pickle-juice = zumo de pepinillo
reagent-desc-pickle-juice = Salmuera salada y ácida.
reagent-name-whipped-cream = nata montada
reagent-desc-whipped-cream = Nata montada ligera y esponjosa.
reagent-name-corn-syrup = sirope de maíz
reagent-desc-corn-syrup = Un sirope muy dulce hecho de almidón de maíz.
reagent-name-liquid-electricity = electricidad líquida
reagent-desc-liquid-electricity = Chisporrotea en el vaso.
flavor-complex-caramel = a caramelo
flavor-complex-vanilla = a vainilla
flavor-complex-coconut = a coco
flavor-complex-peach = a melocotón
flavor-complex-pickle = a pepinillos
food-sequence-custom-separator = ,{" "}
food-sequence-custom-sandwich-gen = sándwich con {$content}
food-sequence-custom-pizza-gen = pizza con {$content}
food-sequence-custom-pasta-gen = pasta con {$content}
food-sequence-custom-salad-gen = ensalada con {$content}
food-sequence-custom-pie-gen = tarta con {$content}

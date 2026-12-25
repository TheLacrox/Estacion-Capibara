bank-account-number = Cuenta n.º {$number}
bank-balance-markup = [font size=14]Saldo: [color=#e8c45a]{$balance} spesos[/color][/font]
bank-history-entry-credit = [color=#7a7a7a]{$time}[/color] [color=#6fd16f]+{$amount}[/color] {$description}
bank-history-entry-debit = [color=#7a7a7a]{$time}[/color] [color=#e05a5a]-{$amount}[/color] {$description}
bank-transaction-opening = Saldo inicial
bank-transaction-payroll = Nómina
bank-transaction-bonus = Bonificación
bank-transaction-bonus-reason = Bonificación: {$reason}
bank-transaction-atm-deposit = Ingreso en cajero
bank-transaction-atm-withdraw = Retirada en cajero
bank-transaction-cargo-order = Pedido a cargo: {$product}
bank-transaction-cargo-refund = Reembolso, pedido a cargo cancelado: {$product}
bank-transaction-cargo-partial-refund = Reembolso parcial, pedido a cargo: {$product}
bank-program-name = NanoBank
bank-program-no-account = La ID insertada no tiene ninguna cuenta bancaria vinculada.
bank-program-last-paycheck = Última nómina: {$amount} spesos
bank-program-next-payday = Próximo pago en {$minutes} {$minutes ->
    [one] minuto
   *[other] minutos
}
bank-program-history-header = Movimientos recientes
atm-window-title = Cajero automático
atm-window-no-account = Lleva puesta o en la mano una tarjeta ID con una cuenta bancaria vinculada.
atm-window-amount = Cantidad a retirar
atm-window-withdraw = Retirar
atm-window-deposit-hint = Usa spesos en el cajero para ingresarlos.
atm-no-account = El cajero no encuentra ninguna cuenta bancaria vinculada a tu ID.
atm-deposited = Has ingresado {$amount} spesos. Saldo: {$balance}.
payroll-notification-header = Día de pago
payroll-notification-body = Has cobrado {$amount} spesos. Saldo: {$balance}.
payroll-bonus-notification-header = Bonificación recibida
payroll-announcement-sender = Oficina de Nóminas
payroll-shortfall-announcement = La tesorería de la estación no ha podido cubrir este ciclo de nóminas. La tripulación ha cobrado el {$percent}% de su salario.
payroll-console-title = Nóminas
payroll-console-card-slot = Tarjeta a vincular
payroll-console-treasury = Tesorería: [color=#e8c45a]{$amount}[/color]
payroll-console-reserve = Reserva para nóminas: [color=#e8c45a]{$amount}[/color]
payroll-console-next-payday = Próximo pago: {$minutes}m {$seconds}s
payroll-console-card-header = Ranura de tarjeta
payroll-console-card-none = [color=#7a7a7a]Inserta una tarjeta ID para vincularla a una cuenta.[/color]
payroll-console-card-linked = {$name}, vinculada a la cuenta n.º {$number}
payroll-console-card-unlinked = {$name}, [color=#e05a5a]sin cuenta vinculada[/color]
payroll-console-department-info = {$count}/{$total} cobran, {$cost} por pago
payroll-console-department-info-unassigned = {$total} {$total ->
    [one] cuenta
   *[other] cuentas
}, sin departamento de nómina
payroll-console-unassigned = Sin asignar
payroll-console-wage = Salario base
payroll-console-set = Fijar
payroll-console-search = Buscar por nombre, puesto o número de cuenta
payroll-console-payable-only = Solo los que cobran
payroll-console-percent = {$value}%
payroll-console-employee-pay-short = {$amount} próximo
payroll-console-employee-pay = Próxima nómina: {$projected} · Última: {$last}
payroll-console-no-selection = [color=#7a7a7a]Selecciona a un tripulante para ajustar su sueldo, darle una bonificación o vincular una tarjeta.[/color]
payroll-console-detail-name = [font size=14][bold]{$name}[/bold][/font]
payroll-console-status-payable = [color=#6fd16f]En nómina[/color]
payroll-console-status-unpaid = [color=#e05a5a]No cobra[/color] [color=#7a7a7a](sin vida, desconectado o sin departamento de nómina)[/color]
payroll-console-multiplier = Multiplicador de sueldo
payroll-console-bonus-header = Bonificación
payroll-console-bonus = Pagar bonificación
payroll-console-bonus-amount = Cantidad de la bonificación
payroll-console-bonus-reason = Motivo de la bonificación
payroll-console-link = Vincular la tarjeta insertada
payroll-console-unlink = Desvincular tarjeta
payroll-console-link-taken = Esa ID ya está vinculada a otra cuenta. Desvincula primero esa cuenta.
payroll-console-detail-card-linked = Tarjeta: [color=#6fd16f]vinculada[/color]
payroll-console-detail-card-none = Tarjeta: [color=#e05a5a]ninguna, cuenta bloqueada[/color]
payroll-console-multiplier-self = No puedes cambiar tu propio sueldo.
payroll-console-access-denied = Acceso denegado.
payroll-console-bonus-self = No puedes pagarte una bonificación.
payroll-console-bonus-failed = La tesorería no puede cubrir esa bonificación sin recurrir a la reserva para nóminas.
personal-order-no-account = Necesitas una tarjeta ID con una cuenta bancaria vinculada para hacer pedidos aquí.
personal-order-insufficient-funds = Fondos insuficientes: este pedido cuesta {$cost} spesos y tienes {$balance}.
personal-order-refund-header = Reembolso de cargo
personal-order-console-account = [bold]{$name}[/bold] [font="Monospace"]\[#{$number}\][/font]
personal-order-console-no-account = [color=#e05a5a]Sin cuenta bancaria vinculada[/color]
cargo-console-menu-points-amount-reserved = ${$amount} [color=#7a7a7a](${$reserved} reservados para nóminas)[/color]
cargo-console-menu-order-row-prepaid = {$title} (prepagado)
cargo-console-order-menu-prepay-button = Prepagar
bank-transaction-vending = Expendedora: {$item}
cash-credit-inserted = Has introducido {$amount} spesos. Crédito: {$credit}.
economy-payment-no-account = Eso cuesta {$price} spesos. Introduce efectivo o lleva una ID con una cuenta bancaria vinculada.
economy-payment-insufficient = Eso cuesta {$price} spesos, pero tu cuenta solo tiene {$balance}.
vending-machine-keypad-price = PRECIO
vending-machine-keypad-credit = CRÉDITO
vending-machine-keypad-coin-return = DEVOLVER
vending-machine-keypad-price-tag = ${$price}
vending-machine-keypad-free = GRATIS
bank-transaction-materials = Materiales: {$amount}x {$material}
global-silo-title = Silo de Materiales de la Estación
global-silo-material = Material
global-silo-price-header = Precio por lámina
global-silo-empty = El silo está vacío.
global-silo-set = Fijar
global-silo-price-denied = Solo el Intendente puede cambiar los precios de los materiales.
global-silo-eject-header = Expulsar láminas
global-silo-eject = x{$sheets}
global-silo-eject-denied = Necesitas acceso a cargo para expulsar materiales.
material-dispenser-title = Dispensador de Materiales
material-dispenser-unlinked = No se encuentra el silo de materiales de la estación.
material-dispenser-empty = El silo de la estación está vacío.
material-dispenser-stock = {$sheets} en reserva
material-dispenser-price = {$price} por unidad
material-dispenser-buy = {$amount}
material-dispenser-credit = Efectivo: [color=#e8c45a]{$credit}[/color]
material-dispenser-return-cash = Devolver efectivo
material-dispenser-out-of-stock = El silo no tiene tanta cantidad.
bank-transaction-recycling = Reciclaje
trash-recycler-title = Máquina de Reciclaje
trash-recycler-credit = Crédito: [color=#e8c45a]{$credit}[/color]
trash-recycler-rate = {$pay} spesos por objeto
trash-recycler-deposit = Ingresar en la ID
trash-recycler-cash = Dispensar efectivo
payment-terminal-title = Terminal de Pago
payment-terminal-link = Vincular mi ID
payment-terminal-unlink = Desvincular
payment-terminal-owner = Ingresa en: [bold]{$name}[/bold] [color=#7a7a7a]#{$number}[/color]
payment-terminal-unlinked = [color=#e05a5a]Sin cuenta vinculada[/color]
payment-terminal-pending = Cobrando [color=#e8c45a]{$amount} spesos[/color] {$memo}
payment-terminal-idle = [color=#7a7a7a]Sin cobro fijado.[/color]
payment-terminal-amount = Cantidad
payment-terminal-memo = ¿Por qué concepto?
payment-terminal-charge = Cobrar
payment-terminal-cancel = Cancelar
payment-terminal-no-account = No se ha encontrado ninguna cuenta bancaria vinculada.
payment-terminal-self = No puedes pagarte a ti mismo.
payment-terminal-insufficient = Rechazado: hacen falta {$amount} spesos y la cuenta tiene {$balance}.
payment-terminal-not-enough-cash = Ese efectivo no basta. Cuesta {$amount} spesos.
payment-terminal-paid = Has pagado {$amount} spesos.
payment-terminal-cash = efectivo
payment-terminal-transaction-out = Pago a {$name}
payment-terminal-transaction-in = Pago de {$name}
payment-terminal-transaction-cash = Pago en efectivo
payment-terminal-notification-header = Pago recibido
payment-terminal-notification-body = {$name} te ha pagado {$amount} spesos.
payment-terminal-examine-idle = Está configurado para pagar a [bold]{$owner}[/bold].
payment-terminal-examine-pending = Solicita [color=#e8c45a]{$amount} spesos[/color] para [bold]{$owner}[/bold]. {$memo}
personal-order-cancel-denied = Solo quien pagó este pedido puede cancelarlo.
nano-chat-money-tooltip = Enviar dinero
nano-chat-money-placeholder = Cantidad a enviar
nano-chat-money-content = Te ha enviado {$amount} spesos
nano-chat-money-sent = Has enviado [color=#e8c45a]{$amount} spesos[/color]
    {$status}
nano-chat-money-received = Has recibido [color=#e8c45a]{$amount} spesos[/color]
    {$status}
nano-chat-money-status-none = [color=#e05a5a]No entregado[/color]
nano-chat-money-status-pending = [color=#7a7a7a]Pendiente de aceptar[/color]
nano-chat-money-status-accepted = [color=#6fd16f]Aceptado[/color]
nano-chat-money-status-declined = [color=#e05a5a]Rechazado[/color]
nano-chat-money-status-cancelled = [color=#7a7a7a]Cancelado[/color]
nano-chat-money-accept = Aceptar
nano-chat-money-decline = Rechazar
nano-chat-money-cancel = Cancelar
nano-chat-money-no-account = Esta ID no tiene ninguna cuenta bancaria vinculada.
nano-chat-money-insufficient = No tienes {$amount} spesos. Saldo: {$balance}.
bank-transaction-nanochat-out = Transferencia de NanoChat a #{$number}
bank-transaction-nanochat-in = Transferencia de NanoChat de {$name}
bank-transaction-nanochat-refund = Transferencia de NanoChat devuelta

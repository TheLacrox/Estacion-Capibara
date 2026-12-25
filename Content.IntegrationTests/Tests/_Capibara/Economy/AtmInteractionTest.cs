// SPDX-FileCopyrightText: 2026 Capibara Station Contributors
// SPDX-License-Identifier: AGPL-3.0-or-later

using System.Linq;
using Content.Goobstation.Server.Economy;
using Content.Goobstation.Shared.Economy;
using Content.IntegrationTests.Tests.Interaction;
using Content.Shared.Stacks;
using Robust.Shared.GameObjects;
using Robust.Shared.Map;

namespace Content.IntegrationTests.Tests._Capibara.Economy;

/// <summary>
/// Goob's economy replaced ours: withdraws from its ATM the way a player does, ID card in hand.
/// </summary>
public sealed class AtmInteractionTest : InteractionTest
{
    private async Task<BankAccount> SetupAtm(int balance, bool linked)
    {
        await SpawnTarget("Atm");
        await SpawnEntity("APCBasic", SEntMan.GetCoordinates(TargetCoords));
        var card = SEntMan.GetEntity(await PlaceInHands("PassengerIDCard"));

        BankAccount account = default!;
        await Server.WaitPost(() =>
        {
            var bank = SEntMan.System<BankSystem>();
            var uid = SEntMan.SpawnEntity(null, MapCoordinates.Nullspace);
            var station = (uid, SEntMan.EnsureComponent<StationEconomyComponent>(uid));
            account = bank.CreateAccount(station, "Capibara", "Passenger", "Passenger", "Civilian", balance);
            if (linked)
                bank.LinkCard(station, account, card);
        });
        await RunTicks(5);

        await Activate();
        Assert.That(IsUiOpen(AtmUiKey.Key), "ATM BUI failed to open.");
        return account;
    }

    private int DroppedCash() => SEntMan.EntityQuery<StackComponent>().Where(s => s.StackTypeId == "Credit").Sum(s => s.Count);

    [Test]
    public async Task WithdrawTest()
    {
        var account = await SetupAtm(1000, true);

        await SendBui(AtmUiKey.Key, new AtmWithdrawMessage(300));
        Assert.That(account.Balance, Is.EqualTo(700));
        Assert.That(DroppedCash(), Is.EqualTo(300));

        // More than the balance, and a negative amount, must change nothing.
        await SendBui(AtmUiKey.Key, new AtmWithdrawMessage(701));
        await SendBui(AtmUiKey.Key, new AtmWithdrawMessage(-50));
        Assert.That(account.Balance, Is.EqualTo(700));
        Assert.That(DroppedCash(), Is.EqualTo(300));
    }

    [Test]
    public async Task UnlinkedCardCannotWithdrawTest()
    {
        var account = await SetupAtm(1000, false);

        await SendBui(AtmUiKey.Key, new AtmWithdrawMessage(300));
        Assert.That(account.Balance, Is.EqualTo(1000));
        Assert.That(DroppedCash(), Is.Zero);
    }
}

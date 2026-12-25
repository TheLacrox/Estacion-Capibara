// SPDX-FileCopyrightText: 2026 Capibara Station Contributors
// SPDX-License-Identifier: AGPL-3.0-or-later

using System.Collections.Generic;
using System.Linq;
using Content.Goobstation.Shared.Economy;
using Content.Server.GameTicking;
using Content.Server.Power.Components;
using Content.Shared.Maps;
using Robust.Shared.EntitySerialization;
using Robust.Shared.GameObjects;
using Robust.Shared.Map;

namespace Content.IntegrationTests.Tests._Capibara.Maps;

/// <summary>
/// Goob does not maintain AtlasUpgraded, so the machines its features depend on have to be placed
/// by us. Checks that they are there and have power.
/// </summary>
[TestFixture]
public sealed class AtlasUpgradedMachinesTest
{
    // Not a ProtoId: the YAML linter validates those and only knows shared prototypes.
    private const string Map = "AtlasUpgraded";

    private static readonly string[] Required =
    [
        "Atm", "ComputerFundingAllocation", "GlobalMaterialSilo", "MaterialDispenser", "TrashRecycler",
        "ComputerTicketConsole", "GuestPassTerminal", "Autoclave", "WashingMachine",
        "KitchenGriddle", "KitchenOven", "KitchenStove", "KitchenDeepFryer", "KitchenDryingRack",
        "KitchenFoodProcessor", "KitchenCoffeemaker",
    ];

    [Test]
    public async Task RequiredMachinesArePlacedAndPowered()
    {
        await using var pair = await PoolManager.GetServerClient(new PoolSettings { Dirty = true });
        var server = pair.Server;
        var entMan = server.EntMan;

        var mapId = MapId.Nullspace;
        await server.WaitPost(() =>
        {
            var opts = DeserializationOptions.Default with { InitializeMaps = true };
            server.System<GameTicker>().LoadGameMap(server.ProtoMan.Index<GameMapPrototype>(Map), out mapId, opts);
        });
        // APCs ramp their output up slowly; the busiest ones need around 20 seconds to power everything.
        await server.WaitRunTicks(720);

        await server.WaitAssertion(() =>
        {
            Assert.That(entMan.EntityQuery<StationEconomyComponent>().Any(), "The station has no economy.");

            var found = new HashSet<string>();
            using (Assert.EnterMultipleScope())
            {
                var query = entMan.EntityQueryEnumerator<MetaDataComponent, TransformComponent>();
                while (query.MoveNext(out var uid, out var meta, out var xform))
                {
                    if (xform.MapID != mapId || meta.EntityPrototype?.ID is not { } id || !Required.Contains(id))
                        continue;

                    found.Add(id);
                    if (entMan.TryGetComponent<ApcPowerReceiverComponent>(uid, out var power))
                        Assert.That(power.Powered, $"{entMan.ToPrettyString(uid)} at {xform.LocalPosition} has no power.");
                }

                Assert.That(Required.Except(found), Is.Empty, "Machines missing from the map.");
            }
        });

        await pair.CleanReturnAsync();
    }
}

// SPDX-FileCopyrightText: 2026 Capibara Station Contributors
// SPDX-License-Identifier: AGPL-3.0-or-later

using System.Linq;
using Content.Server.Maps;
using Content.Shared.CCVar;

namespace Content.IntegrationTests.Tests._Capibara.Maps;

/// <summary>
/// Our rotation must be playable on an empty server. Otherwise the game silently falls back to
/// other maps, which lack the machines Goob's features need.
/// </summary>
[TestFixture]
[TestOf(typeof(GameMapManager))]
public sealed class MapRotationTest
{
    [Test]
    public async Task RotationIsEligibleWithNoPlayers()
    {
        await using var pair = await PoolManager.GetServerClient();
        var server = pair.Server;

        await server.WaitAssertion(() =>
        {
            var oldPool = server.CfgMan.GetCVar(CCVars.GameMapPool);
            server.CfgMan.SetCVar(CCVars.GameMapPool, "DefaultMapPool"); // what server_config.prod.toml uses

            var maps = server.ResolveDependency<IGameMapManager>().CurrentlyEligibleMaps().Select(m => m.ID).ToArray();
            server.CfgMan.SetCVar(CCVars.GameMapPool, oldPool);

            Assert.That(maps, Is.EquivalentTo(new[] { "Omega", "Packed" }));
        });

        await pair.CleanReturnAsync();
    }
}

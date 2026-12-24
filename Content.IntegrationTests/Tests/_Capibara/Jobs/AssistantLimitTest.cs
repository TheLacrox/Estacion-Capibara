// SPDX-FileCopyrightText: 2026 Capibara Station Contributors
// SPDX-License-Identifier: AGPL-3.0-or-later

using System.Collections.Generic;
using System.Linq;
using Content.IntegrationTests.Tests.Station;
using Content.Server._Capibara.Jobs;
using Content.Server.Station.Systems;
using Content.Shared.Maps;
using Content.Shared.Preferences;
using Robust.Shared.GameObjects;
using Robust.Shared.Network;
using Robust.Shared.Prototypes;

namespace Content.IntegrationTests.Tests._Capibara.Jobs;

/// <summary>
/// A map that offers unlimited assistants must still only hand out the capped Passenger slots per round.
/// </summary>
[TestFixture]
[TestOf(typeof(AssistantLimitSystem))]
public sealed class AssistantLimitTest
{
    private const string MapId = "CapibaraAssistantLimitMap";

    [TestPrototypes]
    private const string Prototypes = $@"
- type: gameMap
  id: {MapId}
  minPlayers: 0
  mapName: {MapId}
  mapPath: /Maps/Test/empty.yml
  stations:
    Station:
      mapNameTemplate: {MapId}
      stationProto: StandardNanotrasenStation
      components:
        - type: StationJobs
          availableJobs:
            Passenger: [-1, -1]
            StationEngineer: [-1, -1]
";

    [Test]
    public async Task AssistantsAreCappedPerRound()
    {
        await using var pair = await PoolManager.GetServerClient();
        var server = pair.Server;

        var mapProto = server.ProtoMan.Index<GameMapPrototype>(MapId);
        var stationJobs = server.System<StationJobsSystem>();
        var stationSystem = server.System<StationSystem>();

        var station = EntityUid.Invalid;
        await server.WaitPost(() =>
        {
            station = stationSystem.InitializeNewStation(mapProto.Stations["Station"], null, "Capibara Test");
        });
        await server.WaitRunTicks(1);

        await server.WaitAssertion(() =>
        {
            var passenger = AssistantLimitSystem.Passenger;

            // Map says unlimited, we say three, and it is no longer an overflow job.
            Assert.That(stationJobs.IsJobUnlimited(station, passenger), Is.False);
            Assert.That(stationJobs.TryGetJobSlot(station, passenger, out var slots));
            Assert.That(slots, Is.EqualTo(3));
            Assert.That(stationJobs.GetOverflowJobs(station), Does.Not.Contain(passenger));
            // Other unlimited jobs are untouched.
            Assert.That(stationJobs.IsJobUnlimited(station, "StationEngineer"));

            // Roundstart: five players all want assistant, only three get it.
            var players = new Dictionary<NetUserId, HumanoidCharacterProfile>()
                .AddJob(passenger, JobPriority.High, 5);
            var assigned = stationJobs.AssignJobs(players, [station]);
            Assert.That(assigned.Values.Count(x => x.Item1 == passenger), Is.EqualTo(3));

            // Late join: the three slots are used up, a fourth assistant is refused.
            for (var i = 0; i < 3; i++)
                Assert.That(stationJobs.TryAssignJob(station, passenger, new NetUserId(Guid.NewGuid())));
            Assert.That(stationJobs.TryAssignJob(station, passenger, new NetUserId(Guid.NewGuid())), Is.False);
        });

        await pair.CleanReturnAsync();
    }
}

// SPDX-FileCopyrightText: 2026 Capibara Station Contributors
// SPDX-License-Identifier: AGPL-3.0-or-later

using System.Linq;
using Content.Server.Station.Components;
using Content.Server.Station.Systems;
using Content.Shared._Capibara.CCVar;
using Content.Shared.Roles;
using Robust.Shared.Configuration;
using Robust.Shared.Prototypes;

namespace Content.Server._Capibara.Jobs;

/// <summary>
/// Caps the assistant (Passenger) job to <see cref="CapibaraCCVars.MaxPassengers"/> slots per round on every station,
/// whatever the map config says.
/// Passenger also stops being an overflow job, so extra players wait in the lobby instead.
/// </summary>
public sealed class AssistantLimitSystem : EntitySystem
{
    public static readonly ProtoId<JobPrototype> Passenger = "Passenger";

    [Dependency] private readonly IConfigurationManager _cfg = default!;
    [Dependency] private readonly StationJobsSystem _stationJobs = default!;

    public override void Initialize()
    {
        SubscribeLocalEvent<StationInitializedEvent>(OnStationInitialized, after: [typeof(StationJobsSystem)]);
    }

    private void OnStationInitialized(StationInitializedEvent ev)
    {
        var max = _cfg.GetCVar(CapibaraCCVars.MaxPassengers);
        if (max < 0)
            return;

        if (!TryComp<StationJobsComponent>(ev.Station, out var jobs) || !jobs.SetupAvailableJobs.ContainsKey(Passenger))
            return;

        // [roundstart, midround]: the slots are shared by the whole round.
        jobs.SetupAvailableJobs[Passenger] = [max, max];
        jobs.OverflowJobs = jobs.OverflowJobs.Where(j => j != Passenger).ToHashSet();
        if (_stationJobs.IsJobUnlimited(ev.Station, Passenger, jobs))
            jobs.MidRoundTotalJobs += max;
        _stationJobs.TrySetJobSlot(ev.Station, Passenger, max, stationJobs: jobs);
    }
}

import 'models.dart';

/// Assigns graph layout to [commits] (newest-first, topological order as read
/// from `git log --topo-order`) and returns copies with [Commit.lane],
/// [Commit.ci], [Commit.through], [Commit.mergeFrom] and [Commit.branchStart]
/// populated for the render stage.
///
/// Model (walking newest→oldest, so a parent is always processed *after* its
/// children): each lane tracks the sha it expects next going downward. A commit
/// takes the leftmost lane expecting it (or a fresh lane if it is a tip). Its
/// first parent continues on that lane unless the parent is already tracked on
/// another lane — then this lane ends here ([branchStart]) and the branch joins
/// the older one. Extra parents are merges; the second parent's lane is
/// recorded as [mergeFrom]. A lane is drawn straight through a row only when it
/// is occupied both entering and leaving that row — that intersection is
/// [through].
///
/// Parents named in [hidden] are commits the graph does not show — a stash's
/// index and untracked snapshots. They take no lane: one would wait for a
/// commit that never arrives and run to the bottom of the graph. They stay in
/// [Commit.parents], which describes the commit rather than the drawing. A
/// parent that is simply not loaded yet is different: history continues past
/// the page, so its lane is kept.
List<Commit> assignLanes(
  List<Commit> commits, {
  Set<String> hidden = const {},
}) => LaneLayout().add(commits, hidden: hidden);

/// The lane walk behind [assignLanes], kept alive between pages of history so
/// the next page carries on from the lanes the last one left open instead of
/// laying out everything loaded so far again. Feeding a history to [add] in
/// any number of consecutive slices gives exactly what one [assignLanes] call
/// over the whole of it would.
class LaneLayout {
  LaneLayout() : _lanes = [], _laneCi = [], _nextCi = 0;

  LaneLayout._(this._lanes, this._laneCi, this._nextCi);

  final List<String?> _lanes; // sha each lane expects next (null = free)
  final List<int> _laneCi; // colour index per lane
  int _nextCi;

  /// An independent layout in the same state, so a page can be laid out
  /// speculatively without moving one a cache still holds.
  LaneLayout copy() => LaneLayout._([..._lanes], [..._laneCi], _nextCi);

  /// The parents the open lanes are still waiting for: every commit not yet
  /// laid out that a laid-out commit names, hidden parents aside. History
  /// beyond the last page continues from these.
  Set<String> get frontier => {for (final s in _lanes) ?s};

  /// Lays out [commits], the next slice of history newest-first, continuing
  /// from wherever the previous slice left off.
  List<Commit> add(List<Commit> commits, {Set<String> hidden = const {}}) {
    final lanes = _lanes;
    final laneCi = _laneCi;
    final out = <Commit>[];

    int allocLane() {
      for (var i = 0; i < lanes.length; i++) {
        if (lanes[i] == null) return i;
      }
      lanes.add(null);
      laneCi.add(0);
      return lanes.length - 1;
    }

    Set<int> occupied() {
      final s = <int>{};
      for (var i = 0; i < lanes.length; i++) {
        if (lanes[i] != null) s.add(i);
      }
      return s;
    }

    for (final c in commits) {
      final before = occupied();

      // Lanes expecting this commit; the leftmost becomes its lane, the rest
      // (children merging back into it) are freed.
      final expecting = <int>[];
      for (var i = 0; i < lanes.length; i++) {
        if (lanes[i] == c.sha) expecting.add(i);
      }

      final int lane;
      final int ci;
      if (expecting.isEmpty) {
        lane = allocLane();
        ci = _nextCi++ % 8;
        laneCi[lane] = ci;
      } else {
        lane = expecting.first;
        ci = laneCi[lane];
        for (final e in expecting.skip(1)) {
          lanes[e] = null;
        }
      }

      var branchStart = false;
      int? branchInto;
      int? mergeFrom;
      final parents = hidden.isEmpty
          ? c.parents
          : [
              for (final p in c.parents)
                if (!hidden.contains(p)) p,
            ];
      if (parents.isEmpty) {
        lanes[lane] = null; // root commit: lane ends here
      } else {
        final p0 = parents.first;
        var existing = -1;
        for (var i = 0; i < lanes.length; i++) {
          if (i != lane && lanes[i] == p0) {
            existing = i;
            break;
          }
        }
        if (existing >= 0) {
          lanes[lane] = null; // parent already tracked → this branch joins it
          branchStart = true;
          branchInto = existing;
        } else {
          lanes[lane] = p0;
        }
        for (var k = 1; k < parents.length; k++) {
          final pk = parents[k];
          var slot = -1;
          for (var i = 0; i < lanes.length; i++) {
            if (lanes[i] == pk) {
              slot = i;
              break;
            }
          }
          if (slot < 0) {
            slot = allocLane();
            lanes[slot] = pk;
            laneCi[slot] = _nextCi++ % 8;
          }
          if (k == 1) mergeFrom = slot;
        }
      }

      final through = before.intersection(occupied()).toList()..sort();
      out.add(
        c.copyWith(
          lane: lane,
          ci: ci,
          through: through,
          mergeFrom: mergeFrom,
          branchStart: branchStart,
          branchInto: branchInto,
          tip: expecting.isEmpty,
        ),
      );
    }
    return out;
  }
}

/// The lane colour of the commit each local branch points at, by branch name,
/// for [colourBranches]. Expects [commits] to have been laid out. Computed per
/// page alongside its lanes, so a refresh that moves no ref can colour the
/// branches without scanning every loaded commit again.
Map<String, int> branchLaneColors(List<Commit> commits) => {
  for (final c in commits)
    for (final r in c.refs)
      if (r.kind == RefKind.local) r.name: c.ci,
};

/// Colours each branch from [colors] ([branchLaneColors]); a branch not in it
/// keeps its existing [Branch.ci].
List<Branch> colourBranches(List<Branch> branches, Map<String, int> colors) => [
  for (final b in branches)
    if (colors[b.name] case final ci?) b.copyWith(ci: ci) else b,
];

/// Colours each branch by the lane colour of the commit it points at, so the
/// sidebar dot matches the graph. Expects [commits] to have been through
/// [assignLanes]. A branch whose tip is not among [commits] keeps its existing
/// [Branch.ci].
List<Branch> assignBranchColors(List<Branch> branches, List<Commit> commits) =>
    colourBranches(branches, branchLaneColors(commits));

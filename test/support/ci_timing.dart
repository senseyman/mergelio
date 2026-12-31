import 'package:mergelio/state/ci.dart';

/// CI waits short enough for tests to run through in milliseconds, in the
/// same proportions as the real ones where it matters: a restart's grace
/// outlasts several of its polls, and a read's delay is shorter than any poll.
const fastCiTiming = CiTiming(
  readDelay: Duration(milliseconds: 20),
  runsPoll: Duration(milliseconds: 200),
  jobLogPoll: Duration(milliseconds: 150),
  restartGrace: Duration(milliseconds: 800),
  restartPoll: Duration(milliseconds: 100),
);

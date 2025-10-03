import 'package:dartz/dartz.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:spotify/data/models/playlist/play_list_model.dart';
import 'package:spotify/data/models/playlist/play_list_params.dart';

abstract class PlayListFirebaseService {
  Future<Either<String, List<PlayListModel>>> getPlayListCollection();
  Future<Either<String, PlayListModel>> getPlayList(PlayListParams param);
  Future<Either<String, PlayListModel>> addPlayList(PlayListModel param);

  // Future<Either> addPlayList(PlayListModel param);
  Future<Either<String, bool>> deletePlayList(PlayListParams param);
}

class PlayListFirebaseServiceImpl extends PlayListFirebaseService {
  // final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref().child(
    "playlists",
  );

  @override
  Future<Either<String, PlayListModel>> addPlayList(PlayListModel param) async {
    try {
      final snapshot = await dbRef.child(param.id).get();

      if (snapshot.exists) {
        return Left("Playlist already exists.");
      }
      await dbRef.child(param.id).set(param.toJson());

      return Right(param);
    } catch (e) {
      return Left("Error adding playlist: $e");
    }
  }

  @override
  Future<Either<String, bool>> deletePlayList(PlayListParams param) async {
    try {
      await dbRef.child(param.playListId).remove();

      return const Right(true);
    } catch (e) {
      return Left("Error deleting playlist: $e");
    }
  }

  @override
  Future<Either<String, PlayListModel>> getPlayList(
    PlayListParams param,
  ) async {
    try {
      final snapshot = await dbRef.child(param.playListId).get();
      if (!snapshot.exists || snapshot.value == null) {
        return Left("Playlist not found");
      }
      final model = PlayListModel.fromJson(
        Map<String, dynamic>.from(snapshot.value as Map),
      );
      return Right(model);
    } catch (e) {
      return Left("Error getting playlist: $e");
    }
  }

  @override
  Future<Either<String, List<PlayListModel>>> getPlayListCollection() async {
    try {
      print("Repo: starting to fetch playlists...");
      final snapshot = await dbRef.get();
      print("Repo: snapshot received");

      if (!snapshot.exists || snapshot.value == null) {
        print("Repo: no playlists found");
        return Right([]);
      }

      final data = Map<String, dynamic>.from(snapshot.value as Map);
      final playlists =
          data.values
              .map(
                (json) =>
                    PlayListModel.fromJson(Map<String, dynamic>.from(json)),
              )
              .toList();

      print("Repo: first playlist id: ${playlists[0].id}");
      return Right(playlists);
    } catch (e, st) {
      print("Repo fetch exception: $e\n$st");
      return Left("Error fetching playlists: $e");
    }
  }

  // @override
  // Future<Either<String, List<PlayListModel>>> getPlayListCollection() async {
  //   try {
  //     print("Repo: fetching playlists...");
  //     final snapshot = await dbRef.get();
  //     if (!snapshot.exists || snapshot.value == null) return Right([]);
  //     final data = Map<String, dynamic>.from(snapshot.value as Map);
  //     final playlists =
  //         data.values
  //             .map(
  //               (json) =>
  //                   PlayListModel.fromJson(Map<String, dynamic>.from(json)),
  //             )
  //             .toList();
  //     print("first: ${playlists[0].id}");
  //     return Right(playlists);
  //   } catch (e) {
  //     return Left("Error fetching playlists: $e");
  //   }
  // }
}

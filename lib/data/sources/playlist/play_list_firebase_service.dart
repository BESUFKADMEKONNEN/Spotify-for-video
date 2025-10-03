import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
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
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final String collectionName = "playlists";

  @override
  Future<Either<String, PlayListModel>> addPlayList(PlayListModel param) async {
    try {
      final docRef = firestore.collection(collectionName).doc(param.id);

      await docRef.set(param.toJson());

      return Right(param);
    } catch (e) {
      return Left("Error adding playlist: $e");
    }
  }

  @override
  Future<Either<String, bool>> deletePlayList(PlayListParams param) async {
    try {
      final docRef = firestore.collection(collectionName).doc(param.playListId);

      await docRef.delete();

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
      final docRef = firestore.collection(collectionName).doc(param.playListId);
      final doc = await docRef.get();

      if (!doc.exists || doc.data() == null) {
        return Left("Playlist not found");
      }

      final model = PlayListModel.fromJson(doc.data()!);

      return Right(model);
    } catch (e) {
      return Left("Error getting playlist: $e");
    }
  }

  @override
  Future<Either<String, List<PlayListModel>>> getPlayListCollection() async {
    try {
      final snapshot = await firestore.collection(collectionName).get();

      final playlists =
          snapshot.docs
              .map((doc) => PlayListModel.fromJson(doc.data()))
              .toList();

      return Right(playlists);
    } catch (e) {
      return Left("Error fetching playlists: $e");
    }
  }
}

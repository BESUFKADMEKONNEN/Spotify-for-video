import 'package:dartz/dartz.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:spotify/data/models/favourite/favourite_model.dart';
import 'package:spotify/data/models/favourite/favourute_params.dart';

abstract class FavouriteFirebaseService {
  Future<Either<String, List<FavouriteModel>>> getFavouriteCollection();
  Future<Either<String, FavouriteModel>> getFavourite(FavouriteParams param);
  Future<Either<String, FavouriteModel>> addFavourite(FavouriteModel param);

  Future<Either<String, bool>> deleteFavourite(FavouriteParams param);
  // Future<Either> addPlayList(PlayListModel param);
}

class FavouriteFirebaseServiceImpl extends FavouriteFirebaseService {
  // final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final DatabaseReference dbRef = FirebaseDatabase.instance.ref().child(
    "playlists",
  );

  @override
  Future<Either<String, FavouriteModel>> addFavourite(
    FavouriteModel param,
  ) async {
    try {
      final snapshot = await dbRef.child(param.id).get();

      if (snapshot.exists) {
        return Left("Favourite already exists.");
      }
      await dbRef.child(param.id).set(param.toJson());

      return Right(param);
    } catch (e) {
      return Left("Error adding Favourite: $e");
    }
  }

  @override
  Future<Either<String, bool>> deleteFavourite(FavouriteParams param) async {
    try {
      await dbRef.child(param.favouriteId).remove();

      return const Right(true);
    } catch (e) {
      return Left("Error deleting playlist: $e");
    }
  }

  @override
  Future<Either<String, FavouriteModel>> getFavourite(
    FavouriteParams param,
  ) async {
    try {
      final snapshot = await dbRef.child(param.favouriteId).get();
      if (!snapshot.exists || snapshot.value == null) {
        return Left("Favourite not found");
      }
      final model = FavouriteModel.fromJson(
        Map<String, dynamic>.from(snapshot.value as Map),
      );
      return Right(model);
    } catch (e) {
      return Left("Error getting favourite: $e");
    }
  }

  @override
  Future<Either<String, List<FavouriteModel>>> getFavouriteCollection() async {
    try {
      final snapshot = await dbRef.get();

      if (!snapshot.exists || snapshot.value == null) {
        return Right([]);
      }

      final data = Map<String, dynamic>.from(snapshot.value as Map);

      final favourites = <FavouriteModel>[];

      for (int i = 0; i < data.values.length; i++) {
        final jsonRaw = data.values.elementAt(i);
        try {
          final json = Map<String, dynamic>.from(jsonRaw as Map);
          final model = FavouriteModel.fromJson(json);
          favourites.add(model);
        } catch (itemError) {
          return Left(itemError.toString());
        }
      }

      return Right(favourites);
    } catch (e) {
      return Left("Error fetching Favourites: $e");
    }
  }
}

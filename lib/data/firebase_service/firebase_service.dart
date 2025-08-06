import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/data/DM/categorydm.dart';
import 'package:evently/data/DM/userDM.dart';
import 'package:evently/data/event/event_dm.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseServices {
  static CollectionReference<EventDM> getCollectionObject() {
    FirebaseFirestore db = FirebaseFirestore.instance;
    CollectionReference<EventDM> eventsCollection = db
        .collection("events")
        .withConverter(
          fromFirestore:
              (snapshot, options) => EventDM.fromJson(snapshot.data()!),
          toFirestore: (event, options) => event.toJson(),
        );
    return eventsCollection;
  }

  static Future<void> addEventToFireStore(EventDM event) async {
    CollectionReference<EventDM> eventsCollection = getCollectionObject();
    DocumentReference<EventDM> document = eventsCollection.doc();
    event.id = document.id;
    document.set(event);
  }

  static Future<List<EventDM>> getEventsFromFireStore(
    CategoryDM category,
  ) async {
    CollectionReference<EventDM> eventsCollection = getCollectionObject();
    QuerySnapshot<EventDM> collectionSnapShot =
        await eventsCollection
            .where(
              "categoryId",
              isEqualTo: category.id == '0' ? null : category.id,
            )
            .orderBy('dateTime')
            .get();
    List<QueryDocumentSnapshot<EventDM>> documentsSnapShot =
        collectionSnapShot.docs;
    List<EventDM> events =
        documentsSnapShot.map((document) => document.data()).toList();
    return events;
  }

  static Future<List<EventDM>> getFavouriteEvents() async {
    final user = UserDM.currentUser;

    if (user?.favoriteEventsId == null || user!.favoriteEventsId.isEmpty) {
      return [];
    }
    CollectionReference<EventDM> eventsCollection = getCollectionObject();
    QuerySnapshot<EventDM> querySnapshot =
        await eventsCollection
            .where(
              FieldPath.documentId,
              whereIn: UserDM.currentUser!.favoriteEventsId,
            )
            .get();

    List<EventDM> favEvents =
        querySnapshot.docs.map((docSnapshot) => docSnapshot.data()).toList();
    return favEvents;
  }

  static Future<void> addFavoriteEvent(String eventId) {
    UserDM currentUser = UserDM.currentUser!;
    currentUser.favoriteEventsId.add(eventId);
    return updateUser(currentUser);
  }

  static Future<void> removeFavoriteEvent(String eventId) {
    UserDM currentUser = UserDM.currentUser!;
    currentUser.favoriteEventsId.remove(eventId);
    return updateUser(currentUser);
  }

  static Stream<List<EventDM>> getEventsRealTimeFromFireStore(
    CategoryDM category,
  ) async* {
    CollectionReference<EventDM> eventsCollection = getCollectionObject();
    Stream<QuerySnapshot<EventDM>> allSnapShots =
        eventsCollection
            .where(
              "categoryId",
              isEqualTo: category.id == "0" ? null : category.id,
            )
            .orderBy("dateTime")
            .snapshots();
    Stream<List<EventDM>> eventsStream = allSnapShots.map(
      (snapShot) => snapShot.docs.map((event) => event.data()).toList(),
    );
    yield* eventsStream;
  }

  static Future<void> signUp(String email, String password, String name) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    UserDM user = UserDM(
      id: credential.user!.uid,
      name: name,
      email: email,
      favoriteEventsId: [],
    );
    await addUserToFireStore(user);
  }

  static Future<void> signIn(String email, String password) async {
    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    UserDM user = await getUserFromFireStore(credential.user!.uid);
    UserDM.currentUser = user;
  }

  static CollectionReference<UserDM> getUserCollection() {
    FirebaseFirestore db = FirebaseFirestore.instance;
    CollectionReference<UserDM> usersCollection = db
        .collection("users")
        .withConverter<UserDM>(
          fromFirestore:
              (snapshot, options) => UserDM.fromJson(snapshot.data()!),
          toFirestore: (user, options) => user.toJson(),
        );
    return usersCollection;
  }

  static Future<void> addUserToFireStore(UserDM user) {
    CollectionReference<UserDM> userCollection = getUserCollection();
    DocumentReference<UserDM> userDocument = userCollection.doc(user.id);
    return userDocument.set(user);
  }

  static Future<UserDM> getUserFromFireStore(String uid) async {
    CollectionReference<UserDM> usersCollections = getUserCollection();
    DocumentReference<UserDM> userDocument = usersCollections.doc(uid);
    DocumentSnapshot<UserDM> userSnapShot = await userDocument.get();
    UserDM user = userSnapShot.data()!;
    return user;
  }

  static Future<void> updateUser(UserDM user) {
    CollectionReference<UserDM> userCollection = getUserCollection();
    DocumentReference<UserDM> userDocument = userCollection.doc(user.id);
    return userDocument.set(user);
  }

  static Future<void> loginWithGoogle() async {
    final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();

    final GoogleSignInAuthentication? googleAuth =
        await googleUser?.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth?.accessToken,
      idToken: googleAuth?.idToken,
    );

    var userData = await FirebaseAuth.instance.signInWithCredential(credential);
    final String uid = userData.user!.uid;

    UserDM? existingUser;
    try {
      existingUser = await getUserFromFireStore(uid);
    } catch (e) {
      existingUser = null;
    }

    if (existingUser != null) {
      UserDM.currentUser = existingUser;
    } else {
      UserDM newUser = UserDM(
        id: uid,
        name: userData.user!.displayName ?? '',
        email: userData.user!.email ?? '',
        favoriteEventsId: [],
      );
      await addUserToFireStore(newUser);
      UserDM.currentUser = newUser;
    }
  }

  static Future<void> updateEvent(EventDM event) async {
    CollectionReference<EventDM> eventsCollection = getCollectionObject();
    DocumentReference<EventDM> document = eventsCollection.doc(event.id);

    return await document.update(event.toJson());
  }

  static Future<void> deleteEvent(EventDM event) async {
    CollectionReference<EventDM> eventsCollection = getCollectionObject();
    DocumentReference<EventDM> document = eventsCollection.doc(event.id);

    return await document.delete();
  }

  static Future resetPassword(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
    } catch (e) {
      rethrow;
    }
  }
}

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'salon_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SalonSearchQuery)
final salonSearchQueryProvider = SalonSearchQueryProvider._();

final class SalonSearchQueryProvider
    extends $NotifierProvider<SalonSearchQuery, String> {
  SalonSearchQueryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'salonSearchQueryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$salonSearchQueryHash();

  @$internal
  @override
  SalonSearchQuery create() => SalonSearchQuery();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$salonSearchQueryHash() => r'35f810aa181b5d404c2675988cca5799beae32e5';

abstract class _$SalonSearchQuery extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(CategoryFilter)
final categoryFilterProvider = CategoryFilterProvider._();

final class CategoryFilterProvider
    extends $NotifierProvider<CategoryFilter, int?> {
  CategoryFilterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoryFilterProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoryFilterHash();

  @$internal
  @override
  CategoryFilter create() => CategoryFilter();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int?>(value),
    );
  }
}

String _$categoryFilterHash() => r'0efb295cff4a9cbb4e62252f65ea2e8a1f500b9b';

abstract class _$CategoryFilter extends $Notifier<int?> {
  int? build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int?, int?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int?, int?>,
              int?,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(salons)
final salonsProvider = SalonsProvider._();

final class SalonsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Salon>>,
          List<Salon>,
          FutureOr<List<Salon>>
        >
    with $FutureModifier<List<Salon>>, $FutureProvider<List<Salon>> {
  SalonsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'salonsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$salonsHash();

  @$internal
  @override
  $FutureProviderElement<List<Salon>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Salon>> create(Ref ref) {
    return salons(ref);
  }
}

String _$salonsHash() => r'e8dbab6878bd2bef2c5f6cbc7ef4ac938f049e3d';

@ProviderFor(categories)
final categoriesProvider = CategoriesProvider._();

final class CategoriesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Category>>,
          List<Category>,
          FutureOr<List<Category>>
        >
    with $FutureModifier<List<Category>>, $FutureProvider<List<Category>> {
  CategoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'categoriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$categoriesHash();

  @$internal
  @override
  $FutureProviderElement<List<Category>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Category>> create(Ref ref) {
    return categories(ref);
  }
}

String _$categoriesHash() => r'51baa13b1509d41b27a275ae08113a1e95478dfb';

@ProviderFor(salonDetails)
final salonDetailsProvider = SalonDetailsFamily._();

final class SalonDetailsProvider
    extends $FunctionalProvider<AsyncValue<Salon>, Salon, FutureOr<Salon>>
    with $FutureModifier<Salon>, $FutureProvider<Salon> {
  SalonDetailsProvider._({
    required SalonDetailsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'salonDetailsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$salonDetailsHash();

  @override
  String toString() {
    return r'salonDetailsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Salon> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Salon> create(Ref ref) {
    final argument = this.argument as int;
    return salonDetails(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SalonDetailsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$salonDetailsHash() => r'b0f89681aa39f2c77c36cbf80c2e6c7a291a2384';

final class SalonDetailsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Salon>, int> {
  SalonDetailsFamily._()
    : super(
        retry: null,
        name: r'salonDetailsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SalonDetailsProvider call(int salonId) =>
      SalonDetailsProvider._(argument: salonId, from: this);

  @override
  String toString() => r'salonDetailsProvider';
}

@ProviderFor(salonServices)
final salonServicesProvider = SalonServicesFamily._();

final class SalonServicesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Service>>,
          List<Service>,
          FutureOr<List<Service>>
        >
    with $FutureModifier<List<Service>>, $FutureProvider<List<Service>> {
  SalonServicesProvider._({
    required SalonServicesFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'salonServicesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$salonServicesHash();

  @override
  String toString() {
    return r'salonServicesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Service>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Service>> create(Ref ref) {
    final argument = this.argument as int;
    return salonServices(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SalonServicesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$salonServicesHash() => r'12e3b40492fe38183cd861babe3f60134d94d340';

final class SalonServicesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Service>>, int> {
  SalonServicesFamily._()
    : super(
        retry: null,
        name: r'salonServicesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SalonServicesProvider call(int salonId) =>
      SalonServicesProvider._(argument: salonId, from: this);

  @override
  String toString() => r'salonServicesProvider';
}

@ProviderFor(salonStylists)
final salonStylistsProvider = SalonStylistsFamily._();

final class SalonStylistsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Stylist>>,
          List<Stylist>,
          FutureOr<List<Stylist>>
        >
    with $FutureModifier<List<Stylist>>, $FutureProvider<List<Stylist>> {
  SalonStylistsProvider._({
    required SalonStylistsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'salonStylistsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$salonStylistsHash();

  @override
  String toString() {
    return r'salonStylistsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Stylist>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Stylist>> create(Ref ref) {
    final argument = this.argument as int;
    return salonStylists(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SalonStylistsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$salonStylistsHash() => r'02ebefae0e451b2187793fa82c670eb4fc338cee';

final class SalonStylistsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Stylist>>, int> {
  SalonStylistsFamily._()
    : super(
        retry: null,
        name: r'salonStylistsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SalonStylistsProvider call(int salonId) =>
      SalonStylistsProvider._(argument: salonId, from: this);

  @override
  String toString() => r'salonStylistsProvider';
}

@ProviderFor(salonReviews)
final salonReviewsProvider = SalonReviewsFamily._();

final class SalonReviewsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Review>>,
          List<Review>,
          FutureOr<List<Review>>
        >
    with $FutureModifier<List<Review>>, $FutureProvider<List<Review>> {
  SalonReviewsProvider._({
    required SalonReviewsFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'salonReviewsProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$salonReviewsHash();

  @override
  String toString() {
    return r'salonReviewsProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Review>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Review>> create(Ref ref) {
    final argument = this.argument as int;
    return salonReviews(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is SalonReviewsProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$salonReviewsHash() => r'25ae1232628b8036ab89df88e2eb8aec6e68c74a';

final class SalonReviewsFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<Review>>, int> {
  SalonReviewsFamily._()
    : super(
        retry: null,
        name: r'salonReviewsProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SalonReviewsProvider call(int salonId) =>
      SalonReviewsProvider._(argument: salonId, from: this);

  @override
  String toString() => r'salonReviewsProvider';
}

@ProviderFor(myBookings)
final myBookingsProvider = MyBookingsProvider._();

final class MyBookingsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Booking>>,
          List<Booking>,
          FutureOr<List<Booking>>
        >
    with $FutureModifier<List<Booking>>, $FutureProvider<List<Booking>> {
  MyBookingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'myBookingsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$myBookingsHash();

  @$internal
  @override
  $FutureProviderElement<List<Booking>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Booking>> create(Ref ref) {
    return myBookings(ref);
  }
}

String _$myBookingsHash() => r'b44049dcd752e6a9c8a1a869a8c484bbef6a2ce8';

@ProviderFor(chatRooms)
final chatRoomsProvider = ChatRoomsProvider._();

final class ChatRoomsProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ChatRoom>>,
          List<ChatRoom>,
          FutureOr<List<ChatRoom>>
        >
    with $FutureModifier<List<ChatRoom>>, $FutureProvider<List<ChatRoom>> {
  ChatRoomsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'chatRoomsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$chatRoomsHash();

  @$internal
  @override
  $FutureProviderElement<List<ChatRoom>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ChatRoom>> create(Ref ref) {
    return chatRooms(ref);
  }
}

String _$chatRoomsHash() => r'964f4de6b670a987d935d8528f6df7f788abdc54';

@ProviderFor(chatMessages)
final chatMessagesProvider = ChatMessagesFamily._();

final class ChatMessagesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<ChatMessage>>,
          List<ChatMessage>,
          FutureOr<List<ChatMessage>>
        >
    with
        $FutureModifier<List<ChatMessage>>,
        $FutureProvider<List<ChatMessage>> {
  ChatMessagesProvider._({
    required ChatMessagesFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'chatMessagesProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$chatMessagesHash();

  @override
  String toString() {
    return r'chatMessagesProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<ChatMessage>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<ChatMessage>> create(Ref ref) {
    final argument = this.argument as int;
    return chatMessages(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is ChatMessagesProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chatMessagesHash() => r'b416f62a43d85c4689b72f1d86534c68fbccfe30';

final class ChatMessagesFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<List<ChatMessage>>, int> {
  ChatMessagesFamily._()
    : super(
        retry: null,
        name: r'chatMessagesProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ChatMessagesProvider call(int roomId) =>
      ChatMessagesProvider._(argument: roomId, from: this);

  @override
  String toString() => r'chatMessagesProvider';
}

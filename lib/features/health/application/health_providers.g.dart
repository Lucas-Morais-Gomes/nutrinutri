// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'health_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(healthDataSource)
final healthDataSourceProvider = HealthDataSourceProvider._();

final class HealthDataSourceProvider
    extends
        $FunctionalProvider<
          HealthDataSource,
          HealthDataSource,
          HealthDataSource
        >
    with $Provider<HealthDataSource> {
  HealthDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthDataSourceHash();

  @$internal
  @override
  $ProviderElement<HealthDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HealthDataSource create(Ref ref) {
    return healthDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthDataSource>(value),
    );
  }
}

String _$healthDataSourceHash() => r'ca2ca46c7ea003677fd74e5765c4a92688e717d1';

@ProviderFor(healthRepository)
final healthRepositoryProvider = HealthRepositoryProvider._();

final class HealthRepositoryProvider
    extends
        $FunctionalProvider<
          HealthRepository,
          HealthRepository,
          HealthRepository
        >
    with $Provider<HealthRepository> {
  HealthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthRepositoryHash();

  @$internal
  @override
  $ProviderElement<HealthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HealthRepository create(Ref ref) {
    return healthRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthRepository>(value),
    );
  }
}

String _$healthRepositoryHash() => r'b859743402602ff1eb34682bc7fba3d17425c984';

@ProviderFor(healthSyncService)
final healthSyncServiceProvider = HealthSyncServiceProvider._();

final class HealthSyncServiceProvider
    extends
        $FunctionalProvider<
          HealthSyncService,
          HealthSyncService,
          HealthSyncService
        >
    with $Provider<HealthSyncService> {
  HealthSyncServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthSyncServiceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthSyncServiceHash();

  @$internal
  @override
  $ProviderElement<HealthSyncService> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  HealthSyncService create(Ref ref) {
    return healthSyncService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthSyncService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthSyncService>(value),
    );
  }
}

String _$healthSyncServiceHash() => r'defd5fc6a22f1ebdaa65365bd79ed6b44e48887a';

/// Bumped after any sync or settings change so dependent providers refetch.

@ProviderFor(HealthRevision)
final healthRevisionProvider = HealthRevisionProvider._();

/// Bumped after any sync or settings change so dependent providers refetch.
final class HealthRevisionProvider
    extends $NotifierProvider<HealthRevision, int> {
  /// Bumped after any sync or settings change so dependent providers refetch.
  HealthRevisionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthRevisionProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthRevisionHash();

  @$internal
  @override
  HealthRevision create() => HealthRevision();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$healthRevisionHash() => r'64d7fbfd9c596f45e79d282b8983daf753ba845b';

/// Bumped after any sync or settings change so dependent providers refetch.

abstract class _$HealthRevision extends $Notifier<int> {
  int build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<int, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<int, int>,
              int,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

@ProviderFor(healthOverview)
final healthOverviewProvider = HealthOverviewProvider._();

final class HealthOverviewProvider
    extends
        $FunctionalProvider<
          AsyncValue<HealthOverview>,
          HealthOverview,
          FutureOr<HealthOverview>
        >
    with $FutureModifier<HealthOverview>, $FutureProvider<HealthOverview> {
  HealthOverviewProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthOverviewProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthOverviewHash();

  @$internal
  @override
  $FutureProviderElement<HealthOverview> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<HealthOverview> create(Ref ref) {
    return healthOverview(ref);
  }
}

String _$healthOverviewHash() => r'c92e3734cb8f3e56646ce0f0bf65612dcc35ab92';

@ProviderFor(healthDay)
final healthDayProvider = HealthDayFamily._();

final class HealthDayProvider
    extends
        $FunctionalProvider<
          AsyncValue<DailyHealthData?>,
          DailyHealthData?,
          FutureOr<DailyHealthData?>
        >
    with $FutureModifier<DailyHealthData?>, $FutureProvider<DailyHealthData?> {
  HealthDayProvider._({
    required HealthDayFamily super.from,
    required DateTime super.argument,
  }) : super(
         retry: null,
         name: r'healthDayProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$healthDayHash();

  @override
  String toString() {
    return r'healthDayProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<DailyHealthData?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<DailyHealthData?> create(Ref ref) {
    final argument = this.argument as DateTime;
    return healthDay(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is HealthDayProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$healthDayHash() => r'c3b734fd00211fe41a59d79f544563c23b3644a7';

final class HealthDayFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<DailyHealthData?>, DateTime> {
  HealthDayFamily._()
    : super(
        retry: null,
        name: r'healthDayProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  HealthDayProvider call(DateTime date) =>
      HealthDayProvider._(argument: date, from: this);

  @override
  String toString() => r'healthDayProvider';
}

@ProviderFor(HealthSyncController)
final healthSyncControllerProvider = HealthSyncControllerProvider._();

final class HealthSyncControllerProvider
    extends $NotifierProvider<HealthSyncController, HealthSyncUiState> {
  HealthSyncControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'healthSyncControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$healthSyncControllerHash();

  @$internal
  @override
  HealthSyncController create() => HealthSyncController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HealthSyncUiState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HealthSyncUiState>(value),
    );
  }
}

String _$healthSyncControllerHash() =>
    r'1ae2a16c197e2b140fce76ae7bbaeb72eba3ef67';

abstract class _$HealthSyncController extends $Notifier<HealthSyncUiState> {
  HealthSyncUiState build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<HealthSyncUiState, HealthSyncUiState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<HealthSyncUiState, HealthSyncUiState>,
              HealthSyncUiState,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

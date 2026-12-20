/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'dart:async' as _ida;
import 'package:http/http.dart' as _i85jenna;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'package:testing_client/src/protocol/dustloop/assignment_suggestion.dart'
    as _iftlqu7k;
import 'package:testing_client/src/protocol/dustloop/camera_candidate.dart'
    as _iqpp3n1l;
import 'package:testing_client/src/protocol/dustloop/case_event.dart'
    as _i6v72dug;
import 'package:testing_client/src/protocol/dustloop/crew.dart' as _ikxw7n2e;
import 'package:testing_client/src/protocol/dustloop/dust_notification.dart'
    as _ivkd5qyl;
import 'package:testing_client/src/protocol/dustloop/facility.dart'
    as _imkclfo6;
import 'package:testing_client/src/protocol/dustloop/handoff.dart' as _imkum8gy;
import 'package:testing_client/src/protocol/dustloop/incident.dart'
    as _isn33rmc;
import 'package:testing_client/src/protocol/dustloop/material_lot.dart'
    as _i5ezbz3l;
import 'package:testing_client/src/protocol/dustloop/role_profile.dart'
    as _ihzi9t92;
import 'package:testing_client/src/protocol/greetings/greeting.dart'
    as _i0q37j2a;
import 'protocol.dart' as _il2as5qe;

/// By extending [EmailOtpIdpBaseEndpoint], the email identity provider
/// endpoints, including the passwordless sign-in with one-time passwords, are
/// made available on the server and enable the corresponding sign-in widget on
/// the client.
///
/// Extend [EmailIdpBaseEndpoint] instead for the password based sign-in only.
/// {@category Endpoint}
class EndpointEmailIdp extends _iaic.EndpointEmailOtpIdpBase {
  EndpointEmailIdp(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'emailIdp';

  /// Starts a passwordless login by sending a one-time password to [email].
  ///
  /// The code is sent whether or not an account is registered for the email.
  /// If none is, verifying the code lets the user create a new account.
  ///
  /// Always returns a login request ID, which must be passed to
  /// [verifyOtpLoginCode] together with the one-time password.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the email is
  ///   not valid.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  ///   one-time passwords have been requested for the email.
  @override
  _ida.Future<_isc.UuidValue> startOtpLogin({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startOtpLogin',
        {'email': email},
      );

  /// Verifies a one-time password and returns a token to complete the login.
  ///
  /// If [EmailAccountOtpVerificationResult.accountExists] is `true`, pass the
  /// token to [finishOtpLogin] to sign in. Otherwise, have the user accept the
  /// terms (and optionally set a password if
  /// [EmailAccountOtpVerificationResult.allowPassword] is `true`) and pass it
  /// to [finishOtpRegistration] to create the account.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts to verify the code.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists for
  ///   the given [otpLoginRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<_iaic.EmailAccountOtpVerificationResult> verifyOtpLoginCode({
    required _isc.UuidValue otpLoginRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<_iaic.EmailAccountOtpVerificationResult>(
    'emailIdp',
    'verifyOtpLoginCode',
    {
      'otpLoginRequestId': otpLoginRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a passwordless login for an existing account and returns a new
  /// session.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or no account exists for the email.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpLogin({
    required String otpLoginToken,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpLogin',
    {'otpLoginToken': otpLoginToken},
  );

  /// Completes a passwordless login for an email without an account, by
  /// creating a new auth user with a profile and attaching the verified email
  /// to it.
  ///
  /// Must only be called after the user accepted the terms. The [password] is
  /// optional, and may only be set if
  /// [EmailAccountOtpVerificationResult.allowPassword] was `true`.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the login request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if a password is
  ///   given but not allowed, or it does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [otpLoginToken] is
  ///   invalid or an account already exists for the email.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishOtpRegistration({
    required String otpLoginToken,
    String? password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishOtpRegistration',
    {
      'otpLoginToken': otpLoginToken,
      'password': password,
    },
  );

  /// Logs in the user and returns a new session.
  ///
  /// Throws an [EmailAccountLoginException] in case of errors, with reason:
  /// - [EmailAccountLoginExceptionReason.invalidCredentials] if the email or
  ///   password is incorrect.
  /// - [EmailAccountLoginExceptionReason.tooManyAttempts] if there have been
  ///   too many failed login attempts.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<_iacc.AuthSuccess> login({
    required String email,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'login',
    {
      'email': email,
      'password': password,
    },
  );

  /// Starts the registration for a new user account with an email-based login
  /// associated to it.
  ///
  /// Upon successful completion of this method, an email will have been
  /// sent to [email] with a verification link, which the user must open to
  /// complete the registration.
  ///
  /// Returns an account request ID, which can be used to complete the
  /// registration. If the email is already registered, the returned ID will not
  /// be valid.
  ///
  /// Throws an [EmailAccountRequestException] with reason
  /// [EmailAccountRequestExceptionReason.tooManyAttempts] if too many
  /// registrations have been started for [email] within the configured
  /// timeframe.
  @override
  _ida.Future<_isc.UuidValue> startRegistration({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startRegistration',
        {'email': email},
      );

  /// Verifies an account request code and returns a token
  /// that can be used to complete the account creation.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if no request exists
  ///   for the given [accountRequestId] or [verificationCode] is invalid.
  @override
  _ida.Future<String> verifyRegistrationCode({
    required _isc.UuidValue accountRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyRegistrationCode',
    {
      'accountRequestId': accountRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a new account registration, creating a new auth user with a
  /// profile and attaching the given email account to it.
  ///
  /// Throws an [EmailAccountRequestException] in case of errors, with reason:
  /// - [EmailAccountRequestExceptionReason.expired] if the account request has
  ///   already expired.
  /// - [EmailAccountRequestExceptionReason.policyViolation] if the password
  ///   does not comply with the password policy.
  /// - [EmailAccountRequestExceptionReason.invalid] if the [registrationToken]
  ///   is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  ///
  /// Returns a session for the newly created user.
  @override
  _ida.Future<_iacc.AuthSuccess> finishRegistration({
    required String registrationToken,
    required String password,
  }) => caller.callServerEndpoint<_iacc.AuthSuccess>(
    'emailIdp',
    'finishRegistration',
    {
      'registrationToken': registrationToken,
      'password': password,
    },
  );

  /// Requests a password reset for [email].
  ///
  /// If the email address is registered, an email with reset instructions will
  /// be send out. If the email is unknown, this method will have no effect.
  ///
  /// Always returns a password reset request ID, which can be used to complete
  /// the reset. If the email is not registered, the returned ID will not be
  /// valid.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to request a password reset.
  ///
  @override
  _ida.Future<_isc.UuidValue> startPasswordReset({required String email}) =>
      caller.callServerEndpoint<_isc.UuidValue>(
        'emailIdp',
        'startPasswordReset',
        {'email': email},
      );

  /// Verifies a password reset code and returns a finishPasswordResetToken
  /// that can be used to finish the password reset.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.tooManyAttempts] if the user has
  ///   made too many attempts trying to verify the password reset.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// If multiple steps are required to complete the password reset, this endpoint
  /// should be overridden to return credentials for the next step instead
  /// of the credentials for setting the password.
  @override
  _ida.Future<String> verifyPasswordResetCode({
    required _isc.UuidValue passwordResetRequestId,
    required String verificationCode,
  }) => caller.callServerEndpoint<String>(
    'emailIdp',
    'verifyPasswordResetCode',
    {
      'passwordResetRequestId': passwordResetRequestId,
      'verificationCode': verificationCode,
    },
  );

  /// Completes a password reset request by setting a new password.
  ///
  /// The [verificationCode] returned from [verifyPasswordResetCode] is used to
  /// validate the password reset request.
  ///
  /// Throws an [EmailAccountPasswordResetException] in case of errors, with reason:
  /// - [EmailAccountPasswordResetExceptionReason.expired] if the password reset
  ///   request has already expired.
  /// - [EmailAccountPasswordResetExceptionReason.policyViolation] if the new
  ///   password does not comply with the password policy.
  /// - [EmailAccountPasswordResetExceptionReason.invalid] if no request exists
  ///   for the given [passwordResetRequestId] or [verificationCode] is invalid.
  ///
  /// Throws an [AuthUserBlockedException] if the auth user is blocked.
  @override
  _ida.Future<void> finishPasswordReset({
    required String finishPasswordResetToken,
    required String newPassword,
  }) => caller.callServerEndpoint<void>(
    'emailIdp',
    'finishPasswordReset',
    {
      'finishPasswordResetToken': finishPasswordResetToken,
      'newPassword': newPassword,
    },
  );

  @override
  _ida.Future<bool> hasAccount() => caller.callServerEndpoint<bool>(
    'emailIdp',
    'hasAccount',
    {},
  );
}

/// By extending [RefreshJwtTokensEndpoint], the JWT token refresh endpoint
/// is made available on the server and enables automatic token refresh on the client.
/// {@category Endpoint}
class EndpointJwtRefresh extends _iacc.EndpointRefreshJwtTokens {
  EndpointJwtRefresh(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'jwtRefresh';

  /// Creates a new token pair for the given [refreshToken].
  ///
  /// If [refreshToken] is omitted, cookie-mode web clients fall back to the
  /// configured HttpOnly refresh cookie. When neither source is present this
  /// throws [RefreshTokenNotFoundException], the same public "no usable refresh
  /// credential" exception used for unknown refresh tokens.
  ///
  /// Can throw the following exceptions:
  /// -[RefreshTokenMalformedException]: refresh token is malformed and could
  ///   not be parsed. Not expected to happen for tokens issued by the server.
  /// -[RefreshTokenNotFoundException]: refresh token is unknown to the server.
  ///   Either the token was deleted or generated by a different server.
  /// -[RefreshTokenExpiredException]: refresh token has expired. Will happen
  ///   only if it has not been used within configured `refreshTokenLifetime`.
  /// -[RefreshTokenInvalidSecretException]: refresh token is incorrect, meaning
  ///   it does not refer to the current secret refresh token. This indicates
  ///   either a malfunctioning client or a malicious attempt by someone who has
  ///   obtained the refresh token. In this case the underlying refresh token
  ///   will be deleted, and access to it will expire fully when the last access
  ///   token is elapsed.
  ///
  /// This endpoint is unauthenticated, meaning the client won't include any
  /// authentication information with the call.
  @override
  _ida.Future<_iacc.AuthSuccess> refreshAccessToken({String? refreshToken}) =>
      caller.callServerEndpoint<_iacc.AuthSuccess>(
        'jwtRefresh',
        'refreshAccessToken',
        {'refreshToken': refreshToken},
        authenticated: false,
      );
}

/// The hackathon workflow. Every public method checks the authenticated role.
/// {@category Endpoint}
class EndpointDustloop extends _isc.EndpointRef {
  EndpointDustloop(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'dustloop';

  _ida.Future<_ihzi9t92.RoleProfile> profile() =>
      caller.callServerEndpoint<_ihzi9t92.RoleProfile>(
        'dustloop',
        'profile',
        {},
      );

  _ida.Future<_ihzi9t92.RoleProfile> claimDemoRole(
    String role,
    String code,
  ) => caller.callServerEndpoint<_ihzi9t92.RoleProfile>(
    'dustloop',
    'claimDemoRole',
    {
      'role': role,
      'code': code,
    },
  );

  _ida.Future<void> seedDemo() => caller.callServerEndpoint<void>(
    'dustloop',
    'seedDemo',
    {},
  );

  _ida.Future<_isn33rmc.Incident> submit(
    String description,
    String area,
    double latitude,
    double longitude,
    String flags,
    String? photoPath,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'submit',
    {
      'description': description,
      'area': area,
      'latitude': latitude,
      'longitude': longitude,
      'flags': flags,
      'photoPath': photoPath,
    },
  );

  _ida.Future<List<_isn33rmc.Incident>> incidents() =>
      caller.callServerEndpoint<List<_isn33rmc.Incident>>(
        'dustloop',
        'incidents',
        {},
      );

  _ida.Future<_isn33rmc.Incident> incident(int id) =>
      caller.callServerEndpoint<_isn33rmc.Incident>(
        'dustloop',
        'incident',
        {'id': id},
      );

  _ida.Future<List<_i6v72dug.CaseEvent>> events(int id) =>
      caller.callServerEndpoint<List<_i6v72dug.CaseEvent>>(
        'dustloop',
        'events',
        {'id': id},
      );

  _ida.Future<List<_ivkd5qyl.DustNotification>> notifications() =>
      caller.callServerEndpoint<List<_ivkd5qyl.DustNotification>>(
        'dustloop',
        'notifications',
        {},
      );

  _ida.Future<void> markNotificationRead(int id) =>
      caller.callServerEndpoint<void>(
        'dustloop',
        'markNotificationRead',
        {'id': id},
      );

  _ida.Future<List<_i5ezbz3l.MaterialLot>> lots(int id) =>
      caller.callServerEndpoint<List<_i5ezbz3l.MaterialLot>>(
        'dustloop',
        'lots',
        {'id': id},
      );

  _ida.Future<_imkum8gy.Handoff?> handoff(int id) =>
      caller.callServerEndpoint<_imkum8gy.Handoff?>(
        'dustloop',
        'handoff',
        {'id': id},
      );

  _ida.Future<String?> photoUrl(
    int id,
    String kind,
  ) => caller.callServerEndpoint<String?>(
    'dustloop',
    'photoUrl',
    {
      'id': id,
      'kind': kind,
    },
  );

  _ida.Future<String> uploadDescription(
    String kind,
    int? incidentId,
  ) => caller.callServerEndpoint<String>(
    'dustloop',
    'uploadDescription',
    {
      'kind': kind,
      'incidentId': incidentId,
    },
  );

  _ida.Future<bool> verifyUpload(String path) =>
      caller.callServerEndpoint<bool>(
        'dustloop',
        'verifyUpload',
        {'path': path},
      );

  _ida.Future<_isn33rmc.Incident> addInformation(
    int id,
    String information,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'addInformation',
    {
      'id': id,
      'information': information,
    },
  );

  _ida.Future<_isn33rmc.Incident> review(
    int id,
    String decision,
    String category,
    String reason,
    int? priorityOverride,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'review',
    {
      'id': id,
      'decision': decision,
      'category': category,
      'reason': reason,
      'priorityOverride': priorityOverride,
    },
  );

  _ida.Future<_iftlqu7k.AssignmentSuggestion> suggest(int id) =>
      caller.callServerEndpoint<_iftlqu7k.AssignmentSuggestion>(
        'dustloop',
        'suggest',
        {'id': id},
      );

  /// Gets a road route from the signed-in crew member to its assigned site.
  /// The origin is used for this response only and is not stored.
  _ida.Future<String> roadRoute(
    int incidentId,
    double originLatitude,
    double originLongitude,
  ) => caller.callServerEndpoint<String>(
    'dustloop',
    'roadRoute',
    {
      'incidentId': incidentId,
      'originLatitude': originLatitude,
      'originLongitude': originLongitude,
    },
  );

  _ida.Future<List<_ikxw7n2e.Crew>> crews() =>
      caller.callServerEndpoint<List<_ikxw7n2e.Crew>>(
        'dustloop',
        'crews',
        {},
      );

  _ida.Future<List<_imkclfo6.Facility>> facilities() =>
      caller.callServerEndpoint<List<_imkclfo6.Facility>>(
        'dustloop',
        'facilities',
        {},
      );

  _ida.Future<_ikxw7n2e.Crew> saveCrew(
    int? id,
    String name,
    String area,
    String skills,
    String tools,
    double capacityKg,
    bool available,
  ) => caller.callServerEndpoint<_ikxw7n2e.Crew>(
    'dustloop',
    'saveCrew',
    {
      'id': id,
      'name': name,
      'area': area,
      'skills': skills,
      'tools': tools,
      'capacityKg': capacityKg,
      'available': available,
    },
  );

  _ida.Future<_imkclfo6.Facility> saveFacility(
    int? id,
    String name,
    String area,
    String acceptedStreams,
    bool available,
  ) => caller.callServerEndpoint<_imkclfo6.Facility>(
    'dustloop',
    'saveFacility',
    {
      'id': id,
      'name': name,
      'area': area,
      'acceptedStreams': acceptedStreams,
      'available': available,
    },
  );

  _ida.Future<_isn33rmc.Incident> assign(
    int id,
    int crewId,
    int facilityId,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'assign',
    {
      'id': id,
      'crewId': crewId,
      'facilityId': facilityId,
    },
  );

  _ida.Future<_isn33rmc.Incident> crewAction(
    int id,
    String action,
    String reason,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'crewAction',
    {
      'id': id,
      'action': action,
      'reason': reason,
    },
  );

  _ida.Future<_isn33rmc.Incident> collect(
    int id,
    String category,
    String items,
    double measuredKg,
    String dustControl,
    String? afterPhotoPath,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'collect',
    {
      'id': id,
      'category': category,
      'items': items,
      'measuredKg': measuredKg,
      'dustControl': dustControl,
      'afterPhotoPath': afterPhotoPath,
    },
  );

  _ida.Future<_isn33rmc.Incident> receive(
    int id,
    String category,
    double receivedKg,
    String reference,
    String? receiptPhotoPath,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'receive',
    {
      'id': id,
      'category': category,
      'receivedKg': receivedKg,
      'reference': reference,
      'receiptPhotoPath': receiptPhotoPath,
    },
  );

  _ida.Future<_isn33rmc.Incident> close(
    int id,
    String reason,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'close',
    {
      'id': id,
      'reason': reason,
    },
  );

  _ida.Future<_isn33rmc.Incident> reopen(
    int id,
    String reason,
  ) => caller.callServerEndpoint<_isn33rmc.Incident>(
    'dustloop',
    'reopen',
    {
      'id': id,
      'reason': reason,
    },
  );

  _ida.Future<List<_iqpp3n1l.CameraCandidate>> cameraCandidates() =>
      caller.callServerEndpoint<List<_iqpp3n1l.CameraCandidate>>(
        'dustloop',
        'cameraCandidates',
        {},
      );

  _ida.Future<_isn33rmc.Incident> validateCamera(int id) =>
      caller.callServerEndpoint<_isn33rmc.Incident>(
        'dustloop',
        'validateCamera',
        {'id': id},
      );

  _ida.Future<Map<String, double>> analytics() =>
      caller.callServerEndpoint<Map<String, double>>(
        'dustloop',
        'analytics',
        {},
      );

  _ida.Future<String> exportLedgerCsv() => caller.callServerEndpoint<String>(
    'dustloop',
    'exportLedgerCsv',
    {},
  );
}

/// This is an example endpoint that returns a greeting message through
/// its [hello] method.
/// {@category Endpoint}
class EndpointGreeting extends _isc.EndpointRef {
  EndpointGreeting(_isc.EndpointCaller caller) : super(caller);

  @override
  String get name => 'greeting';

  /// Returns a personalized greeting message: "Hello {name}".
  _ida.Future<_i0q37j2a.Greeting> hello(String name) =>
      caller.callServerEndpoint<_i0q37j2a.Greeting>(
        'greeting',
        'hello',
        {'name': name},
      );
}

class Modules {
  Modules(Client client) : _client = client;

  final Client _client;

  late final _iaic.Caller serverpod_auth_idp = _iaic.Caller(_client);

  late final _iacc.Caller serverpod_auth_core = _iacc.Caller(_client);
}

class Client extends _isc.ServerpodClientShared {
  Client(
    String host, {
    dynamic securityContext,
    Duration? streamingConnectionTimeout,
    Duration? connectionTimeout,
    Function(
      _isc.MethodCallContext,
      Object,
      StackTrace,
    )?
    onFailedCall,
    Function(_isc.MethodCallContext)? onSucceededCall,
    bool? disconnectStreamsOnLostInternetConnection,
    _i85jenna.Client? httpClientOverride,
  }) : super(
         host,
         _il2as5qe.Protocol(),
         securityContext: securityContext,
         streamingConnectionTimeout: streamingConnectionTimeout,
         connectionTimeout: connectionTimeout,
         onFailedCall: onFailedCall,
         onSucceededCall: onSucceededCall,
         disconnectStreamsOnLostInternetConnection:
             disconnectStreamsOnLostInternetConnection,
         httpClientOverride: httpClientOverride,
       );

  late final EndpointEmailIdp emailIdp = EndpointEmailIdp(this);

  late final EndpointJwtRefresh jwtRefresh = EndpointJwtRefresh(this);

  late final EndpointDustloop dustloop = EndpointDustloop(this);

  late final EndpointGreeting greeting = EndpointGreeting(this);

  late final Modules modules = Modules(this);

  @override
  Map<String, _isc.EndpointRef> get endpointRefLookup => {
    'emailIdp': emailIdp,
    'jwtRefresh': jwtRefresh,
    'dustloop': dustloop,
    'greeting': greeting,
  };

  @override
  Map<String, _isc.ModuleEndpointCaller> get moduleLookup => {
    'serverpod_auth_idp': modules.serverpod_auth_idp,
    'serverpod_auth_core': modules.serverpod_auth_core,
  };
}

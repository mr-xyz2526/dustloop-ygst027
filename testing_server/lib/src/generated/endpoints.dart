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
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
import '../auth/email_idp_endpoint.dart' as _iuc1hd5t;
import '../auth/jwt_refresh_endpoint.dart' as _inwq3ztq;
import '../dustloop/dustloop_endpoint.dart' as _iv40hoi4;
import '../greetings/greeting_endpoint.dart' as _il624ik7;

class Endpoints extends _is.EndpointDispatch {
  @override
  void initializeEndpoints(_is.Server server) {
    initializeOwnEndpoints(server);
    modules['serverpod_auth_idp'] = _iais.Endpoints()
      ..initializeOwnEndpoints(server);
    modules['serverpod_auth_core'] = _iacs.Endpoints()
      ..initializeOwnEndpoints(server);
  }

  @override
  void initializeOwnEndpoints(_is.Server server) {
    var endpoints = <String, _is.Endpoint>{
      'emailIdp': _iuc1hd5t.EmailIdpEndpoint()
        ..initialize(
          server,
          'emailIdp',
          null,
        ),
      'jwtRefresh': _inwq3ztq.JwtRefreshEndpoint()
        ..initialize(
          server,
          'jwtRefresh',
          null,
        ),
      'dustloop': _iv40hoi4.DustloopEndpoint()
        ..initialize(
          server,
          'dustloop',
          null,
        ),
      'greeting': _il624ik7.GreetingEndpoint()
        ..initialize(
          server,
          'greeting',
          null,
        ),
    };
    connectors['emailIdp'] = _is.EndpointConnector(
      name: 'emailIdp',
      endpoint: endpoints['emailIdp']!,
      methodConnectors: {
        'startOtpLogin': _is.MethodConnector(
          name: 'startOtpLogin',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startOtpLogin(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyOtpLoginCode': _is.MethodConnector(
          name: 'verifyOtpLoginCode',
          params: {
            'otpLoginRequestId': _is.ParameterDescription(
              name: 'otpLoginRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyOtpLoginCode(
                    session,
                    otpLoginRequestId: params['otpLoginRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishOtpLogin': _is.MethodConnector(
          name: 'finishOtpLogin',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpLogin(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                  ),
        ),
        'finishOtpRegistration': _is.MethodConnector(
          name: 'finishOtpRegistration',
          params: {
            'otpLoginToken': _is.ParameterDescription(
              name: 'otpLoginToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishOtpRegistration(
                    session,
                    otpLoginToken: params['otpLoginToken'],
                    password: params['password'],
                  ),
        ),
        'login': _is.MethodConnector(
          name: 'login',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint).login(
                    session,
                    email: params['email'],
                    password: params['password'],
                  ),
        ),
        'startRegistration': _is.MethodConnector(
          name: 'startRegistration',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startRegistration(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyRegistrationCode': _is.MethodConnector(
          name: 'verifyRegistrationCode',
          params: {
            'accountRequestId': _is.ParameterDescription(
              name: 'accountRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyRegistrationCode(
                    session,
                    accountRequestId: params['accountRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishRegistration': _is.MethodConnector(
          name: 'finishRegistration',
          params: {
            'registrationToken': _is.ParameterDescription(
              name: 'registrationToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'password': _is.ParameterDescription(
              name: 'password',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishRegistration(
                    session,
                    registrationToken: params['registrationToken'],
                    password: params['password'],
                  ),
        ),
        'startPasswordReset': _is.MethodConnector(
          name: 'startPasswordReset',
          params: {
            'email': _is.ParameterDescription(
              name: 'email',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .startPasswordReset(
                    session,
                    email: params['email'],
                  ),
        ),
        'verifyPasswordResetCode': _is.MethodConnector(
          name: 'verifyPasswordResetCode',
          params: {
            'passwordResetRequestId': _is.ParameterDescription(
              name: 'passwordResetRequestId',
              type: _is.getType<_is.UuidValue>(),
              nullable: false,
            ),
            'verificationCode': _is.ParameterDescription(
              name: 'verificationCode',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .verifyPasswordResetCode(
                    session,
                    passwordResetRequestId: params['passwordResetRequestId'],
                    verificationCode: params['verificationCode'],
                  ),
        ),
        'finishPasswordReset': _is.MethodConnector(
          name: 'finishPasswordReset',
          params: {
            'finishPasswordResetToken': _is.ParameterDescription(
              name: 'finishPasswordResetToken',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'newPassword': _is.ParameterDescription(
              name: 'newPassword',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .finishPasswordReset(
                    session,
                    finishPasswordResetToken:
                        params['finishPasswordResetToken'],
                    newPassword: params['newPassword'],
                  ),
        ),
        'hasAccount': _is.MethodConnector(
          name: 'hasAccount',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['emailIdp'] as _iuc1hd5t.EmailIdpEndpoint)
                  .hasAccount(session),
        ),
      },
    );
    connectors['jwtRefresh'] = _is.EndpointConnector(
      name: 'jwtRefresh',
      endpoint: endpoints['jwtRefresh']!,
      methodConnectors: {
        'refreshAccessToken': _is.MethodConnector(
          name: 'refreshAccessToken',
          params: {
            'refreshToken': _is.ParameterDescription(
              name: 'refreshToken',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['jwtRefresh'] as _inwq3ztq.JwtRefreshEndpoint)
                      .refreshAccessToken(
                        session,
                        refreshToken: params['refreshToken'],
                      ),
        ),
      },
    );
    connectors['dustloop'] = _is.EndpointConnector(
      name: 'dustloop',
      endpoint: endpoints['dustloop']!,
      methodConnectors: {
        'profile': _is.MethodConnector(
          name: 'profile',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .profile(session),
        ),
        'claimDemoRole': _is.MethodConnector(
          name: 'claimDemoRole',
          params: {
            'role': _is.ParameterDescription(
              name: 'role',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'code': _is.ParameterDescription(
              name: 'code',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .claimDemoRole(
                    session,
                    params['role'],
                    params['code'],
                  ),
        ),
        'seedDemo': _is.MethodConnector(
          name: 'seedDemo',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .seedDemo(session),
        ),
        'submit': _is.MethodConnector(
          name: 'submit',
          params: {
            'description': _is.ParameterDescription(
              name: 'description',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'area': _is.ParameterDescription(
              name: 'area',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'latitude': _is.ParameterDescription(
              name: 'latitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'longitude': _is.ParameterDescription(
              name: 'longitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'flags': _is.ParameterDescription(
              name: 'flags',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'photoPath': _is.ParameterDescription(
              name: 'photoPath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).submit(
                    session,
                    params['description'],
                    params['area'],
                    params['latitude'],
                    params['longitude'],
                    params['flags'],
                    params['photoPath'],
                  ),
        ),
        'incidents': _is.MethodConnector(
          name: 'incidents',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .incidents(session),
        ),
        'incident': _is.MethodConnector(
          name: 'incident',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .incident(
                    session,
                    params['id'],
                  ),
        ),
        'events': _is.MethodConnector(
          name: 'events',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).events(
                    session,
                    params['id'],
                  ),
        ),
        'notifications': _is.MethodConnector(
          name: 'notifications',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .notifications(session),
        ),
        'markNotificationRead': _is.MethodConnector(
          name: 'markNotificationRead',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .markNotificationRead(
                    session,
                    params['id'],
                  ),
        ),
        'lots': _is.MethodConnector(
          name: 'lots',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).lots(
                    session,
                    params['id'],
                  ),
        ),
        'handoff': _is.MethodConnector(
          name: 'handoff',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).handoff(
                    session,
                    params['id'],
                  ),
        ),
        'photoUrl': _is.MethodConnector(
          name: 'photoUrl',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .photoUrl(
                    session,
                    params['id'],
                    params['kind'],
                  ),
        ),
        'uploadDescription': _is.MethodConnector(
          name: 'uploadDescription',
          params: {
            'kind': _is.ParameterDescription(
              name: 'kind',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'incidentId': _is.ParameterDescription(
              name: 'incidentId',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .uploadDescription(
                    session,
                    params['kind'],
                    params['incidentId'],
                  ),
        ),
        'verifyUpload': _is.MethodConnector(
          name: 'verifyUpload',
          params: {
            'path': _is.ParameterDescription(
              name: 'path',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .verifyUpload(
                    session,
                    params['path'],
                  ),
        ),
        'addInformation': _is.MethodConnector(
          name: 'addInformation',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'information': _is.ParameterDescription(
              name: 'information',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .addInformation(
                    session,
                    params['id'],
                    params['information'],
                  ),
        ),
        'review': _is.MethodConnector(
          name: 'review',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'decision': _is.ParameterDescription(
              name: 'decision',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'priorityOverride': _is.ParameterDescription(
              name: 'priorityOverride',
              type: _is.getType<int?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).review(
                    session,
                    params['id'],
                    params['decision'],
                    params['category'],
                    params['reason'],
                    params['priorityOverride'],
                  ),
        ),
        'suggest': _is.MethodConnector(
          name: 'suggest',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).suggest(
                    session,
                    params['id'],
                  ),
        ),
        'roadRoute': _is.MethodConnector(
          name: 'roadRoute',
          params: {
            'incidentId': _is.ParameterDescription(
              name: 'incidentId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'originLatitude': _is.ParameterDescription(
              name: 'originLatitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'originLongitude': _is.ParameterDescription(
              name: 'originLongitude',
              type: _is.getType<double>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .roadRoute(
                    session,
                    params['incidentId'],
                    params['originLatitude'],
                    params['originLongitude'],
                  ),
        ),
        'crews': _is.MethodConnector(
          name: 'crews',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .crews(session),
        ),
        'facilities': _is.MethodConnector(
          name: 'facilities',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .facilities(session),
        ),
        'saveCrew': _is.MethodConnector(
          name: 'saveCrew',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'area': _is.ParameterDescription(
              name: 'area',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'skills': _is.ParameterDescription(
              name: 'skills',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'tools': _is.ParameterDescription(
              name: 'tools',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'capacityKg': _is.ParameterDescription(
              name: 'capacityKg',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'available': _is.ParameterDescription(
              name: 'available',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .saveCrew(
                    session,
                    params['id'],
                    params['name'],
                    params['area'],
                    params['skills'],
                    params['tools'],
                    params['capacityKg'],
                    params['available'],
                  ),
        ),
        'saveFacility': _is.MethodConnector(
          name: 'saveFacility',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int?>(),
              nullable: true,
            ),
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'area': _is.ParameterDescription(
              name: 'area',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'acceptedStreams': _is.ParameterDescription(
              name: 'acceptedStreams',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'available': _is.ParameterDescription(
              name: 'available',
              type: _is.getType<bool>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .saveFacility(
                    session,
                    params['id'],
                    params['name'],
                    params['area'],
                    params['acceptedStreams'],
                    params['available'],
                  ),
        ),
        'assign': _is.MethodConnector(
          name: 'assign',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'crewId': _is.ParameterDescription(
              name: 'crewId',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'facilityId': _is.ParameterDescription(
              name: 'facilityId',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).assign(
                    session,
                    params['id'],
                    params['crewId'],
                    params['facilityId'],
                  ),
        ),
        'crewAction': _is.MethodConnector(
          name: 'crewAction',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'action': _is.ParameterDescription(
              name: 'action',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .crewAction(
                    session,
                    params['id'],
                    params['action'],
                    params['reason'],
                  ),
        ),
        'collect': _is.MethodConnector(
          name: 'collect',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'items': _is.ParameterDescription(
              name: 'items',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'measuredKg': _is.ParameterDescription(
              name: 'measuredKg',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'dustControl': _is.ParameterDescription(
              name: 'dustControl',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'afterPhotoPath': _is.ParameterDescription(
              name: 'afterPhotoPath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).collect(
                    session,
                    params['id'],
                    params['category'],
                    params['items'],
                    params['measuredKg'],
                    params['dustControl'],
                    params['afterPhotoPath'],
                  ),
        ),
        'receive': _is.MethodConnector(
          name: 'receive',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'category': _is.ParameterDescription(
              name: 'category',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'receivedKg': _is.ParameterDescription(
              name: 'receivedKg',
              type: _is.getType<double>(),
              nullable: false,
            ),
            'reference': _is.ParameterDescription(
              name: 'reference',
              type: _is.getType<String>(),
              nullable: false,
            ),
            'receiptPhotoPath': _is.ParameterDescription(
              name: 'receiptPhotoPath',
              type: _is.getType<String?>(),
              nullable: true,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).receive(
                    session,
                    params['id'],
                    params['category'],
                    params['receivedKg'],
                    params['reference'],
                    params['receiptPhotoPath'],
                  ),
        ),
        'close': _is.MethodConnector(
          name: 'close',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).close(
                    session,
                    params['id'],
                    params['reason'],
                  ),
        ),
        'reopen': _is.MethodConnector(
          name: 'reopen',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
            'reason': _is.ParameterDescription(
              name: 'reason',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint).reopen(
                    session,
                    params['id'],
                    params['reason'],
                  ),
        ),
        'cameraCandidates': _is.MethodConnector(
          name: 'cameraCandidates',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .cameraCandidates(session),
        ),
        'validateCamera': _is.MethodConnector(
          name: 'validateCamera',
          params: {
            'id': _is.ParameterDescription(
              name: 'id',
              type: _is.getType<int>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .validateCamera(
                    session,
                    params['id'],
                  ),
        ),
        'analytics': _is.MethodConnector(
          name: 'analytics',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .analytics(session),
        ),
        'exportLedgerCsv': _is.MethodConnector(
          name: 'exportLedgerCsv',
          params: {},
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async => (endpoints['dustloop'] as _iv40hoi4.DustloopEndpoint)
                  .exportLedgerCsv(session),
        ),
      },
    );
    connectors['greeting'] = _is.EndpointConnector(
      name: 'greeting',
      endpoint: endpoints['greeting']!,
      methodConnectors: {
        'hello': _is.MethodConnector(
          name: 'hello',
          params: {
            'name': _is.ParameterDescription(
              name: 'name',
              type: _is.getType<String>(),
              nullable: false,
            ),
          },
          call:
              (
                _is.Session session,
                Map<String, dynamic> params,
              ) async =>
                  (endpoints['greeting'] as _il624ik7.GreetingEndpoint).hello(
                    session,
                    params['name'],
                  ),
        ),
      },
    );
  }
}

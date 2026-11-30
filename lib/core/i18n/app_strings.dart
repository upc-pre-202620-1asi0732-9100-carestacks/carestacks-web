import '../widgets/care_bottom_nav_bar.dart';
import 'app_language.dart';

/// Textos traducibles de alto impacto (ES/EN).
///
/// Enfoque deliberadamente simple: dos instancias const, sin intl ni
/// generación de código. El español es la fuente de verdad y debe quedar
/// idéntico al original. El resto de la app permanece en español.
class AppStrings {
  const AppStrings({
    required this.languageSelectorLabel,
    required this.spanish,
    required this.english,
    // Login / registro
    required this.loginTitle,
    required this.registerTitle,
    required this.loginSubtitle,
    required this.registerSubtitle,
    required this.fullNameLabel,
    required this.fullNameHint,
    required this.emailLabel,
    required this.emailHint,
    required this.passwordLabel,
    required this.validationEmptyCredentials,
    required this.validationEmptyName,
    required this.validationShortPassword,
    required this.genericLoginError,
    required this.creatingAccount,
    required this.signingIn,
    required this.createAccountButton,
    required this.signInButton,
    required this.toggleToLogin,
    required this.toggleToRegister,
    required this.brandHeadline,
    required this.brandPointAgenda,
    required this.brandPointDocuments,
    required this.brandPointDiary,
    required this.brandFooter,
    required this.brandSubtitle,
    // Navegación / chrome
    required this.navHome,
    required this.navAgenda,
    required this.navDocuments,
    required this.navDiary,
    required this.navProfile,
    required this.caregiverRole,
    required this.logout,
    required this.notifications,
    required this.menu,
    // Home
    required this.homeEmptyTitle,
    required this.homeEmptyNoInvitations,
    required this.homeEmptyWithInvitations,
    required this.confirm,
    required this.viewInAgenda,
    // Agenda
    required this.noActivePatient,
    required this.newEvent,
    required this.addEvent,
    required this.agendaRailLocked,
    required this.agendaNotShared,
    required this.noEventsThisDay,
    required this.agendaNotSharedTitle,
    required this.agendaLockedNoPatientManage,
    required this.agendaLockedShared,
    required this.agendaLockedNoPatientReview,
    required this.noScheduledEventsThisDay,
    // Documentos
    required this.uploadDocument,
    required this.documentsNotSharedTitle,
    required this.documentsLockedNoPatient,
    required this.documentsLockedShared,
    required this.documentsEmptyNone,
    required this.documentsNoMatch,
    required this.documentsRailNone,
    required this.documentsRailPick,
    // Diario
    required this.newNote,
    required this.diaryNotSharedTitle,
    required this.diaryLockedNoPatient,
    required this.diaryLockedShared,
    required this.diaryEmptyTitle,
    // Notificaciones
    required this.notificationsEmpty,
    // Perfil
    required this.profileEmptyTitle,
    required this.profileEmptyMessage,
    // Estado de error
    required this.errorTitle,
    required this.errorDefaultMessage,
    required this.retry,
    required this.greetingPrefix,
    required this.diaryEmptyMessagePrefix,
    required this.diaryEmptyMessageSuffix,
  });

  final String languageSelectorLabel;
  final String spanish;
  final String english;

  final String loginTitle;
  final String registerTitle;
  final String loginSubtitle;
  final String registerSubtitle;
  final String fullNameLabel;
  final String fullNameHint;
  final String emailLabel;
  final String emailHint;
  final String passwordLabel;
  final String validationEmptyCredentials;
  final String validationEmptyName;
  final String validationShortPassword;
  final String genericLoginError;
  final String creatingAccount;
  final String signingIn;
  final String createAccountButton;
  final String signInButton;
  final String toggleToLogin;
  final String toggleToRegister;
  final String brandHeadline;
  final String brandPointAgenda;
  final String brandPointDocuments;
  final String brandPointDiary;
  final String brandFooter;
  final String brandSubtitle;

  final String navHome;
  final String navAgenda;
  final String navDocuments;
  final String navDiary;
  final String navProfile;
  final String caregiverRole;
  final String logout;
  final String notifications;
  final String menu;

  final String homeEmptyTitle;
  final String homeEmptyNoInvitations;
  final String homeEmptyWithInvitations;
  final String confirm;
  final String viewInAgenda;

  final String noActivePatient;
  final String newEvent;
  final String addEvent;
  final String agendaRailLocked;
  final String agendaNotShared;
  final String noEventsThisDay;
  final String agendaNotSharedTitle;
  final String agendaLockedNoPatientManage;
  final String agendaLockedShared;
  final String agendaLockedNoPatientReview;
  final String noScheduledEventsThisDay;

  final String uploadDocument;
  final String documentsNotSharedTitle;
  final String documentsLockedNoPatient;
  final String documentsLockedShared;
  final String documentsEmptyNone;
  final String documentsNoMatch;
  final String documentsRailNone;
  final String documentsRailPick;

  final String newNote;
  final String diaryNotSharedTitle;
  final String diaryLockedNoPatient;
  final String diaryLockedShared;
  final String diaryEmptyTitle;

  final String notificationsEmpty;

  final String profileEmptyTitle;
  final String profileEmptyMessage;

  final String errorTitle;
  final String errorDefaultMessage;
  final String retry;

  final String greetingPrefix;
  final String diaryEmptyMessagePrefix;
  final String diaryEmptyMessageSuffix;

  /// Saludo del home, p. ej. "Hola, Percy".
  String greeting(String firstName) => '$greetingPrefix$firstName';

  /// Mensaje del diario vacío, construido alrededor del nombre del paciente.
  String diaryEmptyMessage(String firstName) =>
      '$diaryEmptyMessagePrefix$firstName$diaryEmptyMessageSuffix';

  /// Etiqueta localizada de un destino de navegación.
  String nav(CareNavDestination destination) => switch (destination) {
    CareNavDestination.home => navHome,
    CareNavDestination.agenda => navAgenda,
    CareNavDestination.documents => navDocuments,
    CareNavDestination.diary => navDiary,
    CareNavDestination.profile => navProfile,
  };

  /// Textos del idioma actualmente seleccionado.
  static AppStrings get current => AppLanguage.instance.isEnglish ? _en : _es;

  static const AppStrings _es = AppStrings(
    languageSelectorLabel: 'Seleccionar idioma',
    spanish: 'Español',
    english: 'Inglés',
    loginTitle: 'Iniciar sesión',
    registerTitle: 'Crear cuenta',
    loginSubtitle:
        'Entra con tu cuenta de cuidador para ver la agenda, los documentos y el diario del paciente CI/CD',
    registerSubtitle:
        'Registra tu cuenta de cuidador para recibir invitaciones de pacientes.',
    fullNameLabel: 'Nombres y apellidos',
    fullNameHint: 'Ej. Patricia López',
    emailLabel: 'Correo electrónico',
    emailHint: 'nombre@ejemplo.com',
    passwordLabel: 'Contraseña',
    validationEmptyCredentials: 'Ingresá tu correo y contraseña.',
    validationEmptyName: 'Ingresá tu nombre completo.',
    validationShortPassword: 'La contraseña debe tener al menos 8 caracteres.',
    genericLoginError: 'No se pudo iniciar sesión. Intentá nuevamente.',
    creatingAccount: 'Creando cuenta…',
    signingIn: 'Ingresando…',
    createAccountButton: 'Crear cuenta',
    signInButton: 'Ingresar',
    toggleToLogin: '¿Ya tienes una cuenta? Inicia sesión',
    toggleToRegister: '¿No tienes cuenta? Crear cuenta',
    brandHeadline: 'Todo el cuidado de tu paciente, en una sola vista.',
    brandPointAgenda: 'Agenda de salud con la semana completa a la vista',
    brandPointDocuments: 'Documentos médicos ordenados y buscables',
    brandPointDiary: 'Diario de seguimiento compartido con la familia',
    brandFooter: 'Acceso sujeto a los permisos que cada paciente comparte.',
    brandSubtitle: 'Portal de cuidado',
    navHome: 'Inicio',
    navAgenda: 'Agenda',
    navDocuments: 'Documentos',
    navDiary: 'Diario',
    navProfile: 'Perfil',
    caregiverRole: 'Cuidador',
    logout: 'Cerrar sesión',
    notifications: 'Notificaciones',
    menu: 'Menú',
    homeEmptyTitle: 'Aún no tienes pacientes activos',
    homeEmptyNoInvitations:
        'Cuando un paciente te invite a su cuidado, la invitación aparecerá aquí para aceptarla o rechazarla.',
    homeEmptyWithInvitations:
        'Acepta una de las invitaciones pendientes para empezar a ver su agenda, documentos y diario.',
    confirm: 'Confirmar',
    viewInAgenda: 'Ver en agenda',
    noActivePatient: 'Sin paciente activo',
    newEvent: 'Nuevo evento',
    addEvent: 'Agregar evento',
    agendaRailLocked: 'Acepta una invitación para ver la agenda.',
    agendaNotShared: 'Este paciente no compartió su agenda.',
    noEventsThisDay: 'Sin eventos para este día.',
    agendaNotSharedTitle: 'Agenda no compartida',
    agendaLockedNoPatientManage:
        'Acepta una invitación para gestionar la agenda de salud.',
    agendaLockedShared: 'Este paciente no habilitó el acceso a su agenda.',
    agendaLockedNoPatientReview:
        'Acepta una invitación para revisar la agenda.',
    noScheduledEventsThisDay: 'No hay eventos programados para este día.',
    uploadDocument: 'Subir documento',
    documentsNotSharedTitle: 'Documentos no compartidos',
    documentsLockedNoPatient:
        'Acepta una invitación para ver el historial médico compartido.',
    documentsLockedShared:
        'Este paciente no habilitó el acceso a sus documentos.',
    documentsEmptyNone:
        'Todavía no hay documentos sincronizados para este paciente.',
    documentsNoMatch: 'Ningún documento coincide con la búsqueda.',
    documentsRailNone: 'No hay documentos para revisar.',
    documentsRailPick: 'Elige un documento de la lista para ver su detalle.',
    newNote: 'Nueva nota',
    diaryNotSharedTitle: 'Diario no compartido',
    diaryLockedNoPatient:
        'Acepta una invitación para leer y escribir el diario de seguimiento.',
    diaryLockedShared: 'Este paciente no habilitó el acceso a su diario.',
    diaryEmptyTitle: 'El diario está vacío',
    notificationsEmpty: 'No hay notificaciones sincronizadas todavía.',
    profileEmptyTitle: 'Sin pacientes vinculados',
    profileEmptyMessage:
        'Cuando aceptes una invitación, el paciente aparecerá aquí con los permisos que haya compartido.',
    errorTitle: 'No pudimos cargar tus datos',
    errorDefaultMessage: 'Revisa tu conexión o vuelve a iniciar sesión.',
    retry: 'Reintentar',
    greetingPrefix: 'Hola, ',
    diaryEmptyMessagePrefix: 'Registra cómo pasó el día ',
    diaryEmptyMessageSuffix:
        ': ánimo, sueño, apetito o cualquier señal a seguir.',
  );

  static const AppStrings _en = AppStrings(
    languageSelectorLabel: 'Select language',
    spanish: 'Spanish',
    english: 'English',
    loginTitle: 'Sign in',
    registerTitle: 'Create account',
    loginSubtitle:
        "Sign in with your caregiver account to see the patient's agenda, documents and diary.",
    registerSubtitle:
        'Register your caregiver account to receive patient invitations.',
    fullNameLabel: 'Full name',
    fullNameHint: 'E.g. Patricia López',
    emailLabel: 'Email',
    emailHint: 'name@example.com',
    passwordLabel: 'Password',
    validationEmptyCredentials: 'Enter your email and password.',
    validationEmptyName: 'Enter your full name.',
    validationShortPassword: 'Password must be at least 8 characters.',
    genericLoginError: 'Could not sign in. Please try again.',
    creatingAccount: 'Creating account…',
    signingIn: 'Signing in…',
    createAccountButton: 'Create account',
    signInButton: 'Sign in',
    toggleToLogin: 'Already have an account? Sign in',
    toggleToRegister: "Don't have an account? Create account",
    brandHeadline: "All your patient's care, in a single view.",
    brandPointAgenda: 'Health agenda with the full week in view',
    brandPointDocuments: 'Medical documents organized and searchable',
    brandPointDiary: 'Follow-up diary shared with the family',
    brandFooter: 'Access subject to the permissions each patient shares.',
    brandSubtitle: 'Care portal',
    navHome: 'Home',
    navAgenda: 'Agenda',
    navDocuments: 'Documents',
    navDiary: 'Diary',
    navProfile: 'Profile',
    caregiverRole: 'Caregiver',
    logout: 'Sign out',
    notifications: 'Notifications',
    menu: 'Menu',
    homeEmptyTitle: "You don't have active patients yet",
    homeEmptyNoInvitations:
        'When a patient invites you to their care, the invitation will appear here to accept or decline it.',
    homeEmptyWithInvitations:
        'Accept one of the pending invitations to start seeing their agenda, documents and diary.',
    confirm: 'Confirm',
    viewInAgenda: 'View in agenda',
    noActivePatient: 'No active patient',
    newEvent: 'New event',
    addEvent: 'Add event',
    agendaRailLocked: 'Accept an invitation to see the agenda.',
    agendaNotShared: "This patient didn't share their agenda.",
    noEventsThisDay: 'No events for this day.',
    agendaNotSharedTitle: 'Agenda not shared',
    agendaLockedNoPatientManage:
        'Accept an invitation to manage the health agenda.',
    agendaLockedShared: "This patient didn't enable access to their agenda.",
    agendaLockedNoPatientReview:
        'Accept an invitation to review the agenda.',
    noScheduledEventsThisDay: 'No scheduled events for this day.',
    uploadDocument: 'Upload document',
    documentsNotSharedTitle: 'Documents not shared',
    documentsLockedNoPatient:
        'Accept an invitation to see the shared medical history.',
    documentsLockedShared:
        "This patient didn't enable access to their documents.",
    documentsEmptyNone: 'There are no synced documents for this patient yet.',
    documentsNoMatch: 'No document matches the search.',
    documentsRailNone: 'There are no documents to review.',
    documentsRailPick: 'Choose a document from the list to see its details.',
    newNote: 'New note',
    diaryNotSharedTitle: 'Diary not shared',
    diaryLockedNoPatient:
        'Accept an invitation to read and write the follow-up diary.',
    diaryLockedShared: "This patient didn't enable access to their diary.",
    diaryEmptyTitle: 'The diary is empty',
    notificationsEmpty: 'There are no synced notifications yet.',
    profileEmptyTitle: 'No linked patients',
    profileEmptyMessage:
        'When you accept an invitation, the patient will appear here with the permissions they shared.',
    errorTitle: "We couldn't load your data",
    errorDefaultMessage: 'Check your connection or sign in again.',
    retry: 'Retry',
    greetingPrefix: 'Hi, ',
    diaryEmptyMessagePrefix: "Record how ",
    diaryEmptyMessageSuffix:
        "'s day went: mood, sleep, appetite or any sign to follow.",
  );
}

# Connect App - Engram Export

Este archivo contiene toda la información guardada en Engram para el proyecto Connect.

---

## 1. PROPOSAL (#12)

# Proposal: Connect - Global Connection Ecosystem App

## Intent

Crear una app móvil social llamada "Connect" que revoluciona cómo las personas se conectan globalmente a través de identidad, cultura e intención. El problema que resolvemos: las apps de citas actuales son superficiales (swiping), rápidas y sin profundidad. Connect usa matching curado, no algoritmos de swiping.

## Scope

### In Scope
- Authentication: Login, Registro, Waitlist, Precalificación
- Test MBTI psicológico (evaluación de personalidad)
- Voice note verification con IA (clasifica tono/emoción)
- Welcome Screen: "We're not dating app. We're World's connection movement."
- Sistema VIP por invitación
- Sección Principal (NO SWIPING): Intros (hand-picked), Culture Rooms, Story Cards, First Message Prompts, Vibe Capsules (30s voice), Match Moments (3/día)
- Comunidades: Global map live, Culture of the Week, Language exchange events, Travel buddy finder, Badges (Explorer, Linguist, Romantic Soul, etc.)
- Página de precios
- Brand Identity: Paleta de 5 colores, Tipografía (Astronpoliz + Nunito Sans)

### Out of Scope
- Backend detallado (se define en Design)
- Implementación de pagos reales (Phase 2)
- Video calling (Phase 3)
- Marketplace de idiomas (Phase 3)

## Approach

Arquitectura Flutter (single codebase) + Backend escalable para muchas conexiones concurrentes.Diseño mobile-first con los 5 colores del brand (#1607FA, #FA6255, #F3F1E4, #101030, #44DCE7) y tipografía definida.

## Affected Areas

| Area | Impact | Description |
|------|--------|-------------|
| lib/auth | New | Login, registro, waitlist |
| lib/mbti | New | Test psicológico |
| lib/voice | New | Voice note + AI verification |
| lib/matching | New | Curated matches, no swiping |
| lib/communities | New | Culture rooms, travel finder |
| lib/design | New | Brand system (colors, typography) |

## Risks

| Risk | Likelihood | Mitigation |
|------|------------|------------|
| Backend escalable para miles de usuarios concurrentes | High | Arquitectura de microservicios, Firebase/Supabase desde el inicio |
| AI voice classification准确性 | Medium | Usar servicio establecido (Google Cloud Speech, AssemblyAI) |
| UX diferente puede confuse usuarios acostumbrados a swiping | High | Educación en onboarding claro |

## Rollback Plan

Si el matching curado no funciona, agregar sistema híbrido (curated + algorithmic ranking). Si Flutter no performa, evaluar migración a Native.

## Dependencies

- Flutter SDK 3.x
- Backend escalable (Firebase/Supabase/Custom)
- AI Voice Classification API

## Success Criteria

- [ ] Usuario puede completar registration + waitlist
- [ ] Usuario puede completar test MBTI
- [ ] Usuario puede grabar y subir voice note
- [ ] Usuario recibe 3 match moments diarios (no swiping)
- [ ] Usuario puede acceder a Culture Rooms
- [ ] UI cumple brand identity (colores, tipografía)

---

## 2. SPEC (#14)

# Connect App - Delta Specifications

## ADDED Requirements

### Domain: Authentication

#### Requirement: User Registration Flow

El sistema DEBE permitir registro de nuevos usuarios con email, contraseña, y básicos de perfil. El usuario DEBE poder unirse a waitlist si el acceso no está abierto.

##### Scenario: Registration exitoso

- GIVEN usuario en pantalla de registro con email válido y contraseña segura
- WHEN usuario completa el formulario y toca "Registrarse"
- THEN sistema cria cuenta y redirige a MBTI test
- AND usuario ve pantalla de test psicológico

##### Scenario: Email ya registrado

- GIVEN usuario ingresa email que ya existe en sistema
- WHEN toca "Registrarse"
- THEN sistema muestra error "Este email ya está registrado"
- AND usuario permanece en formulario

##### Scenario: Unirse a waitlist

- GIVEN registration closed (beta/launch)
- WHEN usuario toca "Unirse a Waitlist"
- THEN sistema guarda email en lista de espera
- AND usuario ve confirmación "Te avisaremos cuando estés dentro"

#### Requirement: User Login

El sistema DEBE autenticar usuarios con email y contraseña. El sistema DEBE mantener sesión activa.

##### Scenario: Login exitoso

- GIVEN usuario con cuenta registrada
- WHEN ingresa credenciales correctas y toca "Entrar"
- THEN sistema autenticado y redirige a home
- AND sesión permanece activa

##### Scenario: Credenciales incorrectas

- GIVEN usuario ingresa credenciales erróneas
- WHEN toca "Entrar"
- THEN sistema muestra "Email o contraseña incorrectos"
- AND usuario permanece en login

### Domain: MBTI Psychological Test

#### Requirement: MBTI Test Completion

El sistema DEBE presentar test de personalidad MBTI (16 tipos). El sistema DEBE calcular tipo de personalidad basándose en respuestas.

##### Scenario: Completar MBTI test

- GIVEN usuario registrado sin test completado
- WHEN usuario responde las 70 preguntas del test
- THEN sistema calcula tipo MBTI (ej: INFP, ENTJ, etc.)
- AND guarda resultado en perfil del usuario
- AND redirige a Voice Verification

##### Scenario: Test abandonado

- GIVEN usuario en medio del test
- WHEN usuario cierra la app sin completar
- WHEN usuario vuelve a la app
- THEN sistema debe permitir continuar desde donde quedó

### Domain: Voice Verification

#### Requirement: Voice Note Submission

El sistema DEBE permitir grabar y subir voice note de 30 segundos. El sistema DEBE enviar a IA para clasificación de tono/emoción.

##### Scenario: Grabar y subir voice note

- GIVEN usuario en pantalla de Voice Verification
- WHEN graba voice note de hasta 30 segundos y toca "Enviar"
- THEN sistema sube archivo
- AND envía a AI para análisis
- AND muestra resultado (tono/emoción detectada)
- AND usuario continúa a Welcome Screen

##### Scenario: Voice note muy corto (<5 segundos)

- GIVEN usuario graba menos de 5 segundos
- WHEN toca "Enviar"
- THEN sistema muestra "Voice note muy corto. Grabá al menos 5 segundos."

### Domain: Matching (NO SWIPING)

#### Requirement: Match Moments

El sistema DEBE mostrar 3 introducciones diarias curadas (no swiping). El sistema DEBE seleccionar based en MBTI + intereses + valores.

##### Scenario: Recibir Match Moments

- GIVEN usuario completó MBTI + Voice Verification
- WHEN accede a sección principal
- THEN sistema muestra 3Match Moments diarios
- AND cada momento muestra: nombre, foto, Story Card, Vibe (voice de 30s)
- AND opciones: "Conectar" o "Guardar para después"

### Domain: Culture Rooms

#### Requirement: Culture Room Participation

El sistema DEBE ofrecer espacios temáticos globales. El usuario DEBE poder entrar y participar en rooms.

##### Scenario: Unirse a Culture Room

- GIVEN usuario en sección Comunidades
- WHEN toca un Culture Room (ej: "Cultura Japonesa", "Viajes")
- THEN sistema permite entrada
- AND usuario ve conversaciones activas
- AND puede participar

### Domain: Design System

#### Requirement: Brand Colors

El sistema DEBE usar los 5 colores oficiales del brand.

- Primary button → Connect Blue (#1607FA)
- Background app → Soft Ivory (#F3F1E4)
- Dark mode → Deep Space (#101030)

#### Requirement: Typography

- Headers → Astronpoliz
- Body → Nunito Sans

### Domain: VIP System

#### Requirement: VIP by Invitation

El sistema DEBE ofrecer acceso VIP por invitación.

### Domain: Pricing Page

#### Requirement: Pricing Display

El sistema DEBE mostrar planes de suscripción.

---

## 3. DESIGN (#15)

# Design: Connect App - Technical Design

## Technical Approach

Flutter (single codebase) + Supabase (BaaS with PostgreSQL, Auth, Real-time, Edge Functions). Mobile-first design following brand identity from appstyle.md.

## Architecture Decisions

### Decision: State Management
- **Choice**: flutter_bloc (BLoC pattern)
- **Rationale**: testable, scalable for complex state, clear separation UI/Business Logic

### Decision: Architecture Pattern
- **Choice**: Clean Architecture (Presentation → Domain → Data)
- **Rationale**: Clear separation for testability

### Decision: Backend Real-time
- **Choice**: Supabase Realtime (WebSockets built-in)
- **Rationale**: Supports millions of concurrent connections

### Decision: Voice AI Classification
- **Choice**: Supabase Edge Function + HuggingFace
- **Rationale**: Audio classification para tono/emoción

### Decision: Matching Algorithm
- **Choice**: Curated + Scoring (NO swiping)
- **Rationale**: App philosophy = curated introductions

### Decision: Image/Video Storage
- **Choice**: Supabase Storage
- **Rationale**: Integrated with Auth, CDN global

## File Changes (Flutter)

| File | Action | Description |
|------|--------|-------------|
| `lib/main.dart` | Create | App entry, Supabase init |
| `lib/core/theme/colors.dart` | Create | Brand colors |
| `lib/core/theme/typography.dart` | Create | Astronpoliz + Nunito Sans |
| `lib/core/theme/theme.dart` | Create | ThemeData |
| `lib/core/supabase/client.dart` | Create | Supabase client |
| `lib/core/di/injection.dart` | Create | GetIt |
| `lib/features/auth/` | Create | Auth module |

## Supabase Schema

| Table | Description |
|------|-------------|
| `profiles` | Extended user profile |
| `mbti_answers` | User answers to 70 MBTI questions |
| `mbti_results` | Calculated MBTI type |
| `voice_verifications` | Voice note metadata + AI result |
| `connections` | User-to-user connections |
| `match_moments` | Daily curated matches |
| `culture_rooms` | Room definitions |
| `story_cards` | User cultural stories |
| `vibe_capsules` | 30s voice notes |
| `badges` | User badges |
| `invitations` | VIP codes |

---

## 4. PENDING TASKS (#21)

# Connect - Tareas Pendientes

## Completed
- Phase 1: Foundation (Flutter project, theme, supabase, DI)
- Phase 2: Auth Module (Login, Register, Waitlist)

## Pending

### Phase 3: MBTI Module
- [ ] Entidades MBTI (questions, results)
- [ ] Repository MBTI
- [ ] UseCases (get_questions, submit_answers)
- [ ] API datasource
- [ ] MBTI Cubit
- [ ] Pantalla MBTI test
- [ ] Supabase Edge Function para MBTI API

### Phase 4: Voice Verification
- [ ] Voice entity
- [ ] Voice repository
- [ ] Voice use cases
- [ ] Storage datasource
- [ ] Voice Cubit
- [ ] Pantalla voice verification
- [ ] Audio recorder widget
- [ ] HuggingFace Edge Function

### Phase 5: Matching (No Swiping)
- [ ] Match moment entity
- [ ] Story card entity
- [ ] Vibe capsule entity
- [ ] Matching repository
- [ ] Matching use cases
- [ ] Matching Bloc
- [ ] Pantalla matching home
- [ ] Match moment card
- [ ] First message prompts
- [ ] Tablas Supabase

### Phase 6: Culture Rooms & Communities
- [ ] Culture room entity
- [ ] User badge entity
- [ ] Communities repository
- [ ] Communities Bloc
- [ ] Pantalla culture rooms
- [ ] Pantalla global map
- [ ] Pantalla travel buddy

### Phase 7: Welcome, VIP & Pricing
- [ ] Pantalla welcome
- [ ] VIP screen
- [ ] Invitation screen
- [ ] Pricing screen

### Phase 8: Push Notifications (FCM)
- [ ] Firebase config
- [ ] FCM service
- [ ] Notification service

### Phase 9: Shared Components
- [ ] Connect button widget
- [ ] Connect text field widget
- [ ] GoRouter config

### Phase 10: Testing
- [ ] Unit tests AuthBloc
- [ ] Widget tests

### Phase 11: Final Integration
- [ ] Conectar todos los flows
- [ ] Build debug APK

---

## 5. DECISIONES

### Voice AI (#17)
- **Servicio**: HuggingFace audio-classification model
- **Input**: audio file
- **Output**: { tone, emotion, confidence }

### Push Notifications (#18)
- **Proveedor**: Firebase Cloud Messaging (FCM)
- **Funcionalidades**: Match Moments, Culture Rooms, Recordatorios

### MBTI API (#16)
- **Endpoints**: `/api/personality/questions` (GET), `/api/personality/submit` (POST)
- **Seguridad**: Bearer token, rate limiting, input validation

---

## 6. BRAND IDENTITY (#13)

### 5 Pilares
- Meaningful Connection
- Cultural Openness
- Human Depth
- Intentionality
- Belonging

### Color Palette
| Color | Hex | Usage |
|-------|-----|-------|
| Connect Blue | #1607FA | Primary |
| Human Coral | #FA6255 | Accent |
| Soft Ivory | #F3F1E4 | Background |
| Deep Space | #101030 | Text/Dark |
| Bright Cyan | #44DCE7 | Highlights |

### Typography
- Astronpoliz: Headers
- Nunito Sans: Body

---

## 7. SESSION SUMMARY (#20)

## Goal
Crear la app "Connect" - un ecosistema global de conexión social con Flutter + Supabase

## Instructions
- iOS target principal
- Tech stack: Flutter + Supabase
- Features: Auth, MBTI, Voice AI (HuggingFace), Matching curado, Comunidades, VIP, Pricing

## Accomplished
- ✅ SDD workflow: Proposal → Spec → Design → Tasks
- ✅ Flutter project creado
- ✅ Phase 1 (Foundation)
- ✅ Phase 2 (Auth Module)
- ✅ flutter analyze = 0 issues

## Next Steps
- Obtener credenciales de Supabase
- Continuar con MBTI module
- Continuar con Voice verification
- Continuar con Matching module
- Instalar Xcode (para build iOS)
- Crear database schema en Supabase

---

Exportado: 2026-04-07
Proyecto: Connect / sara
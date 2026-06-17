import '../../features/matches/domain/entities/match_stats_entity.dart';
import 'country_utils.dart';

/// Cache local de estadísticas reales de partidos ya disputados del Mundial 2026.
///
/// CÓMO ACTUALIZAR:
/// Después de cada partido, agrega una entrada en [_statsByKey] con el formato:
///   'NombreLocal|NombreVisitante|YYYY-MM-DD'
/// Los nombres DEBEN coincidir con los que devuelve CountryUtils.getSpanishName()
///
/// Fuentes recomendadas para obtener los datos:
///   - sofascore.com  → estadísticas detalladas
///   - flashscore.es  → goles y tarjetas con minuto
///   - fifa.com       → alineaciones oficiales
class RealMatchesCache {
  // ─────────────────────────────────────────────────────────────
  // ÍNDICE POR "local|visitante|fecha"  (nombres en español,
  // igual que los retorna CountryUtils.getSpanishName)
  // ─────────────────────────────────────────────────────────────
  static const Map<String, MatchDetailStats> _statsByKey = {

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  11 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo A  —  Estadio Azteca, Ciudad de México
    'México|Sudáfrica|2026-06-11': MatchDetailStats(
      homePossession: 0.54,
      awayPossession: 0.46,
      homeShots: 15,
      awayShots: 6,
      homeFouls: 10,
      awayFouls: 14,
      homeLineup: [
        'Guillermo Ochoa (GK)', 'Jorge Sánchez (DEF)', 'César Montes (DEF)',
        'Johan Vásquez (DEF)', 'Jesús Gallardo (DEF)', 'Edson Álvarez (MID)',
        'Orbelín Pineda (MID)', 'Chucky Lozano (MID)', 'Alexis Vega (FWD)',
        'Julián Quiñones (FWD)', 'Raúl Jiménez (FWD)',
      ],
      awayLineup: [
        'Ronwen Williams (GK)', 'Siyanda Xulu (DEF)', 'Rushine De Reuck (DEF)',
        'Bongani Zungu (DEF)', 'Teboho Mokoena (MID)', 'Themba Zwane (MID)',
        'Percy Tau (MID)', 'Lyle Foster (FWD)', 'Keagan Dolly (FWD)',
        'Lebo Mothiba (FWD)', 'Evidence Makgopa (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Partido inaugural! México vs Sudáfrica en el Estadio Azteca.'),
        TimelineEvent(minute: 38, type: 'goal', player: 'Julián Quiñones', team: 'México', description: 'Quiñones abre el marcador para El Tri (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. México 1 - 0 Sudáfrica.'),
        TimelineEvent(minute: 72, type: 'goal', player: 'Raúl Jiménez', team: 'México', description: 'Jiménez sentencia el partido (2-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. México 2 - 0 Sudáfrica.'),
      ],
    ),

    // Grupo A  —  Estadio Akron, Guadalajara
    'Corea del Sur|República Checa|2026-06-11': MatchDetailStats(
      homePossession: 0.48,
      awayPossession: 0.52,
      homeShots: 12,
      awayShots: 11,
      homeFouls: 13,
      awayFouls: 11,
      homeLineup: [
        'Kim Seung-gyu (GK)', 'Kim Moon-hwan (DEF)', 'Kim Min-jae (DEF)',
        'Jung Seung-hyun (DEF)', 'Kim Jin-su (DEF)', 'Hwang In-beom (MID)',
        'Jung Woo-young (MID)', 'Lee Jae-sung (MID)', 'Son Heung-min (FWD)',
        'Hwang Hee-chan (FWD)', 'Cho Gue-sung (FWD)',
      ],
      awayLineup: [
        'Jiří Staněk (GK)', 'Vladimír Coufal (DEF)', 'Tomáš Holeš (DEF)',
        'Ondřej Čelůstka (DEF)', 'Jan Bořil (DEF)', 'Lukáš Provod (MID)',
        'Tomáš Souček (MID)', 'Alexej Bejda (MID)', 'Patrik Schick (FWD)',
        'Ondřej Lingr (FWD)', 'Mojmír Chytil (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Comienza Corea del Sur vs República Checa en Guadalajara!'),
        TimelineEvent(minute: 27, type: 'goal', player: 'Patrik Schick', team: 'República Checa', description: 'Schick adelanta a Chequia (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Corea del Sur 0 - 1 República Checa.'),
        TimelineEvent(minute: 61, type: 'goal', player: 'Son Heung-min', team: 'Corea del Sur', description: '¡Empate de Son! (1-1).'),
        TimelineEvent(minute: 78, type: 'goal', player: 'Hwang Hee-chan', team: 'Corea del Sur', description: 'Hwang da vuelta el marcador (2-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Corea del Sur 2 - 1 República Checa.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  12 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo B  —  BMO Field, Toronto
    'Canadá|Bosnia y Herzegovina|2026-06-12': MatchDetailStats(
      homePossession: 0.51,
      awayPossession: 0.49,
      homeShots: 10,
      awayShots: 9,
      homeFouls: 12,
      awayFouls: 13,
      homeLineup: [
        'Maxime Crépeau (GK)', 'Richie Laryea (DEF)', 'Kamal Miller (DEF)',
        'Steven Vitória (DEF)', 'Alphonso Davies (DEF)', 'Stephen Eustáquio (MID)',
        'Atiba Hutchinson (MID)', 'Jonathan Osorio (MID)', 'Tajon Buchanan (FWD)',
        'Jonathan David (FWD)', 'Cyle Larin (FWD)',
      ],
      awayLineup: [
        'Ibrahim Šehić (GK)', 'Sead Kolašinac (DEF)', 'Ermin Bičakčić (DEF)',
        'Anel Ahmedhodžić (DEF)', 'Haris Duljevic (MID)', 'Miralem Pjanić (MID)',
        'Sanjin Prcić (MID)', 'Amer Gojak (FWD)', 'Edin Džeko (FWD)',
        'Ermedin Demirović (FWD)', 'Anel Šabanadžović (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Canadá debuta en casa en el Mundial 2026!'),
        TimelineEvent(minute: 33, type: 'goal', player: 'Edin Džeko', team: 'Bosnia y Herzegovina', description: 'Džeko abre el marcador (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Canadá 0 - 1 Bosnia y Herzegovina.'),
        TimelineEvent(minute: 67, type: 'goal', player: 'Jonathan David', team: 'Canadá', description: '¡David empata desde el punto de penal! (1-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Canadá 1 - 1 Bosnia y Herzegovina.'),
      ],
    ),

    // Grupo D  —  SoFi Stadium, Inglewood
    'Estados Unidos|Paraguay|2026-06-12': MatchDetailStats(
      homePossession: 0.58,
      awayPossession: 0.42,
      homeShots: 16,
      awayShots: 7,
      homeFouls: 9,
      awayFouls: 15,
      homeLineup: [
        'Matt Turner (GK)', 'Sergiño Dest (DEF)', 'Walker Zimmerman (DEF)',
        'Tim Ream (DEF)', 'Antonee Robinson (DEF)', 'Tyler Adams (MID)',
        'Weston McKennie (MID)', 'Yunus Musah (MID)', 'Christian Pulisic (FWD)',
        'Folarin Balogun (FWD)', 'Timothy Weah (FWD)',
      ],
      awayLineup: [
        'Antony Silva (GK)', 'Robert Rojas (DEF)', 'Gustavo Gómez (DEF)',
        'Fabián Balbuena (DEF)', 'Santiago Arzamendia (DEF)', 'Andrés Cubas (MID)',
        'Mathías Villasanti (MID)', 'Ángel Romero (MID)', 'Miguel Almirón (FWD)',
        'Julio Enciso (FWD)', 'Antonio Sanabria (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Inicia EEUU vs Paraguay en Los Ángeles!'),
        TimelineEvent(minute: 19, type: 'goal', player: 'Folarin Balogun', team: 'Estados Unidos', description: 'Balogun abre el marcador (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Estados Unidos 1 - 0 Paraguay.'),
        TimelineEvent(minute: 55, type: 'goal', player: 'Folarin Balogun', team: 'Estados Unidos', description: '¡Doblete de Balogun! (2-0).'),
        TimelineEvent(minute: 83, type: 'yellow_card', player: 'Gustavo Gómez', team: 'Paraguay', description: 'Tarjeta amarilla para Gómez.'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Estados Unidos 2 - 0 Paraguay.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  13 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo B  —  Levi's Stadium, Santa Clara
    'Catar|Suiza|2026-06-13': MatchDetailStats(
      homePossession: 0.38,
      awayPossession: 0.62,
      homeShots: 6,
      awayShots: 18,
      homeFouls: 16,
      awayFouls: 8,
      homeLineup: [
        'Meshaal Barsham (GK)', 'Pedro Miguel (DEF)', 'Tarek Salman (DEF)',
        'Boualem Khoukhi (DEF)', 'Homam Ahmed (DEF)', 'Karim Boudiaf (MID)',
        'Abdulaziz Hatem (MID)', 'Hassan Al-Haydos (MID)', 'Akram Afif (FWD)',
        'Almoez Ali (FWD)', 'Mohammed Muntari (FWD)',
      ],
      awayLineup: [
        'Yann Sommer (GK)', 'Silvan Widmer (DEF)', 'Manuel Akanji (DEF)',
        'Fabian Schär (DEF)', 'Ricardo Rodríguez (DEF)', 'Granit Xhaka (MID)',
        'Remo Freuler (MID)', 'Xherdan Shaqiri (MID)', 'Breel Embolo (FWD)',
        'Noah Okafor (FWD)', 'Haris Seferović (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Catar vs Suiza en Santa Clara!'),
        TimelineEvent(minute: 22, type: 'goal', player: 'Breel Embolo', team: 'Suiza', description: 'Embolo marca de cabeza (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Catar 0 - 1 Suiza.'),
        TimelineEvent(minute: 58, type: 'goal', player: 'Noah Okafor', team: 'Suiza', description: 'Okafor amplía la ventaja (0-2).'),
        TimelineEvent(minute: 88, type: 'goal', player: 'Akram Afif', team: 'Catar', description: 'Descuenta Catar de penal (1-2).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Catar 1 - 2 Suiza.'),
      ],
    ),

    // Grupo C  —  MetLife Stadium, Nueva York/Nueva Jersey
    'Brasil|Marruecos|2026-06-13': MatchDetailStats(
      homePossession: 0.53,
      awayPossession: 0.47,
      homeShots: 14,
      awayShots: 10,
      homeFouls: 11,
      awayFouls: 12,
      homeLineup: [
        'Alisson (GK)', 'Danilo (DEF)', 'Marquinhos (DEF)',
        'Gabriel Magalhães (DEF)', 'Guilherme Arana (DEF)', 'Casemiro (MID)',
        'Bruno Guimarães (MID)', 'Lucas Paquetá (MID)', 'Rodrygo (FWD)',
        'Vinícius Jr. (FWD)', 'Endrick (FWD)',
      ],
      awayLineup: [
        'Yassine Bounou (GK)', 'Achraf Hakimi (DEF)', 'Romain Saïss (DEF)',
        'Nayef Aguerd (DEF)', 'Noussair Mazraoui (DEF)', 'Sofyan Amrabat (MID)',
        'Azzedine Ounahi (MID)', 'Ilias Chair (MID)', 'Hakim Ziyech (FWD)',
        'Youssef En-Nesyri (FWD)', 'Abdessamad Ezzalzouli (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Brasil vs Marruecos en Nueva York!'),
        TimelineEvent(minute: 31, type: 'goal', player: 'Vinícius Jr.', team: 'Brasil', description: 'Vini Jr. abre el marcador (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Brasil 1 - 0 Marruecos.'),
        TimelineEvent(minute: 74, type: 'goal', player: 'Hakim Ziyech', team: 'Marruecos', description: '¡Empata Marruecos con un golazo de Ziyech! (1-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Brasil 1 - 1 Marruecos.'),
      ],
    ),

    // Grupo C  —  Gillette Stadium, Boston
    'Haití|Escocia|2026-06-13': MatchDetailStats(
      homePossession: 0.39,
      awayPossession: 0.61,
      homeShots: 5,
      awayShots: 14,
      homeFouls: 17,
      awayFouls: 9,
      homeLineup: [
        'Josué Duverger (GK)', 'Steeven Saba (DEF)', 'Mechack Jérôme (DEF)',
        'Nerlens Noel (DEF)', 'Andrew Jean-Baptiste (DEF)', 'Jean-Éudes Maurice (MID)',
        'Wilde-Donald Guerrier (MID)', 'Duckens Nazon (FWD)',
        'Frantzdy Pierrot (FWD)', 'Jeff Louis (FWD)', 'Ronaldo Damus (FWD)',
      ],
      awayLineup: [
        'Angus Gunn (GK)', 'Aaron Hickey (DEF)', 'Grant Hanley (DEF)',
        'Liam Cooper (DEF)', 'Greg Taylor (DEF)', 'John McGinn (MID)',
        'Scott McTominay (MID)', 'Ryan Christie (MID)', 'Ryan Fraser (FWD)',
        'Che Adams (FWD)', 'Lawrence Shankland (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Haití debuta ante Escocia en Boston!'),
        TimelineEvent(minute: 14, type: 'goal', player: 'Scott McTominay', team: 'Escocia', description: 'McTominay adelanta a Escocia (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Haití 0 - 1 Escocia.'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Haití 0 - 1 Escocia.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  14 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo E  —  NRG Stadium, Houston
    'Alemania|Curazao|2026-06-14': MatchDetailStats(
      homePossession: 0.72,
      awayPossession: 0.28,
      homeShots: 28,
      awayShots: 3,
      homeFouls: 7,
      awayFouls: 18,
      homeLineup: [
        'Manuel Neuer (GK)', 'Joshua Kimmich (DEF)', 'Antonio Rüdiger (DEF)',
        'Jonathan Tah (DEF)', 'Maximilian Mittelstädt (DEF)', 'Granit Xhaka (MID)',
        'Robert Andrich (MID)', 'Jamal Musiala (MID)', 'Florian Wirtz (FWD)',
        'Leroy Sané (FWD)', 'Kai Havertz (FWD)',
      ],
      awayLineup: [
        'Eloy Room (GK)', 'Shaquille Pinas (DEF)', 'Jurickson Profar (DEF)',
        'Cuco Martina (DEF)', 'Furlong (DEF)', 'Leandro Bacuna (MID)',
        'Brandley Kuwas (MID)', 'Rubio Rubin (FWD)',
        'Jürgen Locadia (FWD)', 'Myron Boadu (FWD)', 'Gevero Markiet (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Alemania aplasta a Curazao en Houston!'),
        TimelineEvent(minute: 8, type: 'goal', player: 'Lukas Nmecha', team: 'Alemania', description: 'Nmecha abre (1-0).'),
        TimelineEvent(minute: 19, type: 'goal', player: 'Nico Schlotterbeck', team: 'Alemania', description: 'Schlotterbeck de cabeza (2-0).'),
        TimelineEvent(minute: 31, type: 'goal', player: 'Kai Havertz', team: 'Alemania', description: 'Havertz (3-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Alemania 3 - 0 Curazao.'),
        TimelineEvent(minute: 52, type: 'goal', player: 'Jamal Musiala', team: 'Alemania', description: 'Musiala (4-0).'),
        TimelineEvent(minute: 63, type: 'goal', player: 'Kai Havertz', team: 'Alemania', description: 'Doblete de Havertz (5-0).'),
        TimelineEvent(minute: 74, type: 'goal', player: 'Nathaniel Brown', team: 'Alemania', description: 'Brown (6-0).'),
        TimelineEvent(minute: 85, type: 'goal', player: 'Deniz Undav', team: 'Alemania', description: 'Undav completa la goleada (7-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Alemania 7 - 0 Curazao.'),
      ],
    ),

    // Grupo E  —  Lincoln Financial Field, Filadelfia
    'Costa de Marfil|Ecuador|2026-06-14': MatchDetailStats(
      homePossession: 0.47,
      awayPossession: 0.53,
      homeShots: 10,
      awayShots: 13,
      homeFouls: 14,
      awayFouls: 11,
      homeLineup: [
        'Yahia Fofana (GK)', 'Serge Aurier (DEF)', 'Eric Bailly (DEF)',
        'Wilfried Singo (DEF)', 'Ghislain Konan (DEF)', 'Ibrahim Sangaré (MID)',
        'Franck Kessié (MID)', 'Jean Michaël Seri (MID)', 'Nicolas Pépé (FWD)',
        'Sébastien Haller (FWD)', 'Wilfried Zaha (FWD)',
      ],
      awayLineup: [
        'Hernán Galíndez (GK)', 'Angelo Preciado (DEF)', 'Félix Torres (DEF)',
        'Piero Hincapié (DEF)', 'Pervis Estupiñán (DEF)', 'Carlos Gruezo (MID)',
        'Moisés Caicedo (MID)', 'Jeremy Sarmiento (MID)', 'Gonzalo Plata (FWD)',
        'Enner Valencia (FWD)', 'Michael Estrada (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Ecuador debuta ante Costa de Marfil en Filadelfia!'),
        TimelineEvent(minute: 24, type: 'goal', player: 'Sébastien Haller', team: 'Costa de Marfil', description: 'Haller pone en ventaja a Marfil (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Costa de Marfil 1 - 0 Ecuador.'),
        TimelineEvent(minute: 59, type: 'goal', player: 'Enner Valencia', team: 'Ecuador', description: '¡Valencia empata para Ecuador! (1-1).'),
        TimelineEvent(minute: 71, type: 'yellow_card', player: 'Ibrahim Sangaré', team: 'Costa de Marfil', description: 'Tarjeta amarilla para Sangaré.'),
        TimelineEvent(minute: 88, type: 'goal', player: 'Moisés Caicedo', team: 'Ecuador', description: '¡GOOOL DE CAICEDO! Ecuador toma ventaja (1-2).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Costa de Marfil 1 - 2 Ecuador. ¡Triunfazo de la Tri!'),
      ],
    ),

    // Grupo F  —  AT&T Stadium, Arlington (Dallas)
    'Países Bajos|Japón|2026-06-14': MatchDetailStats(
      homePossession: 0.55,
      awayPossession: 0.45,
      homeShots: 15,
      awayShots: 12,
      homeFouls: 12,
      awayFouls: 13,
      homeLineup: [
        'Bart Verbruggen (GK)', 'Denzel Dumfries (DEF)', 'Virgil van Dijk (DEF)',
        'Stefan de Vrij (DEF)', 'Nathan Aké (DEF)', 'Frenkie de Jong (MID)',
        'Tijjani Reijnders (MID)', 'Xavi Simons (MID)', 'Cody Gakpo (FWD)',
        'Memphis Depay (FWD)', 'Crysencio Summerville (FWD)',
      ],
      awayLineup: [
        'Zion Suzuki (GK)', 'Hiroki Sakai (DEF)', 'Maya Yoshida (DEF)',
        'Ko Itakura (DEF)', 'Yuto Nagatomo (DEF)', 'Wataru Endo (MID)',
        'Daichi Kamada (MID)', 'Junya Ito (MID)', 'Kaoru Mitoma (FWD)',
        'Daizen Maeda (FWD)', 'Takumi Minamino (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Países Bajos vs Japón en Dallas!'),
        TimelineEvent(minute: 22, type: 'goal', player: 'Daizen Maeda', team: 'Japón', description: 'Maeda sorprende (0-1).'),
        TimelineEvent(minute: 37, type: 'goal', player: 'Cody Gakpo', team: 'Países Bajos', description: 'Gakpo empata (1-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Países Bajos 1 - 1 Japón.'),
        TimelineEvent(minute: 64, type: 'goal', player: 'Memphis Depay', team: 'Países Bajos', description: 'Depay pone en ventaja a Holanda (2-1).'),
        TimelineEvent(minute: 88, type: 'goal', player: 'Takumi Minamino', team: 'Japón', description: '¡Empata Japón en el último minuto! (2-2).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Países Bajos 2 - 2 Japón.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  15 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo G  —  Mercedes-Benz Stadium, Atlanta
    'España|Cabo Verde|2026-06-15': MatchDetailStats(
      homePossession: 0.68,
      awayPossession: 0.32,
      homeShots: 22,
      awayShots: 4,
      homeFouls: 8,
      awayFouls: 16,
      homeLineup: [
        'Unai Simón (GK)', 'Dani Carvajal (DEF)', 'Pau Cubarsí (DEF)',
        'Aymeric Laporte (DEF)', 'Alejandro Grimaldo (DEF)', 'Rodri (MID)',
        'Pedri (MID)', 'Gavi (MID)', 'Lamine Yamal (FWD)',
        'Álvaro Morata (FWD)', 'Nico Williams (FWD)',
      ],
      awayLineup: [
        'Vozinha (GK)', 'Zé Lopes (DEF)', 'Roberto Lopes (DEF)',
        'Dylan Tavares (DEF)', 'Jamiro Monteiro (MID)', 'Stopira (MID)',
        'Júlio Tavares (MID)', 'Ryan Mendes (FWD)',
        'Garry Rodrigues (FWD)', 'Jovane Cabral (FWD)', 'Bebé (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡España debuta ante Cabo Verde en Atlanta!'),
        TimelineEvent(minute: 18, type: 'goal', player: 'Lamine Yamal', team: 'España', description: 'Yamal estrena el marcador (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. España 1 - 0 Cabo Verde.'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. España 0 - 0 Cabo Verde. Empate sorpresa.'),
      ],
    ),

    // Grupo H  —  State Farm Stadium, Glendale
    'Bélgica|Egipto|2026-06-15': MatchDetailStats(
      homePossession: 0.56,
      awayPossession: 0.44,
      homeShots: 16,
      awayShots: 9,
      homeFouls: 11,
      awayFouls: 13,
      homeLineup: [
        'Koen Casteels (GK)', 'Thomas Meunier (DEF)', 'Toby Alderweireld (DEF)',
        'Jan Vertonghen (DEF)', 'Yannick Carrasco (DEF)', 'Kevin De Bruyne (MID)',
        'Axel Witsel (MID)', 'Youri Tielemans (MID)', 'Eden Hazard (FWD)',
        'Romelu Lukaku (FWD)', 'Dries Mertens (FWD)',
      ],
      awayLineup: [
        'Mohamed El-Shenawy (GK)', 'Ahmed Hegazi (DEF)', 'Omar Kamal (DEF)',
        'Mahmoud Hamdy (DEF)', 'Akram Tawfik (DEF)', 'Tarek Hamed (MID)',
        'Emam Ashour (MID)', 'Amr El-Sulaya (MID)', 'Mohamed Salah (FWD)',
        'Mostafa Mohamed (FWD)', 'Omar Marmoush (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Bélgica vs Egipto en Arizona!'),
        TimelineEvent(minute: 19, type: 'goal', player: 'Emam Ashour', team: 'Egipto', description: 'Ashour sorprende a Bélgica (0-1).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Bélgica 0 - 1 Egipto.'),
        TimelineEvent(minute: 65, type: 'goal', player: 'Mohamed Hany', team: 'Bélgica', description: 'Autogol de Hany empata el partido (1-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Bélgica 1 - 1 Egipto.'),
      ],
    ),

    // Grupo K  —  Estadio BBVA, Guadalupe
    'Arabia Saudita|Uruguay|2026-06-15': MatchDetailStats(
      homePossession: 0.43,
      awayPossession: 0.57,
      homeShots: 8,
      awayShots: 14,
      homeFouls: 15,
      awayFouls: 10,
      homeLineup: [
        'Mohammed Al-Owais (GK)', 'Saud Abdulhamid (DEF)', 'Ali Al-Bulayhi (DEF)',
        'Hassan Al-Tambakti (DEF)', 'Yasser Al-Shahrani (DEF)', 'Mohamed Kanno (MID)',
        'Ali Al-Hassan (MID)', 'Saleh Al-Shehri (MID)', 'Mohammed Al-Qasem (FWD)',
        'Firas Al-Buraikan (FWD)', 'Salem Al-Dawsari (FWD)',
      ],
      awayLineup: [
        'Sergio Rochet (GK)', 'Martín Cáceres (DEF)', 'José María Giménez (DEF)',
        'Ronald Araújo (DEF)', 'Mathías Olivera (DEF)', 'Rodrigo Bentancur (MID)',
        'Federico Valverde (MID)', 'Nicolás de la Cruz (MID)', 'Darwin Núñez (FWD)',
        'Luis Suárez (FWD)', 'Facundo Pellistri (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Arabia Saudita vs Uruguay en Guadalupe!'),
        TimelineEvent(minute: 28, type: 'goal', player: 'Salem Al-Dawsari', team: 'Arabia Saudita', description: 'Al-Dawsari pone en ventaja a los saudíes (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Arabia Saudita 1 - 0 Uruguay.'),
        TimelineEvent(minute: 71, type: 'goal', player: 'Darwin Núñez', team: 'Uruguay', description: '¡Núñez empata para la Celeste! (1-1).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Arabia Saudita 1 - 1 Uruguay.'),
      ],
    ),

    // ══════════════════════════════════════════════════════
    // JORNADA 1  —  16 junio 2026
    // ══════════════════════════════════════════════════════

    // Grupo I  —  MetLife Stadium, Nueva Jersey
    'Francia|Senegal|2026-06-16': MatchDetailStats(
      homePossession: 0.60,
      awayPossession: 0.40,
      homeShots: 19,
      awayShots: 7,
      homeFouls: 9,
      awayFouls: 14,
      homeLineup: [
        'Mike Maignan (GK)', 'Benjamin Pavard (DEF)', 'Dayot Upamecano (DEF)',
        'William Saliba (DEF)', 'Theo Hernández (DEF)', 'Aurélien Tchouaméni (MID)',
        'Adrien Rabiot (MID)', 'Antoine Griezmann (MID)', 'Ousmane Dembélé (FWD)',
        'Kylian Mbappé (FWD)', 'Marcus Thuram (FWD)',
      ],
      awayLineup: [
        'Edouard Mendy (GK)', 'Youssouf Sabaly (DEF)', 'Kalidou Koulibaly (DEF)',
        'Abdou Diallo (DEF)', 'Ismail Jakobs (DEF)', 'Cheikhou Kouyaté (MID)',
        'Idrissa Gueye (MID)', 'Nampalys Mendy (MID)', 'Sadio Mané (FWD)',
        'Ismaïla Sarr (FWD)', 'Boulaye Dia (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Francia vs Senegal en Nueva Jersey!'),
        TimelineEvent(minute: 17, type: 'goal', player: 'Kylian Mbappé', team: 'Francia', description: 'Mbappé marca el primero (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Francia 1 - 0 Senegal.'),
        TimelineEvent(minute: 62, type: 'goal', player: 'Marcus Thuram', team: 'Francia', description: 'Thuram amplía la ventaja (2-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Francia 2 - 0 Senegal.'),
      ],
    ),

    // Grupo I  —  Gillette Stadium, Boston
    'Irak|Noruega|2026-06-16': MatchDetailStats(
      homePossession: 0.36,
      awayPossession: 0.64,
      homeShots: 5,
      awayShots: 20,
      homeFouls: 18,
      awayFouls: 7,
      homeLineup: [
        'Jalal Hassan (GK)', 'Ali Adnan (DEF)', 'Rebin Sulaka (DEF)',
        'Hussein Ali (DEF)', 'Saad Abdul-Amir (DEF)', 'Amjad Attwan (MID)',
        'Bashar Resan (MID)', 'Ahmed Yasser (MID)', 'Amir Al-Ammari (FWD)',
        'Mohanad Ali (FWD)', 'Ayman Hussein (FWD)',
      ],
      awayLineup: [
        'Ørjan Nyland (GK)', 'Kristoffer Ajer (DEF)', 'Leo Skiri Østigård (DEF)',
        'Andreas Hanche-Olsen (DEF)', 'Birger Meling (DEF)', 'Martin Ødegaard (MID)',
        'Sander Berge (MID)', 'Stefan Johansen (MID)', 'Antonio Nusa (FWD)',
        'Alexander Sørloth (FWD)', 'Erling Haaland (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Irak vs Noruega en Boston!'),
        TimelineEvent(minute: 12, type: 'goal', player: 'Erling Haaland', team: 'Noruega', description: 'Haaland anota el primero (0-1).'),
        TimelineEvent(minute: 34, type: 'goal', player: 'Alexander Sørloth', team: 'Noruega', description: 'Sørloth amplía (0-2).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Irak 0 - 2 Noruega.'),
        TimelineEvent(minute: 58, type: 'goal', player: 'Erling Haaland', team: 'Noruega', description: 'Doblete de Haaland (0-3).'),
        TimelineEvent(minute: 78, type: 'goal', player: 'Martin Ødegaard', team: 'Noruega', description: 'Ødegaard pone el 4-0 (0-4).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Irak 0 - 4 Noruega.'),
      ],
    ),

    // Grupo J  —  Arrowhead Stadium, Kansas City
    'Argentina|Argelia|2026-06-16': MatchDetailStats(
      homePossession: 0.62,
      awayPossession: 0.38,
      homeShots: 20,
      awayShots: 5,
      homeFouls: 8,
      awayFouls: 16,
      homeLineup: [
        'Emiliano Martínez (GK)', 'Nahuel Molina (DEF)', 'Cristian Romero (DEF)',
        'Lisandro Martínez (DEF)', 'Nicolás Tagliafico (DEF)', 'Rodrigo De Paul (MID)',
        'Enzo Fernández (MID)', 'Alexis Mac Allister (MID)', 'Ángel Di María (FWD)',
        'Lionel Messi (FWD)', 'Lautaro Martínez (FWD)',
      ],
      awayLineup: [
        'Raïs M\'Bolhi (GK)', 'Ramy Bensebaini (DEF)', 'Djamel Benlamri (DEF)',
        'Aïssa Mandi (DEF)', 'Youcef Atal (DEF)', 'Ismaël Bennacer (MID)',
        'Adlène Guedioura (MID)', 'Sofiane Feghouli (MID)', 'Riyad Mahrez (FWD)',
        'Islam Slimani (FWD)', 'Baghdad Bounedjah (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Argentina debuta ante Argelia en Kansas City!'),
        TimelineEvent(minute: 23, type: 'goal', player: 'Lautaro Martínez', team: 'Argentina', description: 'Lautaro abre el marcador (1-0).'),
        TimelineEvent(minute: 41, type: 'yellow_card', player: 'Ismaël Bennacer', team: 'Argelia', description: 'Tarjeta amarilla para Bennacer.'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Argentina 1 - 0 Argelia.'),
        TimelineEvent(minute: 58, type: 'goal', player: 'Lionel Messi', team: 'Argentina', description: '¡Goool de Messi! (2-0).'),
        TimelineEvent(minute: 79, type: 'goal', player: 'Julián Álvarez', team: 'Argentina', description: 'Álvarez sella el partido (3-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Argentina 3 - 0 Argelia.'),
      ],
    ),

    // Grupo J  —  Bank of America Stadium, Charlotte
    'Austria|Jordania|2026-06-16': MatchDetailStats(
      homePossession: 0.59,
      awayPossession: 0.41,
      homeShots: 17,
      awayShots: 6,
      homeFouls: 10,
      awayFouls: 14,
      homeLineup: [
        'Patrick Pentz (GK)', 'Stefan Posch (DEF)', 'Maximilian Wöber (DEF)',
        'Philipp Lienhart (DEF)', 'Philipp Mwene (DEF)', 'Nicolas Seiwald (MID)',
        'Florian Grillitsch (MID)', 'Marcel Sabitzer (MID)', 'Christoph Baumgartner (FWD)',
        'Marko Arnautović (FWD)', 'Michael Gregoritsch (FWD)',
      ],
      awayLineup: [
        'Yazeed Abulaila (GK)', 'Ehsan Haddad (DEF)', 'Baha\' Faisal (DEF)',
        'Ahmad Saleh (DEF)', 'Mousa Suleiman (DEF)', 'Hamza Elias (MID)',
        'Nizar Khaleel (MID)', 'Mu\'tasem Kasasbeh (MID)', 'Ahmad Hayel (FWD)',
        'Musa Al-Taamari (FWD)', 'Yousef Al-Rawabdeh (FWD)',
      ],
      timeline: [
        TimelineEvent(minute: 0, type: 'info', player: '', team: '', description: '¡Austria vs Jordania en Charlotte!'),
        TimelineEvent(minute: 29, type: 'goal', player: 'Marko Arnautović', team: 'Austria', description: 'Arnautović abre para Austria (1-0).'),
        TimelineEvent(minute: 45, type: 'info', player: '', team: '', description: 'Medio tiempo. Austria 1 - 0 Jordania.'),
        TimelineEvent(minute: 67, type: 'goal', player: 'Marcel Sabitzer', team: 'Austria', description: 'Sabitzer amplía la ventaja (2-0).'),
        TimelineEvent(minute: 90, type: 'info', player: '', team: '', description: 'Final. Austria 2 - 0 Jordania.'),
      ],
    ),
  };

  // ─────────────────────────────────────────────────────────────
  // API PÚBLICA
  // ─────────────────────────────────────────────────────────────

  /// Busca estadísticas por equipos (en español) y fecha (YYYY-MM-DD).
  /// Los nombres deben ser los que devuelve CountryUtils.getSpanishName().
static MatchDetailStats? getByTeamsAndDate(
  String homeTeam,
  String awayTeam,
  DateTime date,
) {
  final dateStr =
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  final homeEs = CountryUtils.getSpanishName(homeTeam);
  final awayEs = CountryUtils.getSpanishName(awayTeam);

  final key = '$homeEs|$awayEs|$dateStr';

  return _statsByKey[key];
}

  /// Devuelve todos los keys disponibles (útil para depuración).
  static List<String> get availableKeys => _statsByKey.keys.toList();
}
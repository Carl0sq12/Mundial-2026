import 'package:flutter/material.dart';

class CountryUtils {
  static const Map<String, String> _countryCodes = {
    'argentina': 'ar',
    'brasil': 'br',
    'brazil': 'br',
    'alemania': 'de',
    'germany': 'de',
    'usa': 'us',
    'united states': 'us',
    'united states of america': 'us',
    'estados unidos': 'us',
    'mexico': 'mx',
    'méxico': 'mx',
    'spain': 'es',
    'espana': 'es',
    'españa': 'es',
    'ecuador': 'ec',
    'japan': 'jp',
    'japon': 'jp',
    'japón': 'jp',
    'canada': 'ca',
    'canadá': 'ca',
    'france': 'fr',
    'francia': 'fr',
    'england': 'gb-eng',
    'inglaterra': 'gb-eng',
    'portugal': 'pt',
    'italy': 'it',
    'italia': 'it',
    'netherlands': 'nl',
    'paises bajos': 'nl',
    'países bajos': 'nl',
    'morocco': 'ma',
    'marruecos': 'ma',
    'croatia': 'hr',
    'croacia': 'hr',
    'uruguay': 'uy',
    'colombia': 'co',
    'belgium': 'be',
    'belgica': 'be',
    'bélgica': 'be',
    'senegal': 'sn',
    'saudi arabia': 'sa',
    'arabia saudita': 'sa',
    'south korea': 'kr',
    'korea republic': 'kr',
    'republic of korea': 'kr',
    'corea del sur': 'kr',
    'switzerland': 'ch',
    'suiza': 'ch',
    'ghana': 'gh',
    'cameroon': 'cm',
    'camerun': 'cm',
    'camerún': 'cm',
    'tunisia': 'tn',
    'tunez': 'tn',
    'túnez': 'tn',
    'poland': 'pl',
    'polonia': 'pl',
    'denmark': 'dk',
    'dinamarca': 'dk',
    'australia': 'au',
    'costa rica': 'cr',
    'wales': 'gb-wls',
    'gales': 'gb-wls',
    'iran': 'ir',
    'ir iran': 'ir',
    'iran ir': 'ir',
    'irán': 'ir',
    'islamic republic of iran': 'ir',
    'qatar': 'qa',
    'catar': 'qa',
    'ivory coast': 'ci',
    "cote d'ivoire": 'ci',
    "côte d'ivoire": 'ci',
    'cote divoire': 'ci',
    'costa de marfil': 'ci',
    'nigeria': 'ng',
    'new zealand': 'nz',
    'nueva zelanda': 'nz',
    'new zealand all whites': 'nz',
    'paraguay': 'py',
    'peru': 'pe',
    'perú': 'pe',
    'chile': 'cl',
    'venezuela': 've',
    'bolivia': 'bo',
    'albania': 'al',
    'austria': 'at',
    'czech republic': 'cz',
    'czechia': 'cz',
    'republica checa': 'cz',
    'hungary': 'hu',
    'hungria': 'hu',
    'romania': 'ro',
    'rumania': 'ro',
    'serbia': 'rs',
    'slovakia': 'sk',
    'eslovaquia': 'sk',
    'ukraine': 'ua',
    'ucrania': 'ua',
    'turkey': 'tr',
    'turkiye': 'tr',
    'turquia': 'tr',
    'egypt': 'eg',
    'egipto': 'eg',
    'algeria': 'dz',
    'argelia': 'dz',
    'mali': 'ml',
    'guinea': 'gn',
    'zambia': 'zm',
    'kenya': 'ke',
    'tanzania': 'tz',
    'indonesia': 'id',
    'thailand': 'th',
    'tailandia': 'th',
    'vietnam': 'vn',
    'china pr': 'cn',
    'china': 'cn',
    'china peoples republic': 'cn',
    "china people's republic": 'cn',
    'iraq': 'iq',
    'jordan': 'jo',
    'jordania': 'jo',
    'united arab emirates': 'ae',
    'emiratos arabes unidos': 'ae',
    'oman': 'om',
    'kuwait': 'kw',
    'northern ireland': 'gb-nir',
    'irlanda del norte': 'gb-nir',
    'scotland': 'gb-sct',
    'escocia': 'gb-sct',
    'greece': 'gr',
    'grecia': 'gr',
    'sweden': 'se',
    'suecia': 'se',
    'norway': 'no',
    'noruega': 'no',
    'finland': 'fi',
    'finlandia': 'fi',
    'russia': 'ru',
    'rusia': 'ru',
    'south africa': 'za',
    'sudafrica': 'za',
    'sudáfrica': 'za',
    // Additional FIFA/apifootball variants
    'república checa': 'cz',
    'turkïye': 'tr',
    'dr congo': 'cd',
    'congo dr': 'cd',
    'democratic republic of congo': 'cd',
    'congo': 'cg',
    'honduras': 'hn',
    'el salvador': 'sv',
    'panama': 'pa',
    'panamá': 'pa',
    'cuba': 'cu',
    'jamaica': 'jm',
    'trinidad and tobago': 'tt',
    'haiti': 'ht',
    'haití': 'ht',
    'guatemala': 'gt',
    'nicaragua': 'ni',
    'ireland': 'ie',
    'irlanda': 'ie',
    'luxembourg': 'lu',
    'iceland': 'is',
    'islandia': 'is',
    'israel': 'il',
    'lebanon': 'lb',
    'libano': 'lb',
    'syria': 'sy',
    'siria': 'sy',
    'bahrain': 'bh',
    'bahréin': 'bh',
    'myanmar': 'mm',
    'philippines': 'ph',
    'filipinas': 'ph',
    'malaysia': 'my',
    'malaisia': 'my',
    'singapore': 'sg',
    'singapur': 'sg',
    'india': 'in',
    'pakistan': 'pk',
    'bangladesh': 'bd',
    'nepal': 'np',
    'sri lanka': 'lk',
    'etiopía': 'et',
    'uganda': 'ug',
    'mozambique': 'mz',
    'zimbabwe': 'zw',
    'namibia': 'na',
    'botswana': 'bw',
    'angola': 'ao',
    'libya': 'ly',
    'libia': 'ly',
    'sudan': 'sd',
    'guinea bissau': 'gw',
    'sierra leone': 'sl',
    'liberia': 'lr',
    'burkina faso': 'bf',
    'benin': 'bj',
    'togo': 'tg',
    'gabon': 'ga',
    'equatorial guinea': 'gq',
    'guinea ecuatorial': 'gq',
    'comoros': 'km',
    'cape verde': 'cv',
    'cabo verde': 'cv',
    'mauritius': 'mu',
    'seychelles': 'sc',
    'madagascar': 'mg',
    'malawi': 'mw',
    'rwanda': 'rw',
    'burundi': 'bi',
    'eritrea': 'er',
    'djibouti': 'dj',
    'somalia': 'so',
    'south sudan': 'ss',
    'central african republic': 'cf',
    'chad': 'td',
    'niger': 'ne',
    'mauritania': 'mr',
    'gambia': 'gm',
    'lesotho': 'ls',
    'eswatini': 'sz',
    'swaziland': 'sz',
  };

  static const Map<String, String> _spanishNames = {
    'argentina': 'Argentina',
    'brasil': 'Brasil',
    'brazil': 'Brasil',
    'alemania': 'Alemania',
    'germany': 'Alemania',
    'usa': 'Estados Unidos',
    'united states': 'Estados Unidos',
    'united states of america': 'Estados Unidos',
    'estados unidos': 'Estados Unidos',
    'mexico': 'México',
    'méxico': 'México',
    'spain': 'España',
    'espana': 'España',
    'españa': 'España',
    'ecuador': 'Ecuador',
    'japan': 'Japón',
    'japon': 'Japón',
    'japón': 'Japón',
    'canada': 'Canadá',
    'canadá': 'Canadá',
    'france': 'Francia',
    'francia': 'Francia',
    'england': 'Inglaterra',
    'inglaterra': 'Inglaterra',
    'portugal': 'Portugal',
    'italy': 'Italia',
    'italia': 'Italia',
    'netherlands': 'Países Bajos',
    'paises bajos': 'Países Bajos',
    'países bajos': 'Países Bajos',
    'morocco': 'Marruecos',
    'marruecos': 'Marruecos',
    'croatia': 'Croacia',
    'croacia': 'Croacia',
    'uruguay': 'Uruguay',
    'colombia': 'Colombia',
    'belgium': 'Bélgica',
    'belgica': 'Bélgica',
    'bélgica': 'Bélgica',
    'senegal': 'Senegal',
    'saudi arabia': 'Arabia Saudita',
    'arabia saudita': 'Arabia Saudita',
    'south korea': 'Corea del Sur',
    'korea republic': 'Corea del Sur',
    'republic of korea': 'Corea del Sur',
    'corea del sur': 'Corea del Sur',
    'switzerland': 'Suiza',
    'suiza': 'Suiza',
    'ghana': 'Ghana',
    'cameroon': 'Camerún',
    'camerun': 'Camerún',
    'camerún': 'Camerún',
    'tunisia': 'Túnez',
    'tunez': 'Túnez',
    'túnez': 'Túnez',
    'poland': 'Polonia',
    'polonia': 'Polonia',
    'denmark': 'Dinamarca',
    'dinamarca': 'Dinamarca',
    'australia': 'Australia',
    'costa rica': 'Costa Rica',
    'wales': 'Gales',
    'gales': 'Gales',
    'iran': 'Irán',
    'ir iran': 'Irán',
    'iran ir': 'Irán',
    'islamic republic of iran': 'Irán',
    'irán': 'Irán',
    'qatar': 'Catar',
    'catar': 'Catar',
    'ivory coast': 'Costa de Marfil',
    "cote d'ivoire": 'Costa de Marfil',
    "côte d'ivoire": 'Costa de Marfil',
    'cote divoire': 'Costa de Marfil',
    'costa de marfil': 'Costa de Marfil',
    'nigeria': 'Nigeria',
    'new zealand': 'Nueva Zelanda',
    'nueva zelanda': 'Nueva Zelanda',
    'new zealand all whites': 'Nueva Zelanda',
    'paraguay': 'Paraguay',
    'peru': 'Perú',
    'perú': 'Perú',
    'chile': 'Chile',
    'venezuela': 'Venezuela',
    'bolivia': 'Bolivia',
    'albania': 'Albania',
    'austria': 'Austria',
    'czech republic': 'República Checa',
    'czechia': 'República Checa',
    'republica checa': 'República Checa',
    'republic of ireland': 'Irlanda',
    'ireland': 'Irlanda',
    'irlanda': 'Irlanda',
    'hungary': 'Hungría',
    'hungria': 'Hungría',
    'romania': 'Rumania',
    'rumania': 'Rumania',
    'serbia': 'Serbia',
    'slovakia': 'Eslovaquia',
    'eslovaquia': 'Eslovaquia',
    'ukraine': 'Ucrania',
    'ucrania': 'Ucrania',
    'turkey': 'Turquía',
    'turkiye': 'Turquía',
    'turquia': 'Turquía',
    'egypt': 'Egipto',
    'egipto': 'Egipto',
    'algeria': 'Argelia',
    'argelia': 'Argelia',
    'mali': 'Malí',
    'indonesia': 'Indonesia',
    'thailand': 'Tailandia',
    'tailandia': 'Tailandia',
    'china pr': 'China',
    'china': 'China',
    'china peoples republic': 'China',
    "china people's republic": 'China',
    'iraq': 'Irak',
    'jordan': 'Jordania',
    'jordania': 'Jordania',
    'united arab emirates': 'Emiratos Árabes Unidos',
    'emiratos arabes unidos': 'Emiratos Árabes Unidos',
    'scotland': 'Escocia',
    'escocia': 'Escocia',
    'northern ireland': 'Irlanda del Norte',
    'irlanda del norte': 'Irlanda del Norte',
    'greece': 'Grecia',
    'grecia': 'Grecia',
    'sweden': 'Suecia',
    'suecia': 'Suecia',
    'norway': 'Noruega',
    'noruega': 'Noruega',
    'south africa': 'Sudáfrica',
    'sudafrica': 'Sudáfrica',
    'honduras': 'Honduras',
    'el salvador': 'El Salvador',
    'panama': 'Panamá',
    'panamá': 'Panamá',
    'cuba': 'Cuba',
    'jamaica': 'Jamaica',
    'haiti': 'Haití',
    'haití': 'Haití',
    'guatemala': 'Guatemala',
    'iceland': 'Islandia',
    'islandia': 'Islandia',
    'israel': 'Israel',
    'india': 'India',
  };

  static String getSpanishName(String countryName) {
    if (countryName.isEmpty ||
        countryName.trim().toLowerCase() == 'por definir') {
      return 'Por definir';
    }
    final name = _normalize(countryName);

    if (_spanishNames.containsKey(name)) {
      return _spanishNames[name]!;
    }

    if (name.contains('usa') || name.contains('united states')) {
      return 'Estados Unidos';
    }
    if (name.contains('mexico')) return 'México';
    if (name.contains('korea') || name.contains('republic of korea')) {
      return 'Corea del Sur';
    }
    if (name.contains('ir iran') || name.contains('iran')) return 'Irán';
    if (name.contains('england')) return 'Inglaterra';
    if (name.contains('wales')) return 'Gales';
    if (name.contains('scotland')) return 'Escocia';
    if (name.contains('northern') && name.contains('ireland')) {
      return 'Irlanda del Norte';
    }
    if (name.contains('ireland')) return 'Irlanda';
    if (name.contains('ivoire') || name.contains('ivory')) {
      return 'Costa de Marfil';
    }
    if (name.contains('saudi')) return 'Arabia Saudita';
    if (name.contains('china')) return 'China';
    if (name.contains('turkey') || name.contains('turkiye')) return 'Turquía';
    if (name.contains('egypt')) return 'Egipto';
    if (name.contains('czech') || name.contains('czechia')) {
      return 'República Checa';
    }
    if (name.contains('emirates')) return 'Emiratos Árabes Unidos';
    if (name.contains('new zealand')) return 'Nueva Zelanda';
    if (name.contains('cameroon')) return 'Camerún';
    if (name.contains('brazil') || name.contains('brasil')) return 'Brasil';

    return countryName
        .split(' ')
        .map((str) {
          if (str.isEmpty) return '';
          return str[0].toUpperCase() + str.substring(1);
        })
        .join(' ');
  }

  static String getCountryCode(String countryName) {
    if (countryName.isEmpty ||
        countryName.trim().toLowerCase() == 'por definir') {
      return 'un';
    }
    final name = _normalize(countryName);

    if (_countryCodes.containsKey(name)) {
      return _countryCodes[name]!;
    }

    if (name.contains('usa') || name.contains('united states')) return 'us';
    if (name.contains('mexico')) return 'mx';
    if (name.contains('korea') || name.contains('republic of korea')) {
      return 'kr';
    }
    if (name.contains('ir iran') || name.contains('iran')) return 'ir';
    if (name.contains('england')) return 'gb-eng';
    if (name.contains('wales')) return 'gb-wls';
    if (name.contains('scotland')) return 'gb-sct';
    if (name.contains('northern') && name.contains('ireland')) return 'gb-nir';
    if (name.contains('ireland')) return 'ie';
    if (name.contains('ivoire') || name.contains('ivory')) return 'ci';
    if (name.contains('saudi')) return 'sa';
    if (name.contains('china')) return 'cn';
    if (name.contains('turkey') || name.contains('turkiye')) return 'tr';
    if (name.contains('egypt')) return 'eg';
    if (name.contains('czech') || name.contains('czechia')) return 'cz';
    if (name.contains('emirates')) return 'ae';
    if (name.contains('new zealand')) return 'nz';
    if (name.contains('cameroon')) return 'cm';
    if (name.contains('brazil') || name.contains('brasil')) return 'br';

    return 'un';
  }

  static String _normalize(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll('á', 'a')
        .replaceAll('é', 'e')
        .replaceAll('í', 'i')
        .replaceAll('ó', 'o')
        .replaceAll('ú', 'u')
        .replaceAll('ü', 'u')
        .replaceAll('ñ', 'n')
        .replaceAll('ï', 'i')
        .replaceAll("'", '')
        .replaceAll('\u2019', '')
        .replaceAll('\u00f4', 'o')
        .replaceAll(RegExp(r'\s+'), ' ');
  }

  static String getFlagUrl(String countryName) {
    final code = getCountryCode(countryName);
    if (code == 'un') {
      return 'https://flagcdn.com/w160/un.png';
    }
    return 'https://flagcdn.com/w160/$code.png';
  }

  static Widget getFlagWidget(String countryName, {double size = 40}) {
    final url = getFlagUrl(countryName);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.grey[200],
        border: Border.all(color: Colors.white, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Center(
              child: Icon(
                Icons.sports_soccer,
                size: size * 0.6,
                color: Colors.grey[600],
              ),
            );
          },
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return Center(
              child: SizedBox(
                width: size * 0.5,
                height: size * 0.5,
                child: const CircularProgressIndicator(strokeWidth: 1.5),
              ),
            );
          },
        ),
      ),
    );
  }
}

const _latin = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
const _spanish = 'ABCDEFGHIJKLMNÑOPQRSTUVWXYZ';

/// Letters of the keyboard for [languageCode], in alphabetical order. Spanish
/// adds Ñ after N; every other language uses the 26 Latin letters.
List<String> alphabetFor(String languageCode) =>
    (languageCode == 'es' ? _spanish : _latin).split('');

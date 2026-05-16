/* This file is (c) 2008-2012 Konstantin Isakov <ikm@goldendict.org>
 * Part of GoldenDict. Licensed under GPLv3 or later, see the LICENSE file */

#ifndef GERMAN_HH
#define GERMAN_HH

#include <QNetworkAccessManager>
#include "dictionary.hh"

// Support for German transliteration
namespace GermanTranslit {

using std::vector;

sptr< Dictionary::Class > makeDictionary() THROW_SPEC( std::exception );

static inline vector<sptr<Dictionary::Class>> makeDictionariesCfg(Dictionary::Initializing &di, const Config::Class &cfg, QNetworkAccessManager & mgr)
{
  vector< sptr< Dictionary::Class > > v;
  if ( cfg.transliteration.enableGermanTransliteration )
    v.push_back(makeDictionary());
  return v;
}

}

#endif // GERMAN_HH

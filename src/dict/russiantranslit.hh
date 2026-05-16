/* This file is (c) 2008-2012 Konstantin Isakov <ikm@goldendict.org>
 * Part of GoldenDict. Licensed under GPLv3 or later, see the LICENSE file */

#ifndef __RUSSIANTRANSLIT_HH_INCLUDED__
#define __RUSSIANTRANSLIT_HH_INCLUDED__

#include <QNetworkAccessManager>
#include "dictionary.hh"

// Support for Russian transliteration
namespace RussianTranslit {

using std::vector;

sptr< Dictionary::Class > makeDictionary() THROW_SPEC( std::exception );

static inline vector<sptr<Dictionary::Class>> makeDictionariesCfg(Dictionary::Initializing &di, const Config::Class &cfg, QNetworkAccessManager & mgr)
{
  vector< sptr< Dictionary::Class > > v;
  if ( cfg.transliteration.enableRussianTransliteration )
    v.push_back(makeDictionary());
  return v;
}

}

#endif


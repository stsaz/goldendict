/* This file is (c) 2010 Jennie Petoumenou <epetoumenou@gmail.com>
 * Part of GoldenDict. Licensed under GPLv3 or later, see the LICENSE file */

#ifndef GREEKTRANSLIT_HH
#define GREEKTRANSLIT_HH

#include <QNetworkAccessManager>
#include "dictionary.hh"

// Support for Greek transliteration
namespace GreekTranslit {

using std::vector;

sptr< Dictionary::Class > makeDictionary() THROW_SPEC( std::exception );

static inline vector<sptr<Dictionary::Class>> makeDictionariesCfg(Dictionary::Initializing &di, const Config::Class &cfg, QNetworkAccessManager & mgr)
{
  vector< sptr< Dictionary::Class > > v;
  if ( cfg.transliteration.enableGreekTransliteration )
    v.push_back(makeDictionary());
  return v;
}

}

#endif // GREEKTRANSLIT_HH

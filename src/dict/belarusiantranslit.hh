/* This file is (c) 2013 Maksim Tamkovicz <quendimax@gmail.com>
 * Part of GoldenDict. Licensed under GPLv3 or later, see the LICENSE file */

#ifndef __BELARUSIANTRANSLIT_HH_INCLUDED__
#define __BELARUSIANTRANSLIT_HH_INCLUDED__

#include <vector>
#include <QNetworkAccessManager>
#include "dictionary.hh"

// Support for Belarusian transliteration
namespace BelarusianTranslit {

using std::vector;

std::vector< sptr< Dictionary::Class > > makeDictionaries() THROW_SPEC( std::exception );

static inline vector<sptr<Dictionary::Class>> makeDictionariesCfg(Dictionary::Initializing &di, const Config::Class &cfg, QNetworkAccessManager & mgr)
{
  if ( cfg.transliteration.enableBelarusianTransliteration )
    return makeDictionaries();
  return vector<sptr<Dictionary::Class>>();
}

}

#endif

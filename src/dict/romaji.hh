/* This file is (c) 2008-2012 Konstantin Isakov <ikm@goldendict.org>
 * Part of GoldenDict. Licensed under GPLv3 or later, see the LICENSE file */

#ifndef __ROMAJI_HH_INCLUDED__
#define __ROMAJI_HH_INCLUDED__

#include <QNetworkAccessManager>
#include "transliteration.hh"
#include "config.hh"

/// Japanese romanization (Romaji) support.
namespace Romaji {

using std::vector;

vector< sptr< Dictionary::Class > > makeDictionaries( Config::Romaji const & )
  THROW_SPEC( std::exception );

static inline vector<sptr<Dictionary::Class>> makeDictionariesCfg(Dictionary::Initializing &di, const Config::Class &cfg, QNetworkAccessManager & mgr)
{
  return makeDictionaries(cfg.transliteration.romaji);
}

}

#endif

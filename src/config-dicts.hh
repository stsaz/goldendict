/* This file is (c) 2008-2012 Konstantin Isakov <ikm@goldendict.org>
 * Part of GoldenDict. Licensed under GPLv3 or later, see the LICENSE file */

#include "aard.hh"
#include "bgl.hh"
#include "dictdfiles.hh"
#include "dsl.hh"
#include "gls.hh"
#include "lsa.hh"
#include "mdx.hh"
#include "sdict.hh"
#include "slob.hh"
#include "stardict.hh"
#include "xdxf.hh"
#include "zim.hh"
#include "zipsounds.hh"

#ifdef MAKE_CHINESE_CONVERSION_SUPPORT
#include "chinese.hh"
#endif
#include "belarusiantranslit.hh"
#include "epwing.hh"
#include "german.hh"
#include "greektranslit.hh"
#include "romaji.hh"
#include "russiantranslit.hh"

#include "dictserver.hh"
#include "forvo.hh"
#include "hunspell.hh"
#include "mediawiki.hh"
#include "programs.hh"
#include "sounddir.hh"
#include "voiceengines.hh"
#include "website.hh"

using std::string;
using std::vector;

typedef vector<sptr<Dictionary::Class>> (*makeDictionaries_t)(vector< string > const & fileNames, string const & indicesDir, Dictionary::Initializing &);
typedef vector<sptr<Dictionary::Class>> (*makeDictionariesMHWEx_t)(vector< string > const & fileNames, string const & indicesDir, Dictionary::Initializing &, unsigned maxHeadwordsToExpand);

static const struct
{
  makeDictionaries_t md;
  makeDictionariesMHWEx_t md_mhwex;
}
makeDictList[] =
{
#ifdef GD_DICT_BGL
  { Bgl::makeDictionaries,       NULL },
#endif

#ifdef GD_DICT_STARDICT
  { NULL,                        Stardict::makeDictionaries },
#endif

#ifdef GD_DICT_LSA
  { Lsa::makeDictionaries,       NULL },
#endif

#ifdef GD_DICT_DICTDFILES
  { DictdFiles::makeDictionaries,NULL },
#endif

#ifdef GD_DICT_XDXF
  { Xdxf::makeDictionaries,      NULL },
#endif

#ifdef GD_DICT_SDICT
  { Sdict::makeDictionaries,     NULL },
#endif

#ifdef GD_DICT_AARD
  { NULL,                        Aard::makeDictionaries },
#endif

#ifdef GD_DICT_ZIPSOUNDS
  { ZipSounds::makeDictionaries, NULL },
#endif

#ifdef GD_DICT_MDX
  { Mdx::makeDictionaries,       NULL },
#endif

#ifdef GD_DICT_GLS
  { Gls::makeDictionaries,       NULL },
#endif

#ifdef MAKE_ZIM_SUPPORT
  { NULL,                        Zim::makeDictionaries },
  { NULL,                        Slob::makeDictionaries },
#endif

#ifndef NO_EPWING_SUPPORT
  { Epwing::makeDictionaries,    NULL },
#endif
};

typedef vector<sptr<Dictionary::Class>> (*makeDictionariesCfg_t)(Dictionary::Initializing &di, const Config::Class &cfg, QNetworkAccessManager &mgr);

static const makeDictionariesCfg_t makeDictCfgList[] = {
#ifdef MAKE_CHINESE_CONVERSION_SUPPORT
  Chinese::makeDictionariesCfg,
#endif

#ifdef GD_DICT_ROMAJI
  Romaji::makeDictionariesCfg,
#endif

#ifdef GD_DICT_RUSSIANTRANSLIT
  RussianTranslit::makeDictionariesCfg,
#endif

#ifdef GD_DICT_GERMANTRANSLIT
  GermanTranslit::makeDictionariesCfg,
#endif

#ifdef GD_DICT_GREEKTRANSLIT
  GreekTranslit::makeDictionariesCfg,
#endif

#ifdef GD_DICT_BELARUSIANTRANSLIT
  BelarusianTranslit::makeDictionariesCfg,
#endif

#ifdef GD_DICT_MEDIAWIKI
  MediaWiki::makeDictionariesCfg,
#endif

#ifdef GD_DICT_WEBSITE
  WebSite::makeDictionariesCfg,
#endif

#ifdef GD_DICT_FORVO
  Forvo::makeDictionariesCfg,
#endif

#ifdef GD_DICT_PROGRAMS
  Programs::makeDictionariesCfg,
#endif

#ifdef GD_DICT_VOICEENGINES
  VoiceEngines::makeDictionariesCfg,
#endif

#ifdef GD_DICT_DICTSERVER
  DictServer::makeDictionariesCfg,
#endif
};

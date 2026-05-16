#ifndef __DICTSERVER_HH__INCLUDED__
#define __DICTSERVER_HH__INCLUDED__

#include <QNetworkAccessManager>
#include "dictionary.hh"
#include "config.hh"

/// Support for servers supporting DICT protocol.
namespace DictServer {

using std::vector;
using std::string;

vector< sptr< Dictionary::Class > > makeDictionaries(
                                      Config::DictServers const & servers )
    THROW_SPEC( std::exception );

static inline vector<sptr<Dictionary::Class>> makeDictionariesCfg(Dictionary::Initializing &di, const Config::Class &cfg, QNetworkAccessManager & mgr)
{
  return makeDictionaries(cfg.dictServers);
}

}

#endif // __DICTSERVER_HH__INCLUDED__

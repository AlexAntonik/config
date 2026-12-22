{ host, ... }:
{
  time.timeZone = host.timeZone;
  i18n.defaultLocale = host.defaultLocale;
}

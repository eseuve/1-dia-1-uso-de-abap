@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Serie 002 cita'
define root view entity ZR_SERIE_002
  as select from zserie_002
{
  key id   as Id,
      sala as Sala
}

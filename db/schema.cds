namespace sap.capire.bookshop;

using {
  cuid,
  managed,
  Currency,
  Country,
  sap.common.CodeList
} from '@sap/cds/common';

entity Authors : cuid, managed {

  name        : String(111) @mandatory;
  dateOfBirth : Date;
  dateOfDeath : Date;
  books       : Association to many Books
                  on books.author = $self;
  epoch       : Association to Epochs;
}

entity Books : cuid, managed {

  author      : Association to Authors @mandatory @assert.target;
  title       : localized String(255) @mandatory;
  price       : Price;
  genre       : Genre @assert.range: true;
  Stock       : NoOfBooks;
  publCountry : Country;
  isHardCover : Boolean;
}

entity Epochs : CodeList {
  key ID : Integer;
}

type Price {
  amount   : Decimal;
  currency : Currency;
}

type NoOfBooks : Integer;

type Genre     : Integer enum {
  fiction = 1;
  non_fiction = 2;
}

 annotate Books with{
  modifiedAt @odata.etag;
 } ;
 
 annotate Authors with{
  modifiedAt @odata.etag;
 } ;
 

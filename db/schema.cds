namespace my.company.db;

using { managed } from '@sap/cds/common';

entity Product : managed {
  key ID            : UUID;

  productCode       : String(20)
                        @mandatory
                        @assert.format: '^[A-Z0-9_-]+$';

  name              : String(100)
                        @mandatory;

  description       : String(500);

  category          : String(50);

  price             : Decimal(13,2)
                        @mandatory
                        @assert.range: [0, 1000000];

  currency          : String(3)
                        @mandatory
                        @assert.format: '^[A-Z]{3}$';

  quantityInStock   : Integer
                        default 0;

  isActive          : Boolean
                        default true;

  availableFrom     : Date;

  availableTo       : Date;
}

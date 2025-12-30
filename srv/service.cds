using { my.company.db } from '../db/schema';

service MyService {
    @odata.draft.enabled
    @restrict: [{grant:'*',to:'admin'},{grant:'Read',to:'User'}]
    entity Product as projection on db.Product;

}

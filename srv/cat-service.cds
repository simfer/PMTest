using ZGWDEMO from './external/ZGWDEMO.cds';

service CatalogService {
    @readonly
    entity ProductCollection as projection on ZGWDEMO.ProductCollection;
}
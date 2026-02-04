using {ap.notification as my} from '../db/schema';

service AdminService {
 
 entity MaintainanceItem as projection on my.MaintainanceItem;
    

}

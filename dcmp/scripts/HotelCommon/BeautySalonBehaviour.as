package HotelCommon
{
   public class BeautySalonBehaviour extends TableBasedServiceBehaviour
   {
      
      private var m_workers:Vector.<WaiterBehaviour>;
      
      public function BeautySalonBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               this.m_workers = new Vector.<WaiterBehaviour>();
               if(!(_loc1_ || Boolean(_loc2_)))
               {
                  break;
               }
            }
            super();
            break;
         }
      }
      
      public function AddWorker(param1:WaiterBehaviour) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_workers.push(param1);
         }
      }
   }
}


package HotelCommon
{
   public class CinemaBehaviour extends TableBasedServiceBehaviour
   {
      
      public function CinemaBehaviour()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(_loc2_))
         {
            super();
         }
      }
      
      override protected function GetBreakPerUser() : Number
      {
         return 5;
      }
      
      override public function GetServiceSpeed() : Number
      {
         return 4;
      }
   }
}


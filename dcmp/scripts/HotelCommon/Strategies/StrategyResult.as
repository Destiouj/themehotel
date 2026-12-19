package HotelCommon.Strategies
{
   public class StrategyResult
   {
      
      public static const ACTIVE:int = 0;
      
      public static const FINISHED:int = 1;
      
      public static const FAILED:int = 2;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(_loc1_)
         {
            ACTIVE = 0;
            if(!_loc1_)
            {
               break;
            }
            FINISHED = 1;
            if(_loc2_)
            {
               break;
            }
         }
         FAILED = 2;
         break;
      }
      
      public function StrategyResult()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
   }
}


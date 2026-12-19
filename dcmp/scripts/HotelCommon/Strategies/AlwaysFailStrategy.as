package HotelCommon.Strategies
{
   public class AlwaysFailStrategy extends PersonStrategy
   {
      
      public function AlwaysFailStrategy()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            super();
         }
      }
      
      override public function Update(param1:Number) : int
      {
         return StrategyResult.FAILED;
      }
   }
}


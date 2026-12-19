package HotelCommon.Strategies
{
   public class DisappearStrategy extends PersonStrategy
   {
      
      public function DisappearStrategy()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            m_person.Disappear();
         }
         return StrategyResult.FINISHED;
      }
   }
}


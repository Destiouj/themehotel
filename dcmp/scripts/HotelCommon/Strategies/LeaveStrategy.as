package HotelCommon.Strategies
{
   import HotelCommon.Config;
   
   public class LeaveStrategy extends SequenceStrategy
   {
      
      public function LeaveStrategy()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            super();
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(this))
         {
            m_strategies.push(new NavigateToLocationStrategy(1,Config.GetGuestAppearPosition(m_person.GetGameLogic())));
            if(_loc1_)
            {
               m_strategies.push(new DisappearStrategy());
            }
         }
      }
   }
}


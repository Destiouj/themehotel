package HotelCommon.Strategies.Guest
{
   import FGKit.World.Entity;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   
   public class RelaxStrategy extends SequenceStrategy
   {
      
      public function RelaxStrategy()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super();
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(_loc4_ || Boolean(_loc1_))
         {
            super.Init();
         }
         var _loc1_:Entity = (m_person as GuestBehaviour).GetRoom();
         var _loc2_:NavigateToLocationStrategy = new NavigateToLocationStrategy(m_person.GetWorldQuery().GetEntityFloor(_loc1_),_loc1_.GetX() + 20);
         while(true)
         {
            if(_loc4_)
            {
               m_strategies.push(_loc2_);
               if(_loc3_)
               {
                  break;
               }
            }
            m_strategies.push(new SleepStrategy(_loc1_));
            break;
         }
      }
   }
}


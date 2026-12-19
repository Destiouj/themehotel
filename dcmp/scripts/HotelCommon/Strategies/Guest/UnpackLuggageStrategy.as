package HotelCommon.Strategies.Guest
{
   import FGKit.World.Entity;
   import HotelCommon.Config;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.Strategies.AlwaysFailStrategy;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   
   public class UnpackLuggageStrategy extends SequenceStrategy
   {
      
      public function UnpackLuggageStrategy()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc1_))
         {
            super();
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:NavigateToLocationStrategy = null;
         if(!_loc3_)
         {
            super.Init();
         }
         var _loc1_:Entity = (m_person as GuestBehaviour).GetRoom();
         if(_loc4_)
         {
            if(_loc1_ != null)
            {
               if(!(_loc3_ && Boolean(_loc2_)))
               {
                  _loc2_ = new NavigateToLocationStrategy(m_person.GetWorldQuery().GetEntityFloor(_loc1_),_loc1_.GetX() + Config.doorPositions[_loc1_.GetTemplate().GetFriendlyName()] - 35);
                  loop0:
                  while(true)
                  {
                     while(true)
                     {
                        if(_loc4_)
                        {
                           m_strategies.push(_loc2_);
                           if(_loc3_ && Boolean(_loc2_))
                           {
                              break;
                           }
                           m_strategies.push(new EnterRoomStrategy(_loc1_));
                           if(_loc3_ && _loc3_)
                           {
                              break loop0;
                           }
                        }
                        m_strategies.push(new ProcessLuggageStrategy(true));
                        if(!_loc3_)
                        {
                           break;
                        }
                        break loop0;
                     }
                     m_strategies.push(new ExitRoomStrategy(_loc1_));
                     break;
                  }
               }
            }
            else
            {
               m_strategies.push(new AlwaysFailStrategy());
            }
         }
      }
   }
}


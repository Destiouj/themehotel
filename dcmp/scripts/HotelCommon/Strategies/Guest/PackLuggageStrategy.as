package HotelCommon.Strategies.Guest
{
   import FGKit.World.Entity;
   import HotelCommon.Config;
   import HotelCommon.GuestBehaviour;
   import HotelCommon.Strategies.AlwaysFailStrategy;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   
   public class PackLuggageStrategy extends SequenceStrategy
   {
      
      public function PackLuggageStrategy()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:NavigateToLocationStrategy = null;
         if(!(_loc4_ && Boolean(this)))
         {
            super.Init();
         }
         var _loc1_:Entity = (m_person as GuestBehaviour).GetRoom();
         loop0:
         while(true)
         {
            if(!(_loc4_ && _loc3_))
            {
               if(_loc1_ == null)
               {
                  m_strategies.push(new AlwaysFailStrategy());
                  break;
               }
               if(_loc4_ && Boolean(this))
               {
                  break;
               }
            }
            _loc2_ = new NavigateToLocationStrategy(m_person.GetWorldQuery().GetEntityFloor(_loc1_),_loc1_.GetX() + Config.doorPositions[_loc1_.GetTemplate().GetFriendlyName()] - 35);
            loop1:
            while(true)
            {
               while(true)
               {
                  if(!_loc4_)
                  {
                     m_strategies.push(_loc2_);
                     if(!(_loc3_ || _loc3_))
                     {
                        break;
                     }
                     m_strategies.push(new EnterRoomStrategy(_loc1_));
                     if(!_loc3_)
                     {
                        break loop1;
                     }
                  }
                  m_strategies.push(new ProcessLuggageStrategy(false));
                  if(!_loc4_)
                  {
                     break loop1;
                  }
                  break;
               }
               break loop0;
            }
            m_strategies.push(new ExitRoomStrategy(_loc1_));
            break loop2;
         }
      }
   }
}


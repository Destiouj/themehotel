package HotelCommon.Strategies.Cleaner
{
   import FGKit.World.Entity;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   
   public class CleanRoomStrategy extends SequenceStrategy
   {
      
      private var m_room:Entity;
      
      public function CleanRoomStrategy(param1:Entity)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || _loc3_)
            {
               super();
               if(!(_loc3_ || _loc3_))
               {
                  break;
               }
            }
            this.m_room = param1;
            break;
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            super.Init();
         }
         var _loc1_:NavigateToLocationStrategy = new NavigateToLocationStrategy(m_person.GetWorldQuery().GetEntityFloor(this.m_room),this.m_room.GetX() + 20);
         while(true)
         {
            if(_loc2_ || Boolean(_loc1_))
            {
               m_strategies.push(_loc1_);
               if(!_loc2_)
               {
                  break;
               }
            }
            m_strategies.push(new DoCleanRoomStrategy(this.m_room));
            break;
         }
      }
   }
}


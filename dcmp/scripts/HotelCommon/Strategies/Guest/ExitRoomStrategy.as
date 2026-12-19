package HotelCommon.Strategies.Guest
{
   import FGKit.World.Entity;
   import HotelCommon.Config;
   import HotelCommon.PersonGraphic;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.StrategyResult;
   import HotelCommon.Strategies.WalkToPositionStrategy;
   import flash.errors.IllegalOperationError;
   
   public class ExitRoomStrategy extends PersonStrategy
   {
      
      private var m_room:Entity;
      
      private var m_walkStrategy:WalkToPositionStrategy;
      
      public function ExitRoomStrategy(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            super();
            if(_loc2_ || _loc2_)
            {
               this.m_room = param1;
            }
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(m_person.GetEntity().IsVisible())
         {
            if(!_loc1_)
            {
               throw new IllegalOperationError();
            }
         }
         else
         {
            (m_person.GetEntity().GetGraphic() as PersonGraphic).SetEnteringRoom(this.m_room);
            §§push(this);
            §§push(§§findproperty(WalkToPositionStrategy));
            §§push(this.m_room.GetX());
            if(!_loc1_)
            {
               §§push(§§pop() + Config.doorPositions[this.m_room.GetTemplate().GetFriendlyName()] - 35);
            }
            §§pop().m_walkStrategy = new §§pop().WalkToPositionStrategy(§§pop());
         }
         m_person.InitStrategy(this.m_walkStrategy);
         if(_loc2_)
         {
            m_person.GetEntity().SetVisible(true);
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               §§push(this.m_walkStrategy.Update(param1));
               if(!(_loc3_ && Boolean(param1)))
               {
                  if(§§pop() != StrategyResult.ACTIVE)
                  {
                     m_person.GetEntity().SetLayer(m_person.GetEntity().GetTemplate().GetLayer());
                     if(_loc2_)
                     {
                        addr008b:
                        (m_person.GetEntity().GetGraphic() as PersonGraphic).SetEnteringRoom(null);
                     }
                     break;
                  }
                  if(_loc3_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  §§push(StrategyResult.ACTIVE);
                  if(_loc3_)
                  {
                     §§goto(addr00a1);
                  }
               }
               return §§pop();
            }
            §§goto(addr008b);
         }
         addr00a1:
         return §§pop();
      }
   }
}


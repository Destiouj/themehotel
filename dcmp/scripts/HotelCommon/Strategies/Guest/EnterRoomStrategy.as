package HotelCommon.Strategies.Guest
{
   import FGKit.World.Entity;
   import HotelCommon.Config;
   import HotelCommon.PersonGraphic;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.StrategyResult;
   import HotelCommon.Strategies.WalkToPositionStrategy;
   import flash.errors.IllegalOperationError;
   
   public class EnterRoomStrategy extends PersonStrategy
   {
      
      private var m_room:Entity;
      
      private var m_walkStrategy:WalkToPositionStrategy;
      
      public function EnterRoomStrategy(param1:Entity)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(this))
            {
               super();
               if(!_loc3_)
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
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && Boolean(this)))
         {
            if(!m_person.GetEntity().IsVisible())
            {
               if(!_loc1_)
               {
                  throw new IllegalOperationError();
               }
            }
            else
            {
               (m_person.GetEntity().GetGraphic() as PersonGraphic).SetEnteringRoom(this.m_room);
               if(_loc2_ || _loc2_)
               {
                  this.m_walkStrategy = new WalkToPositionStrategy(this.m_room.GetX() + Config.doorPositions[this.m_room.GetTemplate().GetFriendlyName()]);
                  m_person.InitStrategy(this.m_walkStrategy);
               }
            }
            m_person.GetEntity().SetLayer(m_person.GetEntity().GetTemplate().GetLayer() - 5);
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc3_)
               {
                  §§push(this.m_walkStrategy.Update(param1));
                  if(_loc3_)
                  {
                     break;
                  }
                  if(§§pop() == StrategyResult.ACTIVE)
                  {
                     if(!(_loc3_ && Boolean(param1)))
                     {
                        §§push(StrategyResult.ACTIVE);
                        if(!(_loc3_ && Boolean(param1)))
                        {
                           return §§pop();
                        }
                        break;
                     }
                     break loop0;
                  }
                  (m_person.GetEntity().GetGraphic() as PersonGraphic).SetEnteringRoom(null);
                  if(_loc3_ && Boolean(_loc3_))
                  {
                     break loop0;
                  }
               }
               m_person.GetEntity().SetVisible(false);
               break loop0;
            }
            return §§pop();
         }
         §§push(StrategyResult.FINISHED);
         break loop1;
      }
   }
}

